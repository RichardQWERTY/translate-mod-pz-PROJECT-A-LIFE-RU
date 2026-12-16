#!/usr/bin/env python3
"""Structural + line checks for translated dialogue files.

    python3 check.py       # every src/out pair + the built files in build/

Checks:
  * every extracted string is translated (or equal to the source: keys/patterns);
  * every translated string passes line_issues (placeholders, latin letters, length);
  * built Lua copies contain only getText("KEY") calls whose keys are in the RU
    JSON table, and replacing them back with the English literals reproduces the
    base mod's file byte for byte;
  * .alife overlays change only line text, never structure.
"""
import glob
import hashlib
import json
import os
import re
import sys

from common import BASE, MOD_OUT, OUT_DIR, SRC_DIR, check_line, key_of, line_issues

GET_RE = re.compile(r'\(getTextOrNull and getTextOrNull\("(IGUI_ALifeRU_[0-9a-f]+)"\) or getText\("[^"]+"\)\)')
RU_STRINGS = os.path.join(os.path.dirname(os.path.abspath(__file__)), "ru_strings.json")
PREFIX = "IGUI_ALifeRU_"


def key_for(rel, index):
    return PREFIX + hashlib.sha1(("%s#%d" % (rel, int(index))).encode("utf-8")).hexdigest()[:14]


def alife_key(rel, lineno):
    return PREFIX + "overlay_" + os.path.basename(rel) + "_" + str(int(lineno))


def verify_lua_structure(en_text, ru_text, used):
    problems = []
    if "\x00" in ru_text:
        problems.append("остались маркеры")
    found = GET_RE.findall(ru_text)
    missing = [k for k in found if k not in used]
    if missing:
        problems.append("неизвестные ключи getText: %s" % missing[:3])
    if len(found) != len(set(found)):
        problems.append("повторяющиеся ключи getText")
    restored = GET_RE.sub(lambda m: used.get(m.group(1), m.group(0)), ru_text)
    if restored != en_text:
        for i, (a, b) in enumerate(zip(en_text.split("\n"), restored.split("\n")), 1):
            if a != b:
                problems.append("структура разошлась в строке %d: %r" % (i, b[:70]))
                break
        else:
            problems.append("структура файла разошлась")
    return problems


def main():
    ru_strings = json.load(open(RU_STRINGS, encoding="utf-8")) if os.path.exists(RU_STRINGS) else {}
    bad_files = 0
    bad_lines = 0
    missing_total = 0
    files = 0
    for src_path in sorted(glob.glob(os.path.join(SRC_DIR, "*.json"))):
        src = json.load(open(src_path, encoding="utf-8"))
        rel = src["rel"]
        key = key_of(rel)
        out_path = os.path.join(OUT_DIR, key + ".json")
        if not os.path.exists(out_path):
            print("FAIL %s: нет out/%s.json" % (rel, key))
            bad_files += 1
            continue
        files += 1
        tr = {int(k): v for k, v in json.load(open(out_path, encoding="utf-8")).items()}
        problems = []
        translated = {}
        explicit_ok = 0
        for it in src["items"]:
            idx = int(it["i"])
            ru = tr.get(idx)
            if ru is None:
                problems.append("[%d] нет перевода" % idx)
                missing_total += 1
                continue
            if ru == it["s"]:
                continue  # untouched by design
            issues = line_issues(it["s"], ru)
            if issues:
                problems.append("[%d] %s :: %r" % (idx, "; ".join(issues), it["s"][:60]))
            translated[idx] = ru
        kind = src["kind"]
        if kind == "alife":
            # verify overlay
            en_text = open(os.path.join(BASE, rel), encoding="utf-8", newline="").read()
            en_lines = en_text.split("\n")
            for it in src["items"]:
                pass
            # rebuild expected lines from out
            lines = en_lines[:]
            for it in src["items"]:
                idx = int(it["i"])
                ru = tr.get(idx, it["s"])
                if ru != it["s"]:
                    # find line by unique raw value
                    pass
            # all changed lines must be present in ru_strings with matching prefix
            changed = 0
            for no, line in enumerate(en_lines, 1):
                k = alife_key(rel, no)
                if k in ru_strings:
                    changed += 1
                    a = line.split(None, 1)
                    b = ru_strings[k].split(None, 1)
                    if len(a) != 2 or len(b) != 2 or a[0] != b[0]:
                        problems.append("alife строка %d: служебная часть изменена" % no)
            if changed != len(translated):
                problems.append("alife overlay: строк %d, переведено %d" % (changed, len(translated)))
        else:
            ru_path = os.path.join(MOD_OUT, rel)
            if not os.path.exists(ru_path):
                problems.append("нет файла в build/: " + rel)
            else:
                en_text = open(os.path.join(BASE, rel), encoding="utf-8", newline="").read()
                ru_text = open(ru_path, encoding="utf-8", newline="").read()
                used = {}
                for idx in translated:
                    raw = next(it.get("raw") for it in src["items"] if int(it["i"]) == idx)
                    used[key_for(rel, idx)] = raw
                problems.extend(verify_lua_structure(en_text, ru_text, used))
                # keys must point at this item's translation in ru_strings
                for idx, ru in translated.items():
                    k = key_for(rel, idx)
                    if ru_strings.get(k) != ru:
                        problems.append("[%d] ru_strings расходится с out" % idx)
                        break
        if problems:
            bad_files += 1
            bad_lines += len(problems)
            print("FAIL " + rel)
            for p in problems[:8]:
                print("     " + p)
    print("\nфайлов: %d, с проблемами: %d, проблемных строк: %d, без перевода: %d"
          % (files, bad_files, bad_lines, missing_total))
    return 1 if bad_files or missing_total else 0


if __name__ == "__main__":
    sys.exit(main())
