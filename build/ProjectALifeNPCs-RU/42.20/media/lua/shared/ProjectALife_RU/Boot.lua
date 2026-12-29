-- Project A-Life [RU] -- runtime localisation layer.
--
-- NOTE: this file is pure ASCII on purpose. PZ's Lua loader truncates non-ASCII
-- source characters. Read UTF-8 data independently of the server Translator.
--
-- Hooks:
--   1) ProjectALife.VisitorText.adapters.reader -- overlays translated visitor
--      .alife lines (keyed by file name + line number) over the base files.
--   2) ProjectALife.Speech substitution tables + Speech.render (address forms,
--      months, weekdays, streets, names, {town}, {date}, {v:...} tokens).
--   3) ProjectALife.Names intro / refusal lines and nicknames.
--   4) ProjectALife.VisitorDoLines.tokens.
--   5) ProjectALife.TalkTrees.riskOf (requirement hints).

local MOD_ID = "ProjectALifeNPCs_RU"
local dictionary
local broadcasts
local function readDictionary(path)
    local io = ProjectALife and ProjectALife.FileIO
    local open = (io and io.modReader) or getModFileReader
    if type(open) ~= "function" then return false end
    for _, id in ipairs({MOD_ID, "\\" .. MOD_ID}) do
        for _, name in ipairs({path, "common/" .. path}) do
            local ok, reader = pcall(open, id, name, false)
            if ok and reader then
                local data = {}
                local complete = pcall(function()
                    while true do
                        local line = reader:readLine()
                        if line == nil then break end
                        local pos = string.find(line, "\t", 1, true)
                        if not pos then error("invalid translation record") end
                        data[string.sub(line, 1, pos - 1)] = string.sub(line, pos + 1)
                    end
                end)
                pcall(function() reader:close() end)
                if complete then return data end
            end
        end
    end
    print("[ALIFE-RU] cannot read " .. path)
    return false
end

local function loadDictionary()
    if dictionary then return true end
    local data = readDictionary("alife_ru/dialogue.txt")
    if not data or not data.IGUI_ALifeBoot_months then return false end
    dictionary = data
    broadcasts = readDictionary("alife_ru/broadcasts.txt") or {}
    print("[ALIFE-RU] dialogue dictionary loaded")
    return true
end

-- B42 keeps mod translations in the TranslationString store: getTextOrNull()
-- sees them, while plain getText() may return the key itself.  Try both.
local function lookup(key)
    if dictionary and dictionary[key] then return dictionary[key] end
    if type(getTextOrNull) == "function" then
        local ok, value = pcall(getTextOrNull, key)
        if ok and type(value) == "string" and value ~= "" and value ~= key then return value end
    end
    if type(getText) == "function" then
        local ok, value = pcall(getText, key)
        if ok and type(value) == "string" and value ~= "" and value ~= key then return value end
    end
    return nil
end

local legacy
local function displayText(text)
    if type(text) ~= "string" then return text end
    if dictionary[text] then return dictionary[text] end
    if not string.match(text, "^IGUI_ALifeRU_%x+$") then return text end
    local value = lookup(text)
    if value then return value end
    if not legacy then legacy = readDictionary("alife_ru/legacy.txt") or {} end
    return legacy[text] or text
end

local function T(key)
    return lookup(key) or ""
end

