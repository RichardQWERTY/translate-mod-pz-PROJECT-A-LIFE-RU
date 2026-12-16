#!/usr/bin/env python3
"""QA pass: ask the model to fix only problematic RU strings (EN+RU given).

Output is a sparse patch {key: corrected_ru} per chunk, cached in work/qa/.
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
RU_DIR = os.path.join(ROOT, "build/ProjectALifeNPCs-RU/42.20/media/lua/shared/Translate/RU")
QA_DIR = os.path.join(ROOT, "work/qa")
LOG = os.path.join(ROOT, "work/qa.log")

BUDGET = int(os.environ.get("BUDGET", "3000"))
MAX_ENTRIES = int(os.environ.get("MAX_ENTRIES", "45"))
CONC = int(os.environ.get("CONC", "8"))
MODEL = os.environ.get("MODEL", "deepseek-chat")
BASE_URL = os.environ.get("BASE_URL", "https://api.deepseek.com/v1")
API_KEY = os.environ.get("API_KEY", "")

if not API_KEY:
    auth = json.load(open(os.path.expanduser("~/.local/share/opencode/auth.json")))
    API_KEY = auth["deepseek"]["key"]

GLOSSARY = open(os.path.join(ROOT, "work/glossary.md"), encoding="utf-8").read()

SYSTEM = f"""Ты редактор русской локализации мода Project A-Life для Project Zomboid (Build 42). Тебе дают пары: английский оригинал -> текущий машинный перевод. Найди и ИСПРАВЬ ошибки в русском тексте.

Что считается ошибкой (исправляй):
- грамматика, согласование рода/числа/падежа, кривые формулировки, калька с английского;
- непоследовательная терминология (см. глоссарий): один и тот же термин должен переводиться одинаково;
- оставшиеся английские слова и имена, которые должны быть по-русски (имена людей — транслитерация: Wade Pruitt → Уэйд Прюитт). Можно оставлять латиницей: A-Life, NPC, названия брендов и оружия (M60, JS-5, M16A2, Chevalier Cossette), реальные топонимы и воинские части США (Fort Knox, US Army, Louisville), интернет-ссылки, названия клавиш (Esc, Tab, Enter), имена файлов;
- названия фракций и подразделений из вымышленного мира: описательную часть переводить нормальным русским («Argent Isolation Corps» → «Корпус изоляции „Аргент“», «Iron Orchard Raiders» → «Рейдеры Железного сада»), реальные исторические названия можно оставить;
- строка вида «Имя - Роль» обязана быть «Имя — роль»: длинное тире с пробелами, роль со строчной буквы;
- потерянная пунктуация в конце (:, ..., ?, !), лишние пробелы, двойные пробелы.

Что НЕ трогай:
- плейсхолдеры {{name}}, {{n}}, {{dist}}, %1, %s, \\n, \\t, теги <...> — обязаны остаться такими же;
- смысл, тон и длину: короткие подписи интерфейса остаются короткими;
- строки, где всё уже хорошо.

Формат ответа: JSON-объект только с ИСПРАВЛЕННЫМИ ключами (ключ -> новый русский текст). Если исправлять нечего — {{}}.
Без markdown, без комментариев.

Глоссарий:
{GLOSSARY}
"""

PH = re.compile(r"\{[A-Za-z0-9_]+\}|%[0-9]*[sd]|\\n|\\t|<[^>]{1,40}>")


def call_api(messages):
    body = json.dumps(
        {
            "model": MODEL,
            "messages": messages,
            "temperature": 0.1,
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
                return json.loads(r.read())["choices"][0]["message"]["content"]
        except urllib.error.HTTPError as e:
            last = f"HTTP {e.code}"
            if e.code in (429, 500, 502, 503, 504):
                time.sleep(3 * (attempt + 1))
                continue
            raise RuntimeError(last + " " + e.read().decode("utf-8", "replace")[:200])
        except Exception as e:  # noqa: BLE001
            last = str(e)
            time.sleep(2 * (attempt + 1))
    raise RuntimeError(last)


def chunks_of(pairs):
    out, cur, size = [], {}, 0
    for k, (a, b) in pairs.items():
        cur[k] = [a, b]
        size += len(a) + len(b)
        if size >= BUDGET or len(cur) >= MAX_ENTRIES:
            out.append(cur)
            cur, size = {}, 0
    if cur:
        out.append(cur)
    return out


_lock = threading.Lock()


def log(m):
    with _lock:
        with open(LOG, "a", encoding="utf-8") as f:
            f.write(m + "\n")


def job(args):
    name, idx, pairs, en = args
    path = os.path.join(QA_DIR, f"{name}.{idx:03d}.json")
    if os.path.exists(path):
        return f"cached {name}.{idx:03d}"
    user = "Найди и исправь ошибки. Верни JSON только с исправленными ключами.\n\n" + json.dumps(
        pairs, ensure_ascii=False, indent=1
    )
    for attempt in range(4):
        try:
            patch = json.loads(call_api([{"role": "system", "content": SYSTEM}, {"role": "user", "content": user}]))
            break
        except Exception as e:  # noqa: BLE001
            log(f"ERR {name}.{idx:03d} {e}")
            time.sleep(2 + attempt * 2)
            patch = None
    if patch is None:
        return f"FAILED {name}.{idx:03d}"
    # sanitize: только известные ключи, только строки, плейсхолдеры на месте
    clean = {}
    for k, v in patch.items():
        if k not in pairs or not isinstance(v, str) or not v.strip():
            continue
        if sorted(PH.findall(en[k])) != sorted(PH.findall(v)):
            continue
        if v != pairs[k][1]:
            clean[k] = v
    json.dump(clean, open(path, "w", encoding="utf-8"), ensure_ascii=False, indent=1)
    return f"done {name}.{idx:03d} fixes={len(clean)}/{len(pairs)}"


def main():
    os.makedirs(QA_DIR, exist_ok=True)
    names = sys.argv[1:] or ["IG_UI", "Sandbox"]
    jobs = []
    for name in names:
        en = json.load(open(os.path.join(EN_DIR, name + ".json"), encoding="utf-8"))
        ru = json.load(open(os.path.join(RU_DIR, name + ".json"), encoding="utf-8"))
        pairs = {k: [en[k], ru[k]] for k in en if k in ru and ru[k] != en[k]}
        for i, ch in enumerate(chunks_of(pairs)):
            jobs.append((name, i, ch, en))
    print(f"jobs: {len(jobs)}", flush=True)
    with cf.ThreadPoolExecutor(max_workers=CONC) as ex:
        for n, res in enumerate(ex.map(job, jobs), 1):
            if n % 10 == 0 or "FAIL" in res:
                print(f"[{n}/{len(jobs)}] {res}", flush=True)


if __name__ == "__main__":
    main()
