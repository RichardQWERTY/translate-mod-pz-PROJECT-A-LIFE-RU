-- Project A-Life [RU] -- runtime localisation layer.
--
-- NOTE: this file is pure ASCII on purpose. PZ's Lua loader truncates non-ASCII
-- source characters, so every Russian string is fetched from the RU translation
-- table (Translate/RU/IG_UI.json) with getText().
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

-- B42 keeps mod translations in the TranslationString store: getTextOrNull()
-- sees them, while plain getText() may return the key itself.  Try both.
local function lookup(key)
    if type(getTextOrNull) == "function" then
        local ok, value = pcall(getTextOrNull, key)
        if ok and type(value) == "string" and value ~= "" and value ~= key then return value end
        return nil
    end
    if type(getText) == "function" then
        local ok, value = pcall(getText, key)
        if ok and type(value) == "string" and value ~= "" and value ~= key then return value end
    end
    return nil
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
        local name = string.match(path, "([^/]+)%.alife$") or "x"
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
local ADDRESS = {
    sir = L("IGUI_ALifeBoot_addr_sir"),
    mister = L("IGUI_ALifeBoot_addr_mister"),
    he = L("IGUI_ALifeBoot_addr_he"),
    him = L("IGUI_ALifeBoot_addr_him"),
    his = L("IGUI_ALifeBoot_addr_his"),
    hers = L("IGUI_ALifeBoot_addr_hers"),
    himself = L("IGUI_ALifeBoot_addr_himself"),
}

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

    Speech.addressForms = ADDRESS
    Speech.names = names
    Speech.streets = streets
    Speech.months = L("IGUI_ALifeBoot_months")
    Speech.weekdays = weekdays

    local function value(key, vars, shell, sx, sy, clockBox)
        if vars[key] ~= nil then
            local raw = tostring(vars[key])
            return townName(raw) or raw
        end
        if key == "town" then
            local near = nil
            if type(Speech.nearestTown) == "function" then
                local ok, found = pcall(Speech.nearestTown, sx, sy)
                if ok then near = found end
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
                return Speech.militaryCallsign()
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

local function installAll()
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
