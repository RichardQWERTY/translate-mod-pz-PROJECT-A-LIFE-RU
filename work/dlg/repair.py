#!/usr/bin/env python3
"""Re-translate individual dialogue lines that failed validation.

Reads work/dlg/out/*.json, finds lines whose Russian still trips check_line
(missing/invented placeholder, leftover English, overlong) and asks the model
again for those single lines with an explicit note about what went wrong.

    python3 repair.py            # fix everything that is off
    python3 repair.py --dry      # only list the problems
"""
import glob
import json
import os
import sys
import time

import translate as T
from common import OUT_DIR, SRC_DIR, key_of, line_issues, placeholder_set

NOTE = """Прошлый перевод этих строк не прошёл проверку. Исправь.
Причины: %s
Обязательно сохрани все подстановки из английской строки ровно как есть (%s).
Не добавляй подстановок, которых нет в оригинале. Держись близко к длине оригинала.
"""


def collect():
    jobs = []
    for src_path in sorted(glob.glob(os.path.join(SRC_DIR, "*.json"))):
        src = json.load(open(src_path, encoding="utf-8"))
        key = key_of(src["rel"])
        out_path = os.path.join(OUT_DIR, key + ".json")
        if not os.path.exists(out_path):
            continue
        tr = {int(k): v for k, v in json.load(open(out_path, encoding="utf-8")).items()}
        for it in src["items"]:
            idx = int(it["i"])
            ru = tr.get(idx)
            if ru is None:
                continue
            issues = line_issues(it["s"], ru)
            if issues:
                jobs.append({"key": key, "rel": src["rel"], "i": idx, "s": it["s"],
                             "gate": it.get("gate", ""), "ru": ru, "issues": issues})
    return jobs


def fix(job):
    """Ask for one corrected line; return new text or None."""
    need = sorted(placeholder_set(job["s"]) - placeholder_set(job["ru"]))
    note = NOTE % ("; ".join(job["issues"]), ", ".join(need) if need else "нет подстановок")
    user = note + "\n\n" + json.dumps([{"i": job["i"], "g": job["gate"], "s": job["s"]}],
                                      ensure_ascii=False) \
        + "\n\nПрошлый вариант (не прошедший проверку): " + json.dumps(job["ru"], ensure_ascii=False)
    for attempt in range(4):
        try:
            raw = T.call_api([{"role": "system", "content": T.SYSTEM},
                              {"role": "user", "content": user}])
            got = T.translate_batch_from_raw(raw)
        except Exception as exc:  # noqa: BLE001
            T.log("REPAIR ERR %s %d: %s" % (job["key"], job["i"], exc))
            time.sleep(2 + attempt * 2)
            continue
        ru = got.get(job["i"])
        if isinstance(ru, str) and ru.strip() and not line_issues(job["s"], ru):
            return ru
        if isinstance(ru, str) and ru.strip():
            job["ru"] = ru
            note = NOTE % ("; ".join(line_issues(job["s"], ru)),
                           ", ".join(sorted(placeholder_set(job["s"]))) or "нет подстановок")
            user = note + "\n\n" + json.dumps([{"i": job["i"], "g": job["gate"], "s": job["s"]}],
                                              ensure_ascii=False) \
                + "\n\nПрошлый вариант (не прошедший проверку): " + json.dumps(ru, ensure_ascii=False)
    return None


def main():
    dry = "--dry" in sys.argv
    if dry:
        T.CACHE = T.load_cache()
    jobs = collect()
    print("проблемных строк: %d" % len(jobs))
    if dry:
        for j in jobs:
            print("%s [%d] %s\n  EN: %s\n  RU: %s" % (j["rel"], j["i"], "; ".join(j["issues"]),
                                                      j["s"], j["ru"]))
        return 0
    done = 0
    by_file = {}
    if not T.CACHE:
        T.CACHE = T.load_cache()
    for job in jobs:
        fixed = fix(job)
        if fixed is None:
            T.log("REPAIR GAVEUP %s %d :: %s" % (job["key"], job["i"], job["s"][:80]))
            continue
        by_file.setdefault(job["key"], {})[job["i"]] = fixed
        T.append_cache([(job["s"], fixed)])
        T.CACHE[T.h(job["s"])] = fixed
        done += 1
    for key, changes in by_file.items():
        path = os.path.join(OUT_DIR, key + ".json")
        data = {int(k): v for k, v in json.load(open(path, encoding="utf-8")).items()}
        data.update(changes)
        with open(path, "w", encoding="utf-8") as f:
            json.dump({str(k): data[k] for k in sorted(data)}, f, ensure_ascii=False, indent=1)
    print("исправлено: %d из %d" % (done, len(jobs)))
    return 0


if __name__ == "__main__":
    sys.exit(main())
