#!/usr/bin/env python3
"""Bulk EN -> RU translation of Project A-Life (Project Zomboid) translation JSONs.

Design:
  * source files: ProjectALifeNPCs/42.20/media/lua/shared/Translate/EN/*.json
  * entries are split into chunks by character budget
  * every chunk is translated by an LLM (OpenAI-compatible API) into a JSON object
  * each chunk result is cached on disk (work/out/<file>.<idx>.json) so the run is resumable
  * strict validation: keys, placeholders, non-empty values
"""
import concurrent.futures as cf
import json
import os
import re
import sys
import threading
import time
import urllib.error
import urllib.request

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
EN_DIR = os.path.join(ROOT, "ProjectALifeNPCs/42.20/media/lua/shared/Translate/EN")
WORK = os.path.join(ROOT, "work")
OUT_DIR = os.path.join(WORK, "out")
LOG = os.path.join(WORK, "progress.log")

BUDGET = int(os.environ.get("BUDGET", "4500"))
MAX_ENTRIES = int(os.environ.get("MAX_ENTRIES", "80"))
CONC = int(os.environ.get("CONC", "8"))
MODEL = os.environ.get("MODEL", "deepseek-chat")
BASE_URL = os.environ.get("BASE_URL", "https://api.deepseek.com/v1")
API_KEY = os.environ.get("API_KEY", "")

if not API_KEY:
    auth = json.load(open(os.path.expanduser("~/.local/share/opencode/auth.json")))
    node = auth.get("sber") if "127.0.0.1" in BASE_URL else auth.get("deepseek")
    API_KEY = node["key"]

GLOSSARY = open(os.path.join(WORK, "glossary.md"), encoding="utf-8").read()

SYSTEM = f"""Ты профессиональный переводчик игр, переводишь мод Project A-Life для Project Zomboid (Build 42) с английского на русский.

На вход подаётся JSON-объект: ключ -> английская строка. Верни JSON-объект с ТЕМИ ЖЕ ключами и русскими значениями.

Жёсткие правила:
1. Ключи копируй байт в байт, порядок сохраняй, ничего не добавляй и не удаляй.
2. Плейсхолдеры и разметка остаются без изменений: {{name}}, {{n}}, {{dist}}, %1, %s, \\n, \\t, теги вида <...>, стрелки →, ↑, ↓, символы ✔ ✖ • … и любые небуквенные значки.
3. Не переводи: A-Life, NPC, названия оружия и моделей (M60, JS-5, M16A2), аббревиатуры (UI, HP, ID, FPS, QA, console.txt, mod.info, SandboxVars, EXPERT), имена собственные персонажей и фракций-брендов.
4. Это интерфейс игры: короткие подписи кнопок и пунктов меню должны оставаться короткими (в идеале длина как в оригинале). Не добавляй точку в конце коротких подписей, если её нет в оригинале.
5. Сохраняй структуру многострочных подсказок: если в оригинале перенос строки или пункт начинается с "- ", так и оставляй.
6. Если строка заканчивается двоеточием, многоточием, вопросительным/восклицательным знаком — сохрани этот знак.
7. Единый стиль: нейтрально-разговорный, как в русской локализации Project Zomboid. Обращение к игроку — на «ты» в подсказках-действиях («Открыть…»), без канцелярита. Никаких «Вы» с большой буквы.
8. Терминология — строго по глоссарию, приводимому ниже. Один и тот же английский термин всегда переводится одинаково.
9. Если строка не содержит переводимого текста (только цифры, символы, название модели) — верни её как есть.
10. Ответ — только валидный JSON-объект, без markdown, без комментариев, без пояснений.

Глоссарий:
{GLOSSARY}
"""

PLACEHOLDER_RE = re.compile(r"\{[A-Za-z0-9_]+\}|%[0-9]*[sd]|\\n|\\t|<[^>]{1,40}>|[→←↑↓✔✖•№]")
ARROW_RE = re.compile(r"[→←↑↓✔✖•№]")


def placeholders(s):
    return sorted(PLACEHOLDER_RE.findall(s))


def load_entries(name):
    with open(os.path.join(EN_DIR, name), encoding="utf-8") as f:
        return json.load(f)


def build_chunks(entries):
    chunks, cur, size = [], {}, 0
    for k, v in entries.items():
        cur[k] = v
        size += len(v)
        if size >= BUDGET or len(cur) >= MAX_ENTRIES:
            chunks.append(cur)
            cur, size = {}, 0
    if cur:
        chunks.append(cur)
    return chunks


