#!/usr/bin/env python3
"""Batch EN -> RU translation of A-Life dialogue lines.

Source: work/dlg/src/*.json (produced by extract.py)
Cache:  work/dlg/cache.jsonl  -- one line per translated source string, resumable
Output: work/dlg/out/<key>.json -- {"i": "<russian>"} for every item of that file

Usage:
    python3 translate.py                    # everything that is not cached yet
    python3 translate.py replies_greeting_1 nodes_01   # only files whose name matches
    CONC=8 python3 translate.py --limit 2   # pilot: first two files only
"""
import concurrent.futures as cf
import glob
import hashlib
import json
import os
import sys
import threading
import time
import urllib.error
import urllib.request

from common import CACHE as CACHE_PATH
from common import OUT_DIR, SRC_DIR, check_line, key_of, placeholder_set

MODEL = os.environ.get("MODEL", "deepseek-chat")
BASE_URL = os.environ.get("BASE_URL", "https://api.deepseek.com/v1")
API_KEY = os.environ.get("API_KEY", "")
CONC = int(os.environ.get("CONC", "8"))
BATCH_CHARS = int(os.environ.get("BATCH_CHARS", "1300"))
BATCH_MAX = int(os.environ.get("BATCH_MAX", "40"))

if not API_KEY:
    auth = json.load(open(os.path.expanduser("~/.local/share/opencode/auth.json")))
    node = auth.get("sber") if "127.0.0.1" in BASE_URL else auth.get("deepseek")
    API_KEY = node["key"]

HERE = os.path.dirname(os.path.abspath(__file__))
GLOSSARY = open(os.path.join(HERE, "glossary_dlg.md"), encoding="utf-8").read()

SYSTEM = f"""Ты профессиональный переводчик игр. Переводишь реплики NPC в моде Project A-Life для Project Zomboid (Build 42) с английского на русский.

На вход подаётся JSON-массив объектов: {{"i": номер, "g": контекст говорящего, "s": английская реплика}}.
Верни JSON-объект, где ключ — тот же номер, значение — русская реплика.

Жёсткие правила:
1. Ключи копируй как есть, ничего не добавляй и не удаляй. Одна реплика — одна строка, без переносов внутри.
2. Не меняй подстановки движка, регистр важен: {{sir}} {{Sir}} {{SIR}} {{he}} {{He}} {{him}} {{HIM}} {{his}} {{himself}} {{mister}} {{name}} {{town}} {{street}} {{date}} {{time}} {{day}} {{weekday}} {{den}} {{weapon}} {{faction}} {{callsign}} {{unit}} {{v:He}} {{v:his}}.
   Внутри {{g:мужской|женский}} переводи ОБА варианта, разделитель | и скобки сохраняй: {{g:pal|lady}} -> {{g:приятель|леди}}.
3. Стиль: живая устная речь, как в оригинале. Запятая — пауза, точка в конце обычно не нужна (как в оригинале), «...» сохраняй, «!» и «?» сохраняй.
4. Длина близка к оригиналу (±20%): текст показывается в облачке над головой и в окне разговора, длинное обрезается.
5. Кириллица. Латиницу оставляй только в A-Life, NPC, торговых марках и названиях оружия. Имена людей транслитерируй (Otis -> Отис).
6. Поле "g" — подсказка, кто говорит и в каком состоянии (reg=raider — грубо, role=rescue_medical — медицинская речь, st=hostile — враждебно, tmp=fresh — новичок-выживший). Подбирай регистр под это.
7. Никакого канцелярита и «Вы» с большой буквы. Мат переводи эквивалентом, без цензуры и без усиления.
8. Ответ — только валидный JSON-объект, без markdown и пояснений.

Глоссарий:
{GLOSSARY}
"""

TMP = os.path.join(HERE, "tmp")
os.makedirs(TMP, exist_ok=True)

_lock = threading.Lock()
CACHE = {}


def log(msg):
    with _lock:
        with open(os.path.join(HERE, "progress.log"), "a", encoding="utf-8") as f:
            f.write(time.strftime("%H:%M:%S ") + msg + "\n")


def h(text):
    return hashlib.sha1(text.encode("utf-8")).hexdigest()


# ---------------------------------------------------------------- cache
def load_cache():
    cache = {}
    if not os.path.exists(CACHE_PATH):
        return cache
    with open(CACHE_PATH, encoding="utf-8") as f:
        for line in f:
            line = line.strip()
            if not line:
                continue
            try:
                row = json.loads(line)
            except json.JSONDecodeError:
                continue
            cache[row["h"]] = row["ru"]
    return cache


def append_cache(rows):
    if not rows:
        return
    with _lock:
        with open(CACHE_PATH, "a", encoding="utf-8") as f:
            for src, ru in rows:
                f.write(json.dumps({"h": h(src), "s": src, "ru": ru}, ensure_ascii=False) + "\n")


# ---------------------------------------------------------------- api
def call_api(messages, temperature=0.4):
    body = json.dumps({
        "model": MODEL,
        "messages": messages,
        "temperature": temperature,
        "response_format": {"type": "json_object"},
        "max_tokens": 8000,
    }).encode()
    req = urllib.request.Request(
        BASE_URL.rstrip("/") + "/chat/completions",
        data=body,
        headers={"Authorization": "Bearer " + API_KEY, "Content-Type": "application/json"},
    )
    last = None
    for attempt in range(6):
        try:
            with urllib.request.urlopen(req, timeout=300) as r:
                data = json.loads(r.read())
            return data["choices"][0]["message"]["content"]
        except urllib.error.HTTPError as e:
            msg = e.read().decode("utf-8", "replace")[:300]
            last = f"HTTP {e.code}: {msg}"
            if e.code in (429, 500, 502, 503, 504):
                time.sleep(3 * (attempt + 1))
                continue
            raise RuntimeError(last)
        except Exception as e:  # noqa: BLE001
            last = str(e)
            time.sleep(2 * (attempt + 1))
    raise RuntimeError(last)


