#!/usr/bin/env python3
"""Translate English UI/talk literals that bypass the hashed EN table and store
them as IGUI_AlifeUI_<hash(english)> entries in extra_ru.json."""
import concurrent.futures as cf
import hashlib
import json
import os
import sys

import translate as T
from common import check_line

DIG = "0123456789abcdef"
def hex8(v):
    o = ""
    for _ in range(8):
        o = DIG[v % 16] + o
        v //= 16
    return o

def hsh(t):
    a, b = 5381, 52711
    for c in t.encode("utf-8"):
        a = (a * 33 + c) % 2147483647
        b = (b * 131 + c) % 2147483629
    return hex8(a) + hex8(b)

HERE = os.path.dirname(os.path.abspath(__file__))
EN_FILE = os.path.join(HERE, "extra_ui_en.json")
EXTRA = os.path.join(HERE, "extra_ru.json")

def main():
    items = json.load(open(EN_FILE, encoding="utf-8"))
    extra = json.load(open(EXTRA, encoding="utf-8"))
    todo = [s for s in items if ("IGUI_AlifeUI_" + hsh(s)) not in extra]
    batches = [todo[i:i + 40] for i in range(0, len(todo), 40)]
    print("phrases:", len(todo), "batches:", len(batches), flush=True)
    # reuse translate machinery: fake items with string indices
    def one(batch):
        payload = [{"i": str(i), "g": "", "s": s} for i, s in enumerate(batch)]
        user = json.dumps(payload, ensure_ascii=False, indent=1)
        for attempt in range(4):
            try:
                raw = T.call_api([{"role": "system", "content": T.SYSTEM}, {"role": "user", "content": user}])
                got = json.loads(raw)
                out = {}
                for i, s in enumerate(batch):
                    ru = got.get(str(i))
                    if isinstance(ru, str) and ru.strip() and not check_line(s, ru.strip()):
                        out[s] = ru.strip()
                return out
            except Exception as e:  # noqa
                if attempt == 3:
                    print("ERR batch:", e, flush=True)
                import time; time.sleep(2 + attempt * 2)
        return {}
    merged = 0
    with cf.ThreadPoolExecutor(max_workers=4) as ex:
        for out in ex.map(one, batches):
            for s, ru in out.items():
                extra["IGUI_AlifeUI_" + hsh(s)] = ru
                merged += 1
    json.dump(extra, open(EXTRA, "w", encoding="utf-8"), ensure_ascii=False, indent=1)
    print("merged:", merged, "total extra:", len(extra), flush=True)

if __name__ == "__main__":
    main()
