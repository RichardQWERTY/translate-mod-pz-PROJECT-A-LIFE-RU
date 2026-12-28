#!/usr/bin/env python3
"""Extract translatable dialogue lines from the A-Life mod into JSON + skeletons.

For every source file two artefacts are written into work/dlg/:
  src/<key>.json  -- {"rel", "kind", "count", "sha1", "items": [{"i", "gate", "s"}]}
  skel/<key>.txt  -- the original file with every translatable string replaced by \\x00<i>\\x00

The skeleton is byte-exact around the markers, and extract.py verifies that
restoring the markers with the original text reproduces the source byte for byte.
"""
import hashlib
import json
import os
import re
import sys

from common import (BASE, COMBAT_EVENTS, COMBAT_SHARDS, MIXED_SHARDS, GATE_RE, ID_RE, LUA_KEY_FIELDS, SERVER_SENT_FILES, SKEL_DIR, SRC_DIR,
                    alife_is_text, is_code, is_meta, is_server_sentence, key_of, rel_of, scan_lua,
                    sources)

MARK = "\x00"

COMBAT_ROW = re.compile(r'^\{"([^"]+)","([^"]*)",\{((?:"(?:[^"\\]|\\.)*",?)+)\}', re.M)


def combat_entries(rel, src, mixed=False):
    """Only row[3] is spoken. Uppercase cries like STOP are valid lines too."""
    items, parts, raws = [], [], []
    last = 0
    rows = list(COMBAT_ROW.finditer(src))
    if not rows or len(rows) != len(re.findall(r'^\{"', src, re.M)):
        raise ValueError(f"Unknown combat row format: {rel}")
    for row in rows:
        event, gate, texts = row.groups()
        if mixed and event not in COMBAT_EVENTS:
            continue
        for start, end, _, value in scan_lua(texts):
            start += row.start(3)
            end += row.start(3)
            idx = len(items)
            parts.extend((src[last:start], f"{MARK}{idx}{MARK}"))
            raws.append(src[start:end])
            items.append({"i": idx, "gate": f"{event} {gate}".strip(), "s": value, "raw": raws[-1]})
            last = end
    parts.append(src[last:])
    return items, "".join(parts), raws


def lua_entries(rel, src):
    items, parts, last, index, raws = [], [], 0, 0, []
    gate = ""
    for start, end, raw, value in scan_lua(src):
        if is_meta(value) or is_code(value):
            if GATE_RE.match(value):
                gate = value
            elif ID_RE.match(value):
                gate = ""
            continue
        items.append({"i": index, "gate": gate, "s": value, "raw": src[start:end]})
        raws.append(src[start:end])
        parts.append(src[last:start])
        parts.append(MARK + str(index) + MARK)
        last = end
        index += 1
    parts.append(src[last:])
    skel = "".join(parts)
    return items, skel, raws


FIELD_RE = re.compile(r"\b(text|tip|impact|risk)\s*=\s*(\"(?:[^\"\\]|\\.)*\"|'(?:[^'\\]|\\.)*')")


def keyed_entries(rel, src, fields):
    items, parts, last, index, raws = [], [], 0, 0, []
    for m in FIELD_RE.finditer(src):
        field, literal = m.group(1), m.group(2)
        if field not in fields:
            continue
        raw_inner = literal[1:-1]
        value = raw_inner.replace('\\"', '"').replace("\\'", "'").replace("\\\\", "\\")
        if is_meta(value) or is_code(value):
            continue
        start = m.start(2)
        parts.append(src[last:start])
        parts.append(MARK + str(index) + MARK)
        last = start + len(literal)
        items.append({"i": index, "gate": field, "s": value, "raw": literal})
        raws.append(literal)
        index += 1
    parts.append(src[last:])
    return items, "".join(parts), raws


def alife_entries(rel, src):
    items, parts, index, raws = [], [], 0, []
    lines = src.split("\n")
    for line in lines:
        stripped = line.strip()
        m = re.match(r"^([A-Za-z0-9_.]+)(\s+)(.*)$", stripped)
        if not m:
            parts.append(line)
            continue
        key, sep, value = m.group(1), m.group(2), m.group(3)
        if alife_is_text(key) and value:
            parts.append(line[:len(line) - len(value)] + MARK + str(index) + MARK)
            items.append({"i": index, "gate": key, "s": value, "raw": value})
            raws.append(value)
            index += 1
            continue
        parts.append(line)
    skel = "\n".join(parts)
    return items, skel, raws


TREE_SECTION_RE = re.compile(r"(?m)^\s*trees\s*=\s*\{")
TREE_FIELD_RE = re.compile(r"\b(prompt|text)\s*=\s*$")


def _npc_spans(src, start_from):
    spans = []
    for m in re.finditer(r"\bnpc\s*=\s*\{", src):
        if m.start() < start_from:
            continue
        depth, j, n = 1, m.end(), len(src)
        while j < n and depth > 0:
            c = src[j]
            if c == "-" and src.startswith("--", j):
                k = src.find("\n", j)
                j = n if k < 0 else k
                continue
            if c in "\"'":
                q = c
                j += 1
                while j < n and src[j] != q:
                    if src[j] == "\\":
                        j += 2
                        continue
                    j += 1
                j += 1
                continue
            if c == "{":
                depth += 1
            elif c == "}":
                depth -= 1
            j += 1
        spans.append((m.end(), j - 1))
    return spans