def parse_reply(raw):
    data = json.loads(raw)
    out = {}
    for key, value in data.items():
        try:
            idx = int(key)
        except (TypeError, ValueError):
            continue
        if isinstance(value, str):
            out[idx] = value.strip()
    return out


def translate_batch_from_raw(raw):
    return parse_reply(raw)


def translate_batch(items, retry_note=None):
    """items: list of {"i", "g", "s"}. Returns {i: ru}."""
    user = json.dumps([{"i": it["i"], "g": it.get("gate", it.get("g", "")), "s": it["s"]} for it in items],
                      ensure_ascii=False, indent=1)
    if retry_note:
        user = retry_note + "\n\n" + user
    raw = call_api([{"role": "system", "content": SYSTEM}, {"role": "user", "content": user}])
    return parse_reply(raw)


# ---------------------------------------------------------------- jobs
def build_jobs(files):
    jobs = []
    for path in files:
        src = json.load(open(path, encoding="utf-8"))
        key = key_of(src["rel"])
        out_path = os.path.join(OUT_DIR, key + ".json")
        done = {}
        if os.path.exists(out_path):
            done = {int(k): v for k, v in json.load(open(out_path, encoding="utf-8")).items()}
        for batch in chunk(src["items"]):
            todo = [it for it in batch if int(it["i"]) not in done]
            if todo:
                jobs.append({"key": key, "rel": src["rel"], "src": src, "batch": todo})
    jobs.sort(key=lambda j: -len(j["batch"]))
    return jobs


def chunk(items):
    batch, size = [], 0
    for it in items:
        batch.append(it)
        size += len(it["s"]) + len(it.get("gate", ""))
        if size >= BATCH_CHARS or len(batch) >= BATCH_MAX:
            yield batch
            batch, size = [], 0
    if batch:
        yield batch


def process(job):
    key, batch = job["key"], job["batch"]
    todo = [it for it in batch if not CACHE.get(h(it["s"]))]
    results = {}
    if todo:
        for attempt in range(3):
            got = None
            try:
                got = translate_batch(todo)
            except Exception as e:  # noqa: BLE001
                log(f"ERR {key} attempt {attempt}: {e}")
                time.sleep(2 + attempt * 3)
                continue
            problems = {}
            for it in todo:
                ru = got.get(int(it["i"]))
                if ru is None:
                    problems[it["i"]] = "нет в ответе"
                    continue
                issues = check_line(it["s"], ru)
                if issues:
                    problems[it["i"]] = "; ".join(issues)
                else:
                    results[int(it["i"])] = ru
            if not problems:
                break
            log(f"WARN {key} attempt {attempt}: " + json.dumps(problems, ensure_ascii=False)[:400])
            todo = [it for it in todo if int(it["i"]) in problems]
            if not todo:
                break
        # last resort: keep whatever came back, check_line flags it later
        for it in todo:
            ru = (got or {}).get(int(it["i"]))
            if isinstance(ru, str) and ru.strip():
                results.setdefault(int(it["i"]), ru)

    # merge with cache and previous output (read+write under one lock: batches of
    # the same file run in parallel and must not overwrite each other)
    out_path = os.path.join(OUT_DIR, key + ".json")
    with _lock:
        merged = {}
        if os.path.exists(out_path):
            try:
                merged = {int(k): v for k, v in json.load(open(out_path, encoding="utf-8")).items()}
            except Exception:  # noqa: BLE001
                merged = {}
        for it in job["src"]["items"]:
            idx = int(it["i"])
            if idx in results:
                merged[idx] = results[idx]
            elif idx in merged:
                continue
            else:
                cached = CACHE.get(h(it["s"]))
                if cached:
                    merged[idx] = cached
        tmp = out_path + ".json.tmp"
        with open(tmp, "w", encoding="utf-8") as f:
            json.dump({str(k): merged[k] for k in sorted(merged)}, f, ensure_ascii=False, indent=1)
        os.replace(tmp, out_path)
    fresh = [(it["s"], results[int(it["i"])]) for it in batch
             if int(it["i"]) in results and not CACHE.get(h(it["s"]))]
    append_cache(fresh)
    for src, ru in fresh:
        CACHE[h(src)] = ru
    total = len(job["src"]["items"])
    log(f"DONE {key} batch={len(batch)} have={len(merged)}/{total}")
    return key, len(merged), total


def main():
    global CACHE
    CACHE = load_cache()
    args = [a for a in sys.argv[1:] if not a.startswith("-")]
    limit = None
    for a in sys.argv[1:]:
        if a.startswith("--limit"):
            limit = int(a.split("=", 1)[1]) if "=" in a else int(sys.argv[sys.argv.index(a) + 1])
    files = sorted(glob.glob(os.path.join(SRC_DIR, "*.json")))
    if args:
        picked = [p for p in files if any(a in os.path.basename(p) for a in args)]
        if not picked:
            raise SystemExit("No matching dialogue files")
        files = picked
    if limit:
        files = files[:limit]
    jobs = build_jobs(files)
    print(f"files: {len(files)}, batches: {len(jobs)}, conc={CONC}", flush=True)
    ok = 0
    with cf.ThreadPoolExecutor(max_workers=CONC) as ex:
        for key, have, total in ex.map(process, jobs):
            ok += 1
            if ok % 10 == 0 or have == total:
                print(f"[{ok}/{len(jobs)}] {key} {have}/{total}", flush=True)


if __name__ == "__main__":
    main()
