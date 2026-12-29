"""Integration test for A-Life's radio/scene loaders. Requires lupa (Lua 5.1)."""
import argparse
import os
import re
from pathlib import Path
from shutil import copyfile
from tempfile import TemporaryDirectory

from lupa.lua51 import LuaRuntime

from broadcasts import OUTPUT, SOURCE, exchanges, valid
from common import MOD_OUT


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--fixture", action="store_true", help="Exercise the loader with synthetic markers")
    parser.add_argument("--partial", action="store_true", help="Verify actual translations and English fallback")
    args = parser.parse_args()
    items = {k: v for g in exchanges() for k, v in g.items()}
    mod = Path(os.getenv("ALIFE_RU", MOD_OUT))
    with TemporaryDirectory() as temp:
        root = Path(temp)
        if args.fixture:
            values = {k: "Проверка" + str(i) for i, k in enumerate(items)}
            (root / OUTPUT.name).write_text("".join(f"{k}\t{v}\n" for k, v in values.items()), encoding="utf8")
        else:
            file = mod / "common/alife_ru" / OUTPUT.name
            snapshot = root / OUTPUT.name
            copyfile(file, snapshot)
            values = dict(line.split("\t", 1) for line in snapshot.read_text(encoding="utf8").splitlines())
            assert values and not (values.keys() - items.keys()), "Empty or stale dictionary"
            if args.partial:
                for group in exchanges():
                    hits = group.keys() & values.keys()
                    assert not hits or len(hits) == len(group), next(iter(group))
                print("Verified translations:", len(values), "fallback:", len(items) - len(values))
            wrong = [k for k, (_, en) in items.items() if (not args.partial or k in values) and not valid(en, values.get(k))]
            assert not wrong, (len(wrong), wrong[:3])
        copyfile(mod / "common/alife_ru/dialogue.txt", root / "dialogue.txt")
        lua = LuaRuntime()
        g = lua.globals()
        g.dataDir = str(SOURCE) + "/"
        g.root = str(root) + "/"
        g.boot = str(mod / "42.20/media/lua/shared/ProjectALife_RU/Boot.lua")
        if not args.fixture:
            # A-Life can move the station if another mod has claimed 99.6.
            lua.execute('function require() end; dofile(dataDir .. "../../Radio/ALifeRadioFreq.lua")')
            radio = g.ProjectALife.RadioFreq
            radio.shift = lua.table_from({"from": "99.6", "to": "101.2"})
            announcements = [k for k in values if k.startswith("r:") and
                             re.search(r"ninety[- ]nine (?:point )?six\b", k, re.I)]
            for key in announcements + ["p:99.6 FM"]:
                if key in values:
                    shifted = radio.relabel(values[key])
                    assert "101.2" in shifted and "99.6" not in shifted, (key, shifted)
            print("Station frequency changes:", len(announcements))
        g.expected = lua.table_from({k: values.get(k, en) for k, (_, en) in items.items()})
        lua.execute("""
            function getModFileReader(id, path)
                assert(id == "ProjectALifeNPCs_RU")
                local f = assert(io.open(root .. path:match("([^/]+)$")))
                return {readLine=function() return f:read() end, close=function() f:close() end}
            end
            function require(name)
                if name:find("ALifeDialogue_") then
                    dofile(dataDir .. name:match("([^/]+)$") .. ".lua")
                end
            end
            dofile(dataDir .. "../ALifeDialogueData.lua")
            data = ProjectALife.DialogueData
            data.sceneShards, data.sceneLive = {}, {}
            local start
            Events = {OnGameStart={Add=function(fn) start=fn end}}
            local radio, scenes = data.rowsOf("radio_1"), data.rowsOf("scenes_any_1")
            local first = radio[1]
            local scene = scenes[1]
            local function clone(t)
                local result = {}
                for n,v in ipairs(t) do result[n]=v end
                return result
            end
            local ready = {id=first[1],lines={{sp=first[8][1],t=first[8][2]}}}
            local lazy = {id=scene[1],raw=clone(scene[5])}
            data.segments[1], data.scenes[1] = ready, lazy
            dofile(boot)
            start()
            assert(ready.lines[1].t == expected["r:" .. first[1] .. ":1:" .. first[8][2]])
            assert(ready.lines[1].sp == expected["p:" .. first[8][1]])
            assert(lazy.raw[2] == expected["s:" .. scene[1] .. ":1:" .. scene[5][2]])
            assert(lazy.raw[1] == scene[5][1])
            function verify(id, isRadio)
                local original = ProjectALife.DialogueShards[id]
                if not original then
                    dofile(dataDir .. "ALifeDialogue_" .. id .. ".lua")
                    original = ProjectALife.DialogueShards[id]
                end
                local copy, field = {}, isRadio and 8 or 5
                for i,row in ipairs(original) do
                    copy[i] = clone(row)
                    copy[i][field] = clone(row[field])
                end
                local offset = #data.segments
                local records
                if isRadio then data.radioRecords(id) else records = data.sceneRecords(id) end
                assert(#data.errors == 0, data.errors[1])
                local count = 0
                for i,row in ipairs(copy) do
                    for j=1,field-1 do assert(row[j] == original[i][j], id) end
                    local lines = isRadio and data.segments[offset+i].lines or records[i].turns
                    assert(#lines*2 == #row[field])
                    for j,line in ipairs(lines) do
                        local key = (isRadio and "r:" or "s:") .. row[1] .. ":" .. j .. ":" .. row[field][2*j]
                        assert(line.t == expected[key], key)
                        local speaker = row[field][2*j-1]
                        if isRadio then assert(line.sp == expected["p:" .. speaker])
                        else assert(line.s == speaker) end
                        count = count + 1
                    end
                end
                return count
            end
        """)
        for pattern, radio, total in [("radio_*", True, 9601), ("*scenes_*", False, 34598)]:
            count = sum(g.verify(p.stem.removeprefix("ALifeDialogue_"), radio)
                        for p in sorted(SOURCE.glob(f"ALifeDialogue_{pattern}.lua")))
            assert count == total, (pattern, count)
            print(pattern, count)


if __name__ == "__main__":
    main()
