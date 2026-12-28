-- Run from the repository root with Lua 5.1 and the original mod installed.
local base = "ProjectALifeNPCs/42.20/media/lua/shared/"
local mod = "build/ProjectALifeNPCs-RU/"
local boot = mod .. "42.20/media/lua/shared/ProjectALife_RU/Boot.lua"
function getText(key) return key end
function getTextOrNull() return nil end
function require(name)
    if name:find("ALifeTrees_") or name:find("ALifeDialogue_") then
        return dofile(base .. name .. ".lua")
    end
end
function getModFileReader(id, path)
    local root = id == "ProjectALifeNPCs_RU" and mod or "ProjectALifeNPCs/"
    local f = io.open(root .. "common/" .. path)
    if not f then return end
    return {readLine=function() return f:read() end, close=function() f:close() end}
end
local start
Events = {OnServerStarted={Add=function(fn) start=fn end}}
ProjectALife = {VisitorText={}, TalkOrderRows={
    defs={{text="Hands up, now", topic="Orders", words={"Home"}, perk="Food"}}
}}
local pal = ProjectALife
local talk = base .. "ProjectALife/Talk/"
dofile(talk .. "Trees/ALifeTreeRegistry.lua")
dofile(talk .. "ALifeDialogueData.lua")
dofile(talk .. "ALifeSpeech.lua")
local registry = pal.TreeRegistry
local social = registry.fetch("social", true)
registry.lines = {social=social.lines}
dofile(boot)
pal.Talk = {choiceReply=function(_, payload) return payload.text end}
start()
start()
assert(social.lines.greet_friend[13] == "Каждый раз, как ты появляешься, мне легче дышать")
local samples = registry.fetch("engine_samples", true)
local found = false
for _, tree in ipairs(samples.trees) do
    if tree.nodes.leave and tree.nodes.leave.npc[2] == "Хорошо. Только не сдохни там без меня" then
        assert(tree.nodes.start.npc[1] == "Разойтись? Я что-то не так сделал?")
        assert(tree.nodes.start.choices[1].go == "leave")
        found = true
    end
end
assert(found)
local choice = pal.TalkOrderRows.defs[1]
assert(choice.text ~= "Hands up, now" and choice.topic == "Orders")
assert(choice.words[1] == "Home" and choice.perk == "Food")
assert(pal.Talk.choiceReply(nil, {text="Hands up, now"}) == choice.text)
assert(pal.Talk.choiceReply(nil, {text="A new line from a future version"}) == "A new line from a future version")
local row = pal.DialogueData.rowsOf("yes_misc_1")[1]
assert(row[1] == "AGREE" and row[3][1]:find("[\208\209]"))
local reader = pal.VisitorText.adapters.reader("ProjectALifeNPCs", "alife_runtime/visitors/archetypes.alife", false)
for i=1,101 do reader:readLine() end
assert(reader:readLine() == "  a.label Библиотекарь")
reader:close()
assert(pal.Speech.render("{sir}, {town}", {town="Rosewood"}, nil, "f") == "мэм, Роузвуд")
print("A-Life RU: server dialogue tests passed")