def call_api(messages, temperature=0.15):
    body = json.dumps(
        {
            "model": MODEL,
            "messages": messages,
            "temperature": temperature,
            "response_format": {"type": "json_object"},
            "max_tokens": 8000,
        }
    ).encode()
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


def translate_chunk(src):
    user = (
        "Переведи значения этого JSON-объекта на русский. Верни только JSON.\n\n"
        + json.dumps(src, ensure_ascii=False, indent=1)
    )
    raw = call_api([{"role": "system", "content": SYSTEM}, {"role": "user", "content": user}])
    return json.loads(raw)


def check(src, dst):
    problems = []
    missing = [k for k in src if k not in dst]
    if missing:
        problems.append(("missing", missing))
    extra = [k for k in dst if k not in src]
    if extra:
        problems.append(("extra", extra))
    bad_ph, empty = [], []
    for k, v in src.items():
        if k not in dst:
            continue
        t = dst[k]
        if not isinstance(t, str):
            bad_ph.append((k, "not a string"))
            continue
        if not t.strip():
            empty.append(k)
        if placeholders(v) != placeholders(t):
            bad_ph.append((k, f"{placeholders(v)} != {placeholders(t)}"))
    if bad_ph:
        problems.append(("placeholders", bad_ph))
    if empty:
        problems.append(("empty", empty))
    return problems


_write_lock = threading.Lock()


def log(msg):
    with _write_lock:
        with open(LOG, "a", encoding="utf-8") as f:
            f.write(msg + "\n")


def process_chunk(job):
    name, idx, src = job
    path = os.path.join(OUT_DIR, f"{name}.{idx:03d}.json")
    if os.path.exists(path):
        try:
            dst = json.load(open(path, encoding="utf-8"))
            if not check(src, dst):
                return f"cached {name}.{idx:03d}"
        except Exception:  # noqa: BLE001
            pass

    dst = None
    for attempt in range(4):
        try:
            dst = translate_chunk(src)
        except Exception as e:  # noqa: BLE001
            log(f"ERR {name}.{idx:03d} attempt {attempt}: {e}")
            time.sleep(2 + attempt * 2)
            continue
        problems = check(src, dst)
        if not problems:
            break
        log(f"WARN {name}.{idx:03d} attempt {attempt}: {[(p[0], len(p[1])) for p in problems]}")
        # repair: retry only the offending entries
        fix = {}
        for kind, items in problems:
            if kind == "missing":
                fix.update({k: src[k] for k in items})
            elif kind == "placeholders":
                fix.update({k: src[k] for k, _ in items})
            elif kind == "empty":
                fix.update({k: src[k] for k in items})
        if fix:
            try:
                fixed = translate_chunk(
                    {k: src[k] for k in fix if k in src}
                )
                for k, v in fixed.items():
                    if k in src and isinstance(v, str) and v.strip():
                        dst[k] = v
            except Exception as e:  # noqa: BLE001
                log(f"ERR repair {name}.{idx:03d}: {e}")
    if dst is None:
        return f"FAILED {name}.{idx:03d}"

    problems = check(src, dst)
    dst = {k: dst.get(k, "") for k in src if k in dst}  # keep src order, drop extras
    with open(path, "w", encoding="utf-8") as f:
        json.dump(dst, f, ensure_ascii=False, indent=1)
    left = [(p[0], len(p[1])) for p in problems]
    log(f"DONE {name}.{idx:03d} entries={len(src)} problems={left}")
    return f"done {name}.{idx:03d}" + (f" (problems: {left})" if left else "")


def main():
    os.makedirs(OUT_DIR, exist_ok=True)
    jobs = []
    for name in sys.argv[1:] or sorted(os.listdir(EN_DIR)):
        if not name.endswith(".json"):
            continue
        entries = load_entries(name)
        chunks = build_chunks(entries)
        for i, c in enumerate(chunks):
            jobs.append((name[:-5], i, c))
    print(f"jobs: {len(jobs)}, budget={BUDGET}, conc={CONC}", flush=True)
    ok = 0
    with cf.ThreadPoolExecutor(max_workers=CONC) as ex:
        for res in ex.map(process_chunk, jobs):
            ok += 1
            if ok % 5 == 0 or "FAILED" in res:
                print(f"[{ok}/{len(jobs)}] {res}", flush=True)


if __name__ == "__main__":
    main()
