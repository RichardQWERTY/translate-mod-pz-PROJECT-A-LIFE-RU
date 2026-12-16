#!/usr/bin/env python3
"""Merge chunk translations into final RU files and validate them against EN."""
import glob
import json
import os
import re
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
EN_DIR = os.path.join(ROOT, "ProjectALifeNPCs/42.20/media/lua/shared/Translate/EN")
OUT_DIR = os.path.join(ROOT, "work/out")
RU_DIR = os.path.join(ROOT, "build/ProjectALifeNPCs-RU/42.20/media/lua/shared/Translate/RU")

PH = re.compile(r"\{[A-Za-z0-9_]+\}|%[0-9]*[sd]|\\n|\\t|<[^>]{1,40}>|[→←↑↓✔✖•№]")
CYR = re.compile(r"[А-Яа-яЁё]")
LAT_WORD = re.compile(r"[A-Za-z]{4,}")


def merge(name):
    chunks = sorted(glob.glob(os.path.join(OUT_DIR, f"{name}.*.json")))
    merged = {}
    for p in chunks:
        merged.update(json.load(open(p, encoding="utf-8")))
    return merged


def main(names):
    ok = True
    for name in names:
        en = json.load(open(os.path.join(EN_DIR, name + ".json"), encoding="utf-8"))
        ru = merge(name)
        missing = [k for k in en if k not in ru]
        extra = [k for k in ru if k not in en]
        bad = []
        for k, v in en.items():
            t = ru.get(k)
            if t is None:
                continue
            if sorted(PH.findall(v)) != sorted(PH.findall(t)):
                bad.append(("ph", k, v, t))
            elif not t.strip():
                bad.append(("empty", k, v, t))
        print(f"{name}: EN={len(en)} RU={len(ru)} missing={len(missing)} extra={len(extra)} bad={len(bad)}")
        for m in missing[:5]:
            print("   MISSING", m, repr(en[m])[:70])
        for b in bad[:10]:
            print("  ", b[0], b[1], "|EN:", repr(b[2])[:70], "|RU:", repr(b[3])[:70])
        if missing or extra or bad:
            ok = False
        with open(os.path.join(RU_DIR, name + ".json"), "w", encoding="utf-8") as f:
            json.dump({k: ru.get(k, en[k]) for k in en}, f, ensure_ascii=False, indent=2)
            f.write("\n")
    return ok


if __name__ == "__main__":
    names = sys.argv[1:]
    if not names:
        names = [os.path.basename(p)[:-5] for p in sorted(glob.glob(os.path.join(EN_DIR, "*.json")))]
    sys.exit(0 if main(names) else 1)
