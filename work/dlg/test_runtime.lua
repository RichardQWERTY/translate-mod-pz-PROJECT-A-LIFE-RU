-- Run from the repository root with Lua 5.1 and the original mod installed.
local original = os.getenv("ALIFE_BASE") or "ProjectALifeNPCs"
local base = original .. "/42.20/media/lua/shared/"
local mod = (os.getenv("ALIFE_RU") or "build/ProjectALifeNPCs-RU") .. "/"
local boot = mod .. "42.20/media/lua/shared/ProjectALife_RU/Boot.lua"
function getText(key) return key end
function getTextOrNull() return nil end
function require(name)
    if name:find("ALifeTrees_") or name:find("ALifeDialogue_") then
        return dofile(base .. name .. ".lua")
    end
end
function getModFileReader(id, path)
    local root = id == "ProjectALifeNPCs_RU" and mod or original .. "/"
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
dofile(base .. "ProjectALife/Audio/ALifeVoiceTextFallback.lua")
local registry = pal.TreeRegistry
local social = registry.fetch("social", true)
registry.lines = {social=social.lines}
dofile(boot)
-- The client tree UI can load after Boot. Emulate a coop server returning
-- old translation IDs with neither game translation API available.
dofile(original .. "/42.20/media/lua/client/ProjectALife/UI2/ALifeUI2TalkTrees.lua")
pal.UI2Talk = {Window={append=function(_, text, speaker) return text, speaker end}}
pal.TreeServer = {send=function(_, _, payload) return payload end}
pal.Talk = {choiceReply=function(_, payload) return payload.text end}
start()
start()
local tabs = pal.UI2TalkTrees
assert(tabs.labels.Info == "Инфо" and tabs.labels.Trade == "Торговля" and tabs.labels.Tasks == "Задания")
assert(tabs.extraTabs[2] == "Trade")
local offer = {Trade={
    {id="trade",text="IGUI_ALifeRU_fa07a581b2737f"},
    {id="med",text="IGUI_ALifeRU_eb1cd41f4d0302",locked=true},
    {id="good",text="IGUI_ALifeRU_8018fb8d6dbc5e"},
}}
local rows = tabs.promptRows({treeOffer=offer}, "Trade")
assert(rows[1].text == "Обменяемся?" and rows[1].treePrompt == "trade")
assert(rows[2].text == "Лекарствами торгуешь?" and rows[2].locked)
assert(rows[3].text == "Есть что-нибудь стоящее на обмен?" and rows[3].topic == "Trade")
local run = tabs.runRows({treeRun={topic="Trade",choices={{i=3,text="Want to trade?"}}}})
assert(run[1].text == rows[1].text and run[1].treeChoice == 3)
local text, speaker = pal.UI2Talk.Window:append("You look like you can handle yourself.. got time for a favor?", "NPC")
assert(text:find("постоять") and speaker == "NPC")
local sent = pal.TreeServer.send(nil, "test", {dlgTrees={offer=offer}})
assert(sent.dlgTrees.offer.Trade[2].text == rows[2].text)
assert(pal.UI2Talk.Window:append("IGUI_ALifeRU_ffff") == "IGUI_ALifeRU_ffff")
print("Trade screenshot: labels, offers, replies and NPC text passed")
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
local experiments, regions, catalog = pal.Experiments, pal.TownRegions, pal.Catalog
pal.Experiments = {enabled=function(key) return key == "dialogue4_lines" end}
pal.TownRegions = {distanceToTown=function(location)
    assert(location.x == 17 and location.y == 42)
    return 0, {label="Rosewood"}
end}
pal.Catalog = {faction=function() return {relations={bloc="military"}} end}
local soldier = {getX=function() return 17 end, getY=function() return 42 end,
    getModData=function() return {ProjectALifeFactionId="army"} end}
for _, key in ipairs({"{street}", "{address}"}) do
    assert(pal.Speech.render(key, {}, soldier):find("Роузвуд"))
    assert(pal.Speech.render(key):find("неподалёку"))
