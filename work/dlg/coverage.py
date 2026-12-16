#!/usr/bin/env python3
"""Coverage and quality report for the dialogue translation.

    python3 coverage.py            # summary per file
    python3 coverage.py --lines    # also print every problem line
"""
import glob
import json
import os
import re
import sys

from common import OUT_DIR, SRC_DIR, key_of, line_issues

show_lines = "--lines" in sys.argv
tot_all = have_all = 0
same = 0
same_english = []
problems_all = 0
missing_files = []
bad_lines = []

for src_path in sorted(glob.glob(os.path.join(SRC_DIR, "*.json"))):
    src = json.load(open(src_path, encoding="utf-8"))
    key = key_of(src["rel"])
    out_path = os.path.join(OUT_DIR, key + ".json")
    total = src["count"]
    tot_all += total
    if not os.path.exists(out_path):
        missing_files.append((src["rel"], total, 0))
        continue
    tr = {int(k): v for k, v in json.load(open(out_path, encoding="utf-8")).items()}
    have = len(tr)
    have_all += have
    problems = 0
    for it in src["items"]:
        idx = int(it["i"])
        ru = tr.get(idx)
        if ru is None:
            continue
        if ru == it["s"]:
            same += 1
            if re.search(r"[A-Za-z]{3,}", it["s"]):
                same_english.append((src["rel"], idx, it["s"]))
            continue
        issues = line_issues(it["s"], ru)
        if issues:
            problems += 1
            bad_lines.append((src["rel"], idx, it["s"], ru, "; ".join(issues)))
    problems_all += problems
    if have < total or problems:
        print("%-70s %4d/%4d  проблем: %d" % (src["rel"].split("/")[-1], have, total, problems))

for rel, total, have in missing_files:
    print("%-70s %4d/%4d  нет файла" % (rel.split("/")[-1], have, total))

print("\nстрок: %d из %d (%.1f%%), проблемных: %d, файлов без перевода: %d"
      % (have_all, tot_all, 100.0 * have_all / max(tot_all, 1), problems_all, len(missing_files)))
print("оставлено как есть: %d, из них с латиницей: %d" % (same, len(same_english)))
if show_lines and same_english:
    print("\nне переведено (для просмотра):")
    for rel, idx, en in same_english[:80]:
        print("  %s [%d] %s" % (rel.split("/")[-1], idx, en))

if show_lines:
    for rel, idx, en, ru, issue in bad_lines[:400]:
        print("\n%s [%d] %s" % (rel, idx, issue))
        print("  EN: " + en)
        print("  RU: " + ru)
