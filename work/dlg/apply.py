#!/usr/bin/env python3
"""Build the UTF-8 runtime dictionary and RU table. Lua is reconstructed
only in memory for structural checks; no original scripts are shipped.

    python3 apply.py            # all files that have a complete out/*.json
    python3 apply.py --force     # also partial files (not recommended)
"""
import glob
import hashlib
import json
import os
import re
import sys

from common import BASE, MOD_OUT, SKEL_DIR, SRC_DIR, lua_escape, key_of
from check import verify_lua_structure, DICT

MARK = "\x00"
GET_RE = re.compile(r'getText\("(IGUI_ALifeRU_[0-9a-f]+)"\)')
RU_JSON = os.path.join(MOD_OUT, "42.20/media/lua/shared/Translate/RU/IG_UI.json")
RU_STRINGS = os.path.join(os.path.dirname(os.path.abspath(__file__)), "ru_strings.json")
PREFIX = "IGUI_ALifeRU_"
TAB_LABELS = {"tab:Info": "Инфо", "tab:Trade": "Торговля", "tab:Tasks": "Задания"}


def key_for(rel, index):
    return PREFIX + hashlib.sha1(("%s#%d" % (rel, int(index))).encode("utf-8")).hexdigest()[:14]


def alife_key(rel, lineno):
    return PREFIX + "overlay_" + os.path.basename(rel) + "_" + str(int(lineno))


def write_ui_fallbacks(ru_json):
    # A-Life hashes UI labels using the case-sensitive prefix ALifeUI.
    for key, value in list(ru_json.items()):
        if key.startswith("IGUI_AlifeUI_"):
            ru_json.setdefault(key.replace("AlifeUI_", "ALifeUI_", 1), value)
    # Older servers can transmit generated keys instead of the original text.
    path = os.path.join(os.path.dirname(DICT), "legacy.txt")
    with open(path + ".tmp", "w", encoding="utf8") as out:
        for key, value in sorted(ru_json.items()):
            if re.fullmatch(r"IGUI_ALifeRU_[0-9a-f]{14}", key):
                if not value or re.search(r"[\r\n\t]", value):
                    raise ValueError(key)
                out.write(key + "\t" + value + "\n")
    os.replace(path + ".tmp", path)