def tree_entries(rel, src):
    """Dialogue tree data: `trees` section (prompt/text/npc) then `lines` pools.

    Items of the `trees` section keep their indices first (stable across
    re-extraction); `lines` pool items are appended after them.
    """
    sec = TREE_SECTION_RE.search(src)
    start_from = sec.start() if sec else 0
    spans = _npc_spans(src, start_from)
    trees_picked = []
    for start, end, raw, value in scan_lua(src):
        if start < start_from:
            continue
        if is_meta(value) or is_code(value):
            continue
        field = None
        pre = src[max(0, start - 30):start]
        m = TREE_FIELD_RE.search(pre)
        if m:
            field = m.group(1)
        else:
            inside = any(a <= start and end <= b for a, b in spans)
            if inside:
                k = start - 1
                while k >= 0 and src[k] in " \t\r\n":
                    k -= 1
                if k >= 0 and src[k] in "{,":
                    field = "npc"
        if field:
            trees_picked.append((start, end, src[start:end], value, field))

    # top-level `lines` pools (conversation lines: greet/bye/refuse/...)
    lines_start = None
    lm = re.search(r"(?m)^  lines\s*=\s*\{", src)
    if lm:
        lines_start = lm.end()
        lines_end = sec.start() if sec else len(src)
    lines_picked = []
    if lines_start is not None:
        for start, end, raw, value in scan_lua(src):
            if start < lines_start or start >= lines_end:
                continue
            if is_meta(value) or is_code(value):
                continue
            k = start - 1
            while k >= lines_start and src[k] in " \t\r\n":
                k -= 1
            if k >= lines_start and src[k] in "{,":
                lines_picked.append((start, end, src[start:end], value, "line"))

    ordered = trees_picked + lines_picked
    idx_of = {id(t): n for n, t in enumerate(ordered)}
    items, raws = [], []
    for n, (start, end, raw, value, field) in enumerate(ordered):
        items.append({"i": n, "gate": field, "s": value, "raw": raw})
        raws.append(raw)
    by_pos = sorted(ordered, key=lambda t: t[0])
    parts, last = [], 0
    for t in by_pos:
        start, end = t[0], t[1]
        parts.append(src[last:start])
        parts.append(MARK + str(idx_of[id(t)]) + MARK)
        last = end
    parts.append(src[last:])
    return items, "".join(parts), raws


def sentence_entries(rel, src):
    items, parts, last, index, raws = [], [], 0, 0, []
    for start, end, raw, value in scan_lua(src):
        if not is_server_sentence(value):
            continue
        if is_meta(value) or is_code(value):
            continue
        if " " not in value:
            continue
        parts.append(src[last:start])
        parts.append(MARK + str(index) + MARK)
        last = end
        items.append({"i": index, "gate": "", "s": value, "raw": src[start:end]})
        raws.append(src[start:end])
        index += 1
    parts.append(src[last:])
    return items, "".join(parts), raws


def restore(skel, raws):
    return re.sub(MARK + r"(\d+)" + MARK, lambda m: raws[int(m.group(1))], skel)


def main():
    os.makedirs(SRC_DIR, exist_ok=True)
    os.makedirs(SKEL_DIR, exist_ok=True)
    total = 0
    report = []
    from common import LUA_SKIP_FILES
    for path in sources():
        rel = rel_of(path)
        if os.path.basename(path) in LUA_SKIP_FILES:
            continue
        with open(path, encoding="utf-8", newline="") as f:
            src = f.read()
        is_tree = rel.startswith("42.20/media/lua/shared/ProjectALife/Talk/Trees/Data/")
        kind = "alife" if rel.endswith(".alife") else ("tree" if is_tree else "lua")
        fields = LUA_KEY_FIELDS.get(os.path.basename(path))
        shard = os.path.basename(path).removeprefix("ALifeDialogue_").rsplit("_", 1)[0]
        if shard in COMBAT_SHARDS + MIXED_SHARDS:
            kind = "combat"
            items, skel, raws = combat_entries(rel, src, shard in MIXED_SHARDS)
        elif is_tree:
            items, skel, raws = tree_entries(rel, src)
        elif rel.split("42.20/media/lua/")[-1] in SERVER_SENT_FILES:
            items, skel, raws = sentence_entries(rel, src)
        elif kind == "alife":
            items, skel, raws = alife_entries(rel, src)
        elif fields:
            items, skel, raws = keyed_entries(rel, src, fields)
        else:
            items, skel, raws = lua_entries(rel, src)
        if restore(skel, raws) != src:
            raise SystemExit("round-trip mismatch: " + rel)
        key = key_of(rel)
        meta = {
            "rel": rel,
            "kind": kind,
            "count": len(items),
            "sha1": hashlib.sha1(src.encode("utf-8")).hexdigest(),
            "newline": "\r\n" if "\r\n" in src else "\n",
        }
        with open(os.path.join(SRC_DIR, key + ".json"), "w", encoding="utf-8") as f:
            json.dump({**meta, "items": items}, f, ensure_ascii=False, indent=1)
        with open(os.path.join(SKEL_DIR, key + ".txt"), "w", encoding="utf-8", newline="") as f:
            f.write(skel)
        total += len(items)
        report.append((len(items), rel))
    report.sort(reverse=True)
    for n, rel in report:
        print("%6d  %s" % (n, rel))
    print("files: %d, strings: %d" % (len(report), total))


if __name__ == "__main__":
    sys.exit(main())
