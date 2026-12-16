require "ProjectALife/Core/ALifeExperiments"
require "ProjectALife/Talk/ALifeFactionTalkData"
require "ProjectALife/Talk/ALifeFactionTalk"
require "ProjectALife/Talk/ALifeFactionTalkLines"
require "ProjectALife/Talk/ALifeTalkRowHook"
require "ProjectALife/Talk/ALifeTalk6Lines"

ProjectALife = ProjectALife or {}

local Hook = ProjectALife.TalkRowHook
local FT = ProjectALife.FactionTalk
local Lines = ProjectALife.FactionTalkLines

local T6 = { metrics = { picked = 0, rows = 0, followed = 0, remembered = 0, filtered = 0 } }
ProjectALife.Talk6 = T6

T6.numbers = {
    openChance = 55,
    usedMax = 96,
    followWindowMs = 240000,
    followCooldownHours = 6,
    askCooldownHours = 6,
    townNearTiles = 900,
    seenPerNpc = 14,
    seenPlayers = 4,
    poolMinLines = 3,
    doneMax = 96,
    askRepLevel = 0,
}

T6.order = { "party", "repLow", "hurt", "gun", "kills", "night", "repHigh", "melee", "indoors" }

T6.rows = {
    { id = "T6_JOB", text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4c1beb6d0304fa") or getText("IGUI_ALifeRU_4c1beb6d0304fa")), impact = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_91ca785123e9ea") or getText("IGUI_ALifeRU_91ca785123e9ea")), priority = 50, parent = true },
    { id = "T6_TRADE", text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a6b5281a1cb853") or getText("IGUI_ALifeRU_a6b5281a1cb853")), impact = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_2220c2531384d9") or getText("IGUI_ALifeRU_2220c2531384d9")), priority = 51, parent = true },
    { id = "T6_AROUND", text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_1ee4b7509bbcf1") or getText("IGUI_ALifeRU_1ee4b7509bbcf1")), impact = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a3450e9252de20") or getText("IGUI_ALifeRU_a3450e9252de20")), priority = 52, parent = true },
    { id = "T6_FU_HOME_WAY", text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ca316d045c1280") or getText("IGUI_ALifeRU_ca316d045c1280")), impact = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_74a9438251eb48") or getText("IGUI_ALifeRU_74a9438251eb48")), priority = 6, after = "ASK_HOME", data = "home" },
    { id = "T6_FU_HOME_VISIT", text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_94eca226f42ccc") or getText("IGUI_ALifeRU_94eca226f42ccc")), impact = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_41496ff107fc4f") or getText("IGUI_ALifeRU_41496ff107fc4f")), risk = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_6288fdd5358f6c") or getText("IGUI_ALifeRU_6288fdd5358f6c")),
        priority = 7, after = "ASK_HOME", need = { kind = "rep", min = 2 } },
    { id = "T6_FU_DANGER_WHERE", text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b44ab9d3d1fabc") or getText("IGUI_ALifeRU_b44ab9d3d1fabc")), impact = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c6b66c9c331057") or getText("IGUI_ALifeRU_c6b66c9c331057")), risk = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b3dee6545dff92") or getText("IGUI_ALifeRU_b3dee6545dff92")),
        priority = 6, after = "ASK_DANGER", need = { kind = "rep", min = 1 } },
    { id = "T6_FU_DANGER_WHO", text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_0775dbbf305d02") or getText("IGUI_ALifeRU_0775dbbf305d02")), impact = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_d50a84306f0f56") or getText("IGUI_ALifeRU_d50a84306f0f56")), risk = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c79638c4df6ab9") or getText("IGUI_ALifeRU_c79638c4df6ab9")),
        priority = 7, after = "ASK_DANGER", need = { kind = "rep", min = 2 } },
    { id = "T6_FU_JOB_HELP", text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c6e5932e3516a1") or getText("IGUI_ALifeRU_c6e5932e3516a1")), impact = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_afd3b6a83bac81") or getText("IGUI_ALifeRU_afd3b6a83bac81")), priority = 6, after = "T6_JOB" },
    { id = "T6_FU_JOB_WHY", text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_045245d6cfde91") or getText("IGUI_ALifeRU_045245d6cfde91")), impact = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_9ae7c9f20c9b3d") or getText("IGUI_ALifeRU_9ae7c9f20c9b3d")), priority = 7, after = "T6_JOB" },
    { id = "T6_FU_TRADE_NEED", text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_af095abcc5d84c") or getText("IGUI_ALifeRU_af095abcc5d84c")), impact = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c82328250da455") or getText("IGUI_ALifeRU_c82328250da455")), priority = 6, after = "T6_TRADE" },
    { id = "T6_FU_TRADE_WHO", text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_9bc7aa56c66828") or getText("IGUI_ALifeRU_9bc7aa56c66828")), impact = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a0d5453c52e051") or getText("IGUI_ALifeRU_a0d5453c52e051")), priority = 7, after = "T6_TRADE" },
    { id = "T6_FU_AROUND_FRIEND", text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_38a74ef8ad3479") or getText("IGUI_ALifeRU_38a74ef8ad3479")), impact = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_5fbe47c5b6f9aa") or getText("IGUI_ALifeRU_5fbe47c5b6f9aa")), priority = 6, after = "T6_AROUND" },
    { id = "T6_FU_AROUND_AVOID", text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_7ae0ee15738401") or getText("IGUI_ALifeRU_7ae0ee15738401")), impact = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_e96c7c6c528e7a") or getText("IGUI_ALifeRU_e96c7c6c528e7a")), priority = 7, after = "T6_AROUND" },
}