def main():
    force = "--force" in sys.argv
    ok = skipped = 0
    problems_total = 0
    ru_strings = {}
    lines = {}
    alife_files = 0
    for src_path in sorted(glob.glob(os.path.join(SRC_DIR, "*.json"))):
        src = json.load(open(src_path, encoding="utf-8"))
        rel = src["rel"]
        key = key_of(rel)
        out_path = os.path.join(os.path.dirname(src_path), "..", "out", key + ".json")
        if not os.path.exists(out_path):
            continue
        tr = {int(k): v for k, v in json.load(open(out_path, encoding="utf-8")).items()}
        missing = [it["i"] for it in src["items"] if int(it["i"]) not in tr]
        if missing and not force:
            skipped += 1
            print("SKIP %s (%d/%d)" % (rel, len(tr), src["count"]))
            continue
        skel = open(os.path.join(SKEL_DIR, key + ".txt"), encoding="utf-8", newline="").read()
        kind = src["kind"]
        if kind == "combat":
            shard = os.path.basename(rel).removeprefix("ALifeDialogue_").removesuffix(".lua")
            lines["combat-shard:" + shard] = "1"
        raws = {int(it["i"]): it.get("raw") for it in src["items"]}
        if any(v is None for v in raws.values()):
            # old src without "raw": rebuild literal from the value
            for it in src["items"]:
                if it.get("raw") is None:
                    raws[int(it["i"])] = '"' + lua_escape(it["s"]) + '"' if kind != "alife" else it["s"]

        if kind == "alife":
            # build translated text, then emit only changed lines as overlay keys
            def sub_alife(m):
                idx = int(m.group(1))
                return tr.get(idx, m.group(0))

            text = re.sub(MARK + r"(\d+)" + MARK, sub_alife, skel)
            if MARK in text:
                print("FAIL %s: остались маркеры" % rel)
                problems_total += 1
                continue
            en_text = open(os.path.join(BASE, rel), encoding="utf-8", newline="").read()
            en_lines = en_text.split("\n")
            ru_lines = text.split("\n")
            if len(en_lines) != len(ru_lines):
                print("FAIL %s: строк %d != %d" % (rel, len(ru_lines), len(en_lines)))
                problems_total += 1
                continue
            changed = 0
            bad = None
            for no, (a, b) in enumerate(zip(en_lines, ru_lines), 1):
                if a == b:
                    continue
                ak = a.split(None, 1)
                bk = b.split(None, 1)
                if len(ak) != 2 or len(bk) != 2 or ak[0] != bk[0]:
                    bad = "строка %d: служебная часть изменена" % no
                    break
                ru_strings[alife_key(rel, no)] = b
                changed += 1
            if bad:
                print("FAIL %s: %s" % (rel, bad))
                problems_total += 1
                continue
            # reverse check: restore original lines -> byte identical to EN
            back = []
            for no, (a, b) in enumerate(zip(en_lines, ru_lines), 1):
                back.append(a if a == b else a)
            if "\n".join(back) != en_text:
                print("FAIL %s: структура .alife разошлась" % rel)
                problems_total += 1
                continue
            alife_files += 1
            ok += 1
            continue

        # Lua: replace markers with getText(...) calls for translated items
        used = {}
        stats = {"translated": 0, "kept": 0}

        def sub_lua(m):
            idx = int(m.group(1))
            value = tr.get(idx)
            raw = raws.get(idx)
            if value is None or value == "" or value == src_value(idx):
                stats["kept"] += 1
                return raw if raw is not None else m.group(0)
            k = key_for(rel, idx)
            ru_strings[k] = value
            prefix = "combat:" if kind == "combat" else ""
            lines.setdefault(prefix + src_value(idx), value)
            used[k] = raw
            stats["translated"] += 1
            return '(getTextOrNull and getTextOrNull("%s") or getText("%s"))' % (k, k)

        src_by_idx = {int(it["i"]): it["s"] for it in src["items"]}

        def src_value(idx):
            return src_by_idx.get(idx)

        text = re.sub(MARK + r"(\d+)" + MARK, sub_lua, skel)
        if MARK in text:
            print("FAIL %s: остались маркеры" % rel)
            problems_total += 1
            continue
        en_text = open(os.path.join(BASE, rel), encoding="utf-8", newline="").read()
        problems = verify_lua_structure(en_text, text, used)
        if problems:
            problems_total += 1
            print("FAIL %s" % rel)
            for p in problems[:5]:
                print("     " + p)
        else:
            ok += 1
            print("OK   %s (%d переведено, %d как есть)" % (rel, stats["translated"], stats["kept"]))

    if problems_total or skipped or not lines:
        return 1
    # drop stale .alife copies (now served via overlay)
    visitors = os.path.join(MOD_OUT, "common/alife_runtime/visitors")
    if os.path.isdir(visitors):
        for p in glob.glob(os.path.join(visitors, "*.alife")):
            os.remove(p)
        try:
            os.rmdir(visitors)
            os.rmdir(os.path.dirname(visitors))
        except OSError:
            pass

    # write ru_strings.json and merge into the mod's RU IG_UI.json
    with open(RU_STRINGS, "w", encoding="utf-8") as f:
        json.dump(dict(sorted(ru_strings.items())), f, ensure_ascii=False, indent=0)
    extra_path = os.path.join(os.path.dirname(os.path.abspath(__file__)), "extra_ru.json")
    extra = json.load(open(extra_path, encoding="utf-8")) if os.path.exists(extra_path) else {}
    lines.update({k: v for k, v in extra.items() if k.startswith(("IGUI_ALifeBoot_", "IGUI_ALifeName_"))})
    lines.update({k: v for k, v in ru_strings.items() if k.startswith(PREFIX + "overlay_")})
    lines.update(TAB_LABELS)
    with open(os.path.join(os.path.dirname(__file__), "combat_fallback.json"), encoding="utf8") as f:
        for source, value in json.load(f).items():
            lines.setdefault("combat:" + source, value)
    os.makedirs(os.path.dirname(DICT), exist_ok=True)
    with open(DICT + ".tmp", "w", encoding="utf-8") as f:
        for key, value in sorted(lines.items()):
            if not key or not value or re.search(r"[\r\n\t]", key + value):
                raise ValueError(repr((key, value)))
            f.write(key + "\t" + value + "\n")
    os.replace(DICT + ".tmp", DICT)
    ru_json = json.load(open(RU_JSON, encoding="utf-8"))
    stale = [k for k in ru_json if k.startswith(PREFIX) or k.startswith("IGUI_ALifeBoot_") or k.startswith("IGUI_ALifeName_")]
    for k in stale:
        del ru_json[k]
    ru_json.update(extra)
    ru_json.update(ru_strings)
    write_ui_fallbacks(ru_json)
    tmp = RU_JSON + ".tmp"
    with open(tmp, "w", encoding="utf-8") as f:
        json.dump(ru_json, f, ensure_ascii=False, indent=2)
    os.replace(tmp, RU_JSON)
    print("\nзаписано: %d (alife через overlay: %d), пропущено: %d, с проблемами: %d"
          % (ok, alife_files, skipped, problems_total))
    print("строк в RU JSON: %d (+%d служебных ключей интерфейса)" % (len(ru_strings), len(ru_json) - len(ru_strings)))
    return 1 if problems_total else 0


if __name__ == "__main__":
    sys.exit(main())