end
assert(pal.Speech.render("{street}", {street="Тихая"}, soldier) == "Тихая")
assert(pal.Speech.render("{callsign}", {callsign="VIP-1"}, soldier) == "VIP-1")
for _, key in ipairs({"{unit}", "{callsign}"}) do
    local call = pal.Speech.render(key, {}, soldier)
    assert(not call:find("[A-Za-z]") and call:find(" [1-6]%-[1-6]$"), call)
end
pal.Experiments, pal.TownRegions, pal.Catalog = experiments, regions, catalog
assert(pal.Speech.combatFallback("COMBAT_ATTACK") == "Назад!")
assert(pal.Speech.injuryLine(nil, "WEAPON_JAM", "hurt") == "Заклинило!")
assert(pal.VoiceTextFallback.caption("CONTACT_INFECTED") == "Мертвецы. Не подходи близко")
local mixed = {}
for event in string.gmatch([[
    ADVANCE AFTER_FIGHT AMBUSH_READY AREA_CLEAR AREA_OVERRUN ASK_AMMO BITE_AVOIDED BREACH
    BREACH_FAILED BUILDING_SECURED CLOSE_CONTACT COMBAT_ATTACK COMBAT_END COVER_ME
    CRAWLER_SPOTTED FALL_BACK FLANK_COMPLETE FLANK_START FRIENDLY_FIRE GRABBED GUN_FEAR
    HOLD_POSITION HOUSE_INFESTED HURT INFECTED_DOWN KILL_CONFIRMED KNOCKED_DOWN LEADER_DOWN
    LEAVING_COVER LOST_TARGET LOW_AMMO MEDIC_HELP MELEE_ENGAGE MULTIPLE_CONTACTS NEAR_MISS
    OUT_OF_AMMO PLEAD RAID_RETREAT RAID_START REGROUP RETREAT ROOM_CLEAR SPREAD_OUT
    STACK_UP STEADY SUPPORT_CALL SUPPRESSED SUPPRESS_FIRE SURRENDER TAKING_COVER UNDER_FIRE
    WARNING_LOWER_WEAPON WARNING_STOP WARN_BEFORE_ATTACK WEAPON_JAM WEAPON_SWITCH WOUNDED_HELP
    HEARD_GUNSHOT HORDE_SPOTTED
]], "%S+") do mixed[event] = true end
local count = 0
local function checkEntry(entry, id)
    for _, line in ipairs(entry[3]) do
        for _, sex in ipairs({"m", "f"}) do
            local ru = pal.Speech.render(line, {name="Саша", unit="Один", callsign="Сокол"}, nil, sex)
            assert(ru:find("[\208\209]") and not ru:find("[{}]"), id .. ": " .. line .. " => " .. ru)
        end
        count = count + 1
    end
end
for _, id in ipairs({"barks_aimed_1", "barks_ally_1", "barks_combat_1", "barks_combat_2",
    "barks_combat_3", "barks_contact_1", "barks_hit_1", "barks_horde_1", "barks_injured_1",
    "barks_mate_1", "barks_reload_1", "barks_zombie_1", "crew_barks_1", "war_late_barks_misc_1"}) do
    local rows = pal.DialogueData.rowsOf(id)
    if id == "barks_reload_1" then
        assert(rows[1][1] == "RELOAD" and rows[1][3][1] == "Hold on, reloading!")
    end
    for _, entry in ipairs(rows) do checkEntry(entry, id) end
end
assert(count == 4608, count)
local extra = {"followb_barks_1", "barks_heard_1"}
for i=1,9 do extra[#extra+1] = "barks_misc_" .. i end
for _, id in ipairs(extra) do
    for _, entry in ipairs(pal.DialogueData.rowsOf(id)) do
        if mixed[entry[1]] then checkEntry(entry, id) end
    end
end
assert(count == 7402, count)
print("Combat lines tested for both genders:", count)
print("A-Life RU: server dialogue tests passed")