T6.done = {}
T6.doneCount = 0
T6.adapters = {}

function T6.nowMs()
    if type(T6.adapters.nowMs) == "function" then return T6.adapters.nowMs() end
    if type(getTimestampMs) == "function" then return getTimestampMs() end
    return math.floor(os.time() * 1000)
end

function T6.on(name)
    local experiments = ProjectALife.Experiments
    if experiments == nil or type(experiments.enabled) ~= "function" then return false end
    if experiments.enabled("talk6") ~= true then return false end
    return name == nil or experiments.enabled(name) == true
end

function T6.keyOf(playerKey, uid)
    return tostring(playerKey) .. "|" .. tostring(uid)
end

function T6.mark(playerKey, uid, id, nowMs)
    if playerKey == nil or uid == nil or id == nil then return false end
    if T6.doneCount >= T6.numbers.doneMax then T6.done, T6.doneCount = {}, 0 end
    local key = T6.keyOf(playerKey, uid)
    local row = T6.done[key]
    if row == nil then
        row = {}
        T6.done[key] = row
        T6.doneCount = T6.doneCount + 1
    end
    row[id] = nowMs
    return true
end

function T6.recent(playerKey, uid, id, nowMs)
    local row = T6.done[T6.keyOf(playerKey, uid)]
    local at = row ~= nil and row[id] or nil
    if at == nil then return false end
    return nowMs - at <= T6.numbers.followWindowMs
end

function T6.pickFact(facts, used)
    if type(facts) ~= "table" then return nil end
    used = used or {}
    for _, id in ipairs(T6.order) do
        if facts[id] == true and used[id] ~= true then return id end
    end
    return nil
end

function T6.openKey(fact)
    return "T6_OPEN." .. tostring(fact)
end

function T6.hash(text)
    return FT.hash(text)
end

function T6.seenHas(list, text)
    if type(list) ~= "table" then return false end
    local value = T6.hash(text)
    for index = 1, #list do
        if list[index] == value then return true end
    end
    return false
end

function T6.seenPush(list, text)
    local value = T6.hash(text)
    for index = #list, 1, -1 do
        if list[index] == value then table.remove(list, index) end
    end
    list[#list + 1] = value
    while #list > T6.numbers.seenPerNpc do table.remove(list, 1) end
    return list
end

function T6.townLabel(x, y)
    local regions = ProjectALife.TownRegions
    if regions == nil or type(regions.distanceToTown) ~= "function" or x == nil or y == nil then return nil end
    local distance, town = regions.distanceToTown({ x = x, y = y })
    if town == nil or distance == nil or distance > T6.numbers.townNearTiles then return nil end
    return town.label
end

function T6.afterGate(row)
    return function(ctx, def)
        if ctx.record == nil or ctx.player == nil then return false, "gate" end
        local key = ProjectALife.Speech.playerKey(ctx.player)
        local now = T6.nowMs()
        if not T6.recent(key, ctx.record.uid, row.after, now) then return false, "gate" end
        return true
    end
end

function T6.rowGate(row)
    local after = row.after ~= nil and T6.afterGate(row) or nil
    return function(ctx, def)
        if not T6.on() then return false, "off" end
        if after ~= nil then return after(ctx, def) end
        return true
    end
end

function T6.merge()
    for key, set in pairs(ProjectALife.Talk6Lines.sets) do Lines.sets[key] = set end
end

function T6.register()
    for _, row in ipairs(T6.rows) do
        local def = { id = row.id, text = row.text, impact = row.impact, risk = row.risk, tab = "Personal", priority = row.priority,
            experiment = row.parent and "talk6_asks" or "talk6_follow", need = row.need,
            cooldownHours = row.parent and T6.numbers.askCooldownHours or T6.numbers.followCooldownHours,
            stances = { friendly = true, neutral = true } }
        def.gate = T6.rowGate(row)
        if Hook.register(def) then T6.metrics.rows = T6.metrics.rows + 1 end
    end
end

T6.merge()
T6.register()

return T6