local function L(key)
    local text = T(key)
    local out = {}
    for part in string.gmatch(text, "[^|]+") do out[#out + 1] = part end
    return out
end

local function P(key)
    return lookup(key)
end

local TOWNS = {
    ["Rosewood"] = "town_rosewood",
    ["Muldraugh"] = "town_muldraugh",
    ["West Point"] = "town_westpoint",
    ["Louisville"] = "town_louisville",
    ["March Ridge"] = "town_marchridge",
    ["Riverside"] = "town_riverside",
    ["Valley Station"] = "town_valleystation",
    ["Ekron"] = "town_ekron",
    ["Brandenburg"] = "town_brandenburg",
    ["Dixie"] = "town_dixie",
    ["Knox County"] = "town_knox",
    ["Fort Knox"] = "town_fortknox",
    ["Taylorsville"] = "town_taylorsville",
    ["Echo Creek"] = "town_echocreek",
    ["Fallas Lake"] = "town_fallaslake",
    ["Irvington"] = "town_irvington",
}

local function townName(value)
    if type(value) ~= "string" then return nil end
    local key = TOWNS[value]
    if key == nil then return nil end
    local name = P("IGUI_ALifeBoot_" .. key)
    if name == nil or name == "" then return nil end
    return name
end

local function rand(maximum)
    maximum = tonumber(maximum) or 1
    if maximum <= 1 then return 0 end
    if type(ZombRand) == "function" then return ZombRand(maximum) end
    return math.random(0, maximum - 1)
end

local function injectTown(text)
    if type(text) ~= "string" then return text end
    for english, russianKey in pairs(TOWNS) do
        if string.find(text, english, 1, true) ~= nil then
            local russian = T("IGUI_ALifeBoot_" .. russianKey)
            if russian ~= "" then
                text = string.gsub(text, english, function() return russian end)
            end
        end
    end
    return text
end

-- ------------------------------------------------------------------ visitor text
local function installTextReader()
    local PAL = ProjectALife
    if type(PAL) ~= "table" then return false end
    local Text = PAL.VisitorText
    if type(Text) ~= "table" then return false end
    if Text.ruReaderInstalled then return true end
    if type(getModFileReader) ~= "function" then return false end
    local FileIO = PAL.FileIO
    local function baseOpen(modId, path, create)
        if FileIO ~= nil and type(FileIO.modReader) == "function" then
            return FileIO.modReader(modId, path, create)
        end
        return getModFileReader(modId, path, create)
    end
    local function open(modId, path, create)
        local base = baseOpen(modId, path, create)
        if base == nil or type(base.readLine) ~= "function" then return base end
        local name = string.match(path, "([^/]+%.alife)$") or "x"
        local prefix = "IGUI_ALifeRU_overlay_" .. name .. "_"
        local no = 0
        local proxy = {}
        function proxy.readLine(self)
            no = no + 1
            local line = base.readLine(base)
            if type(line) ~= "string" then return line end
            local key = prefix .. tostring(no)
            local value = lookup(key)
            if value ~= nil then
                -- only overlay when the base line still has the same record key
                local a = string.match(line, "^%s*(%S+)")
                local b = string.match(value, "^%s*(%S+)")
                if a ~= nil and a == b then return value end
            end
            return line
        end
        function proxy.close(self)
            pcall(function() base.close(base) end)
        end
        return proxy
    end
    Text.adapters = Text.adapters or {}
    Text.adapters.reader = open
    Text.ruReaderInstalled = true
    return true
end

-- ------------------------------------------------------------------ speech tables
local function addressForms()
    return {
    sir = L("IGUI_ALifeBoot_addr_sir"),
    mister = L("IGUI_ALifeBoot_addr_mister"),
    he = L("IGUI_ALifeBoot_addr_he"),
    him = L("IGUI_ALifeBoot_addr_him"),
    his = L("IGUI_ALifeBoot_addr_his"),
    hers = L("IGUI_ALifeBoot_addr_hers"),
    himself = L("IGUI_ALifeBoot_addr_himself"),
    }
end

local function ruTime(hour)
    hour = tonumber(hour) or 12
    if hour == 0 then return T("IGUI_ALifeBoot_time_midnight") end
    if hour == 12 then return T("IGUI_ALifeBoot_time_noon") end
    if hour < 4 then return string.format(T("IGUI_ALifeBoot_time_night"), hour) end
    if hour < 12 then return string.format(T("IGUI_ALifeBoot_time_morning"), hour) end
    if hour == 13 then return T("IGUI_ALifeBoot_time_day13") end
    if hour < 18 then return string.format(T("IGUI_ALifeBoot_time_day"), hour - 12) end
    if hour == 19 then return T("IGUI_ALifeBoot_time_evening7") end
    return string.format(T("IGUI_ALifeBoot_time_evening"), hour - 12)
end

local function ruDate(clock)
    clock = clock or {}
    local month = tonumber(clock.month) or 7
    local day = tonumber(clock.day) or 1
    local months = L("IGUI_ALifeBoot_months")
    local july = T("IGUI_ALifeBoot_val_july")
    return day .. " " .. (months[month] or july)
end

local function combatLine(text)
    if type(text) ~= "string" then return text end
    return dictionary["combat:" .. text] or text
end

local function installSpeech()
    local PAL = ProjectALife
    if type(PAL) ~= "table" then return false end
    local Speech = PAL.Speech
    if type(Speech) ~= "table" then return false end
    if Speech.ruInstalled then return true end
    if type(Speech.render) ~= "function" or type(Speech.gendered) ~= "function" then return false end

    local names = L("IGUI_ALifeBoot_names")
    local streets = L("IGUI_ALifeBoot_streets")
    local weekdays = L("IGUI_ALifeBoot_weekdays")
    local letters = L("IGUI_ALifeBoot_unit_letters")
    local companyNames = L("IGUI_ALifeBoot_companies")
    local militaryWords = {}
    for i, word in ipairs({"Alpha", "Bravo", "Charlie", "Delta", "Echo", "Hotel"}) do
        militaryWords[word] = companyNames[i]
    end
    for i, word in ipairs({"One", "Two", "Three", "Four", "Five", "Six"}) do
        militaryWords[word] = tostring(i)
    end

    Speech.addressForms = addressForms()
    Speech.names = names
    Speech.streets = streets
    Speech.months = L("IGUI_ALifeBoot_months")
    Speech.weekdays = weekdays

    local function value(key, vars, shell, sx, sy, clockBox)
        if vars[key] ~= nil then
            local raw = tostring(vars[key])
            return townName(raw) or raw
        end
        local nearby = (key == "address" or key == "street")
            and type(Speech.realPlaces) == "function" and Speech.realPlaces()
        if key == "town" or nearby then
            local near = nil
            if type(Speech.nearestTown) == "function" then
                local ok, found = pcall(Speech.nearestTown, sx, sy)
                if ok then near = found end
            end
            if nearby then
                if type(near) ~= "string" or near == "" then return T("IGUI_ALifeBoot_local_" .. key) end
                return string.format(T("IGUI_ALifeBoot_near_" .. key), townName(near) or near)
            end
            return townName(near) or T("IGUI_ALifeBoot_val_here")
        end
        if key == "destination" then return T("IGUI_ALifeBoot_val_somewhere_quieter") end
        if key == "den" then return T("IGUI_ALifeBoot_val_den") end
        local clock = clockBox.value
        if clock == nil then
            clock = type(Speech.clock) == "function" and Speech.clock() or {}
            clockBox.value = clock
        end
        if key == "day" then return tostring((tonumber(clock.daysSurvived) or 0) + 1) end
        if key == "date" then return ruDate(clock) end
        if key == "time" then return ruTime(clock.hour) end
        if key == "weekday" then
            local index = 1
            if type(Speech.weekday) == "function" then
                local ok, found = pcall(Speech.weekday, clock.year, clock.month, clock.day)
                if ok and tonumber(found) ~= nil then index = tonumber(found) + 1 end
            end
            return weekdays[index] or weekdays[4]
        end
        if key == "weapon" then return T("IGUI_ALifeBoot_val_weapon") end
        if key == "faction" or key == "group" then return T("IGUI_ALifeBoot_val_some_crew") end
        if key == "name" and #names > 0 then return names[rand(#names) + 1] end
        if key == "street" and #streets > 0 then return streets[rand(#streets) + 1] end
        if key == "address" and #streets > 0 then
            return tostring(100 + rand(8900)) .. " " .. streets[rand(#streets) + 1]
        end
        if key == "unit" or key == "callsign" then
            if type(Speech.military) == "function" and Speech.military(shell)
                and type(Speech.militaryCallsign) == "function" then
                local call = Speech.militaryCallsign()
                return (string.gsub(call, "%a+", function(word) return militaryWords[word] or word end))
            end
            local letter = letters[rand(#letters) + 1] or "A"
            return tostring(1 + rand(9)) .. "-" .. letter .. "-" .. tostring(10 + rand(80))
        end
        if key == "from" or key == "to" then return T("IGUI_ALifeBoot_val_down_the_road") end
        if key == "count" then return T("IGUI_ALifeBoot_val_a_few") end
        if key == "where" then return T("IGUI_ALifeBoot_val_not_far") end
        if key == "kind" then return T("IGUI_ALifeBoot_val_place") end
        return key
    end

    function Speech.render(text, vars, shell, psex)
        if type(text) ~= "string" then return nil end
        text = combatLine(text)
        text = dictionary[text] or text
        vars = type(vars) == "table" and vars or {}
        text = Speech.gendered(text, Speech.sexCode(psex) or Speech.sexCode(vars.psex), shell)
        local sx, sy = nil, nil
        if shell ~= nil then pcall(function() sx, sy = shell:getX(), shell:getY() end) end
        local box = {}
        local rendered = string.gsub(text, "{([a-z]+)}", function(key)
            return tostring(value(key, vars, shell, sx, sy, box))
        end)
        rendered = injectTown(rendered)
        local radioFreq = PAL.RadioFreq
        if radioFreq ~= nil and radioFreq.shift ~= nil then rendered = radioFreq.relabel(rendered) end
        local first = string.find(rendered, "%a")
        if first ~= nil then
            rendered = string.sub(rendered, 1, first - 1)
                .. string.upper(string.sub(rendered, first, first)) .. string.sub(rendered, first + 1)
        end
        return Speech.guard().strip(rendered)
    end

    -- corpusCaption can return these fragments without calling render.
    local fallback = Speech.combatFallback
    if type(fallback) == "function" then
        Speech.combatFallback = function(event)
            return combatLine(fallback(event))
        end
    end
    local injury = Speech.injuryLine
    if type(injury) == "function" then
        Speech.injuryLine = function(shell, event, reason)
            return combatLine(injury(shell, event, reason))
        end
    end
    Speech.ruInstalled = true
    return true
end

local function installDoLines()
    local PAL = ProjectALife
    if type(PAL) ~= "table" then return false end
    local DoLines = PAL.VisitorDoLines
    if type(DoLines) ~= "table" or type(DoLines.tokens) ~= "table" then return false end
    if DoLines.ruInstalled then return true end
    DoLines.tokens = {
        He = L("IGUI_ALifeBoot_v_He"), he = L("IGUI_ALifeBoot_v_he"), His = L("IGUI_ALifeBoot_v_His"),
        his = L("IGUI_ALifeBoot_v_his"), him = L("IGUI_ALifeBoot_v_him"), Him = L("IGUI_ALifeBoot_v_Him"),
        himself = L("IGUI_ALifeBoot_v_himself"),
    }
    DoLines.ruInstalled = true
    return true
end

local function installNames()
    local PAL = ProjectALife
    if type(PAL) ~= "table" then return false end
    local Names = PAL.Names
    if type(Names) ~= "table" then return false end
    if Names.ruInstalled then return true end
    Names.introLines = {
        any = L("IGUI_ALifeName_intro_any"),
        law = L("IGUI_ALifeName_intro_law"),
        military = L("IGUI_ALifeName_intro_military"),
        rough = L("IGUI_ALifeName_intro_rough"),
    }
    Names.refuseLines = L("IGUI_ALifeName_refuse")
    if type(Names.nicknames) == "table" then
        Names.nicknames.male = L("IGUI_ALifeName_nick_male")
        Names.nicknames.female = L("IGUI_ALifeName_nick_female")
    end
    Names.ruInstalled = true
    return true
end

local function installTreeRisk()
    local PAL = ProjectALife
    if type(PAL) ~= "table" then return false end
    local Trees = PAL.TalkTrees
    if type(Trees) ~= "table" or type(Trees.riskOf) ~= "function" then return false end
    if Trees.ruRiskInstalled then return true end
    local base = Trees.riskOf
    Trees.riskOf = function(need)
        local value = base(need)
        if type(need) ~= "table" or type(value) ~= "string" then return value end
        if need.kind == "rep" then return T("IGUI_ALifeBoot_risk_rep") end
        if need.kind == "skill" then
            local perk = tostring(need.perk or "")
            local Text = PAL.Text
            if type(Text) == "table" and type(Text.ui) == "function" then
                local ok, shown = pcall(Text.ui, perk)
                if ok and type(shown) == "string" then perk = shown end
            end
            return string.format(T("IGUI_ALifeBoot_risk_skill"), string.lower(perk))
        end
        return value
    end
    Trees.ruRiskInstalled = true
    return true
end

-- Translate values only. Keep identifiers, parser inputs and routing fields
-- intact even when their spelling coincides with a short conversation option.
local protected = {
    id=true, topic=true, group=true, words=true, perk=true, kind=true,
    patterns=true, keywords=true, order=true, ask=true, intent=true,
    gate=true, need=true, effect=true, who=true, next=true, go=true,
    after=true, jobPatterns=true, adapters=true, metrics=true, g=true,
}
local function translate(data, seen)
    if type(data) ~= "table" or seen[data] then return end
    seen[data] = true
    for key, value in pairs(data) do
        if not protected[key] then
            if type(value) == "table" then
                translate(value, seen)
            elseif type(value) == "string" and dictionary[value] then
                data[key] = dictionary[value]
            end
        end
    end
end

-- Each raw list alternates speaker and text. NPC speakers are numeric IDs.
-- Match both the position and the original text to tolerate mod updates.
local function translateExchange(id, raw, ready, radio)
    if type(id) ~= "string" then return end
    local prefix = (radio and "r:" or "s:") .. id .. ":"
    if type(raw) == "table" then
        for i = 2, #raw, 2 do
            if type(raw[i]) == "string" then
                local key = prefix .. tostring(math.floor(i / 2)) .. ":" .. raw[i]
                raw[i] = broadcasts[key] or raw[i]
            end
            if radio and type(raw[i-1]) == "string" then
                raw[i-1] = broadcasts["p:" .. raw[i-1]] or raw[i-1]
            end
        end
    elseif type(ready) == "table" then
        for i, line in ipairs(ready) do
            if type(line) == "table" and type(line.t) == "string" then
                line.t = broadcasts[prefix .. tostring(i) .. ":" .. line.t] or line.t
                if radio and type(line.sp) == "string" then
                    line.sp = broadcasts["p:" .. line.sp] or line.sp
                end
            end
        end
    end
end

local function installRows(owner)
    if not owner or owner.ruRows or type(owner.rowsOf) ~= "function" then return end
    local rowsOf = owner.rowsOf
    owner.rowsOf = function(id)
        local rows = rowsOf(id)
        if type(id) == "string" and (string.match(id, "^radio_") or string.find(id, "scenes_", 1, true)) then
            local radio = string.match(id, "^radio_") ~= nil
            for _, row in ipairs(rows) do
                translateExchange(row[1], row[radio and 8 or 5], nil, radio)
            end
            return rows
        end
        -- The original guard tests weapon words and fragment length before
        -- choosing a bark. Keep its input in English until Speech.render.
        if type(id) == "string" and dictionary["combat-shard:" .. id] then return rows end
        local seen = {}
        for _, row in ipairs(rows) do translate(row[3], seen) end
        return rows
    end
    owner.ruRows = true
end

local modules = {
    "TalkTreesData", "FactionTalkData", "FactionTalkLines", "TalkQuestionRows",
    "TalkOrderRows", "HomeLeaveRows", "PartyRows", "TalkWinterRows", "TalkGeneral",
    "TalkRowLines", "Talk3React", "Talk4Ask", "Talk5Home", "Talk6", "Talk6Lines",
    "TalkSituation", "TaskBoardText",
}
local function installDialogue(pal)
    local seen = {}
    for _, name in ipairs(modules) do translate(pal[name], seen) end
    if pal.DialogueRoles then translate(pal.DialogueRoles.definitions, seen) end
    if pal.TalkIntents then
        translate(pal.TalkIntents.choices, seen)
        translate(pal.TalkIntents.choiceVariants, seen)
    end
    local data = pal.DialogueData
    if data then
        installRows(data)
        for _, group in ipairs({"segments", "scenes"}) do
            local radio = group == "segments"
            for _, entry in ipairs(data[group] or {}) do
                -- Avoid forcing A-Life to materialise its lazy lists.
                local ready = nil
                if not entry.raw then ready = entry[radio and "lines" or "turns"] end
                translateExchange(entry.id, entry.raw, ready, radio)
            end
        end
        for _, field in ipairs({"replies", "yesPools", "noPools"}) do
            translate(data[field], seen)
        end
    end
    if pal.VoiceTextFallback then
        for _, field in ipairs({"lines", "categories"}) do
            local lines = pal.VoiceTextFallback[field]
            if type(lines) == "table" then
                for key, text in pairs(lines) do lines[key] = combatLine(text) end
            end
        end
    end
    if pal.VisitorDoLines then
        installRows(pal.VisitorDoLines)
        translate(pal.VisitorDoLines.pools, seen)
    end
    local registry = pal.TreeRegistry
    if registry then
        translate(registry.trees, seen)
        translate(registry.lines, seen)
        if not registry.ruFetch and type(registry.fetch) == "function" then
            local fetch = registry.fetch
            registry.fetch = function(name, present)
                local tree = fetch(name, present)
                translate(tree, {})
                return tree
            end
            registry.ruFetch = true
        end
    end
end

-- Some server replies are literals created inside functions after startup.
local function localizePayload(payload)
    if type(payload) ~= "table" then return end
    for _, key in ipairs({"text", "label", "prompt", "hint", "message"}) do
        local value = payload[key]
        if type(value) == "string" then payload[key] = displayText(value) end
    end
    for _, key in ipairs({"choices", "options"}) do
        if type(payload[key]) == "table" then
            for _, row in ipairs(payload[key]) do localizePayload(row) end
        end
    end
    if type(payload.dlgTrees) == "table" then localizePayload(payload.dlgTrees) end
    if type(payload.offer) == "table" then
        for _, rows in pairs(payload.offer) do
            if type(rows) == "table" then
                for _, row in ipairs(rows) do localizePayload(row) end
            end
        end
    end
end

-- A remote server may send English or old translation keys. Only change
-- visible labels, never the tab names or IDs used to route a selection.
local function installClient(pal)
    local trees = pal.UI2TalkTrees
    if trees and trees.labels then
        trees.labels.Info = lookup("IGUI_ALifeUI_7c86f8b35bc59c3d") or dictionary["tab:Info"] or trees.labels.Info
        trees.labels.Trade = lookup("IGUI_ALifeUI_0e2f37f737bdb1c2") or dictionary["tab:Trade"] or trees.labels.Trade
        trees.labels.Tasks = lookup("IGUI_ALifeUI_0e26330d357b44bc") or dictionary["tab:Tasks"] or trees.labels.Tasks
    end
    if trees then
        for _, name in ipairs({"promptRows", "runRows"}) do
            local original = trees[name]
            if type(original) == "function" and not trees["ru_" .. name] then
                trees[name] = function(win, topic)
                    local rows = original(win, topic)
                    for _, row in ipairs(rows) do row.text = displayText(row.text) end
                    return rows
                end
                trees["ru_" .. name] = true
            end
        end
    end
    for _, name in ipairs({"TalkMenu", "UI2Talk", "TalkCinema"}) do
        local window = pal[name] and pal[name].Window
        if window and type(window.append) == "function" and window.append ~= window.ruAppend then
            local append = window.append
            window.ruAppend = function(self, text, speaker)
                return append(self, displayText(text), speaker)
            end
            window.append = window.ruAppend
        end
    end
end

local function installSend(owner)
    if not owner or owner.ruSend or type(owner.send) ~= "function" then return end
    local send = owner.send
    owner.send = function(player, command, payload)
        localizePayload(payload)
        return send(player, command, payload)
    end
    owner.ruSend = true
end

local function installAll()
    if not ProjectALife or not loadDictionary() then return end
    installDialogue(ProjectALife)
    installClient(ProjectALife)
    installSend(ProjectALife.TreeServer)
    installSend(ProjectALife.AnswerChannel)
    local talk = ProjectALife.Talk
    if talk and not talk.ruReply and type(talk.choiceReply) == "function" then
        local reply = talk.choiceReply
        talk.choiceReply = function(player, payload)
            localizePayload(payload)
            return reply(player, payload)
        end
        talk.ruReply = true
    end
    installTextReader()
    installSpeech()
    installDoLines()
    installNames()
    installTreeRisk()
end

installAll()

local function hook(event, fn)
    pcall(function()
        if event ~= nil and type(event.Add) == "function" then event.Add(fn) end
    end)
end

if Events ~= nil then
    hook(Events.OnGameBoot, installAll)
    hook(Events.OnGameStart, installAll)
    hook(Events.OnServerStarted, installAll)
    hook(Events.OnPostMapLoad, installAll)
end

return true
