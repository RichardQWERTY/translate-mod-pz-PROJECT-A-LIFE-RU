require "ProjectALife/Core/ALifeExperiments"
require "ProjectALife/Talk/ALifeFactionTalkData"
require "ProjectALife/Talk/ALifeFactionTalk"
require "ProjectALife/Talk/ALifeFactionTalkLines"
require "ProjectALife/World/ALifeTownRegions"

ProjectALife = ProjectALife or {}

local T5 = { metrics = { told = 0, refused = 0, cant = 0, none = 0, stall = 0, again = 0, longTalk = 0, promoted = 0 } }
ProjectALife.Talk5Home = T5

T5.numbers = {
    minLevel = { civ = 0, work = 0, rescue = 0, law = 2, mil = 3, out = 4, raid = 99 },
    warmLevel = 3,
    longTalkCount = 6,
    longTalkLevel = 1,
    ackMs = 7000,
}

T5.ui = {
    added = { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_16cc0fdef402a6") or getText("IGUI_ALifeRU_16cc0fdef402a6")) },
    updated = { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ced5f9d858ae80") or getText("IGUI_ALifeRU_ced5f9d858ae80")) },
    home = { impact = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_11c0c70e947c78") or getText("IGUI_ALifeRU_11c0c70e947c78")), risk = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_47a0ffd82d008b") or getText("IGUI_ALifeRU_47a0ffd82d008b")) },
}

T5.poolSwaps = { { pool = "police", from = "ASK_JOB_BEFORE", to = "ASK_HOME" }, { pool = "soldier", from = "ASK_FORT_KNOX", to = "ASK_HOME" } }

function T5.on(name)
    local experiments = ProjectALife.Experiments
    return experiments ~= nil and type(experiments.enabled) == "function" and experiments.enabled(name)
end

function T5.patchPools()
    local Data = ProjectALife.FactionTalkData
    if not T5.on("talk5_pool") or Data == nil then return 0 end
    local swapped = 0
    for _, swap in ipairs(T5.poolSwaps) do
        local ids = Data.pools[swap.pool]
        if type(ids) == "table" then
            local has = false
            for _, id in ipairs(ids) do if id == swap.to then has = true end end
            if not has then
                for index, id in ipairs(ids) do
                    if id == swap.from then ids[index] = swap.to; swapped = swapped + 1 end
                end
            end
        end
    end
    local slot = (Data.limits.visible or 4)
    for _, ids in pairs(Data.pools) do
        local at = nil
        for index, id in ipairs(ids) do if id == "ASK_HOME" then at = index end end
        if at ~= nil and at > slot then
            ids[at], ids[slot] = ids[slot], ids[at]
            T5.metrics.promoted = T5.metrics.promoted + 1
        end
    end
    local impacts = Data.impacts
    if type(impacts) == "table" and type(impacts.ASK_HOME) == "table" then
        impacts.ASK_HOME = { impact = T5.ui.home.impact, risk = T5.ui.home.risk }
    end
    return swapped
end

function T5.verdict(info, ctx)
    local group = type(info) == "table" and info.group or "civ"
    if ctx.stance == "hostile" or ctx.stance == "careful" then return "refuse" end
    if group == "raid" then return "refuse" end
    if ctx.trader == true then return "stall" end
    local minimum = T5.numbers.minLevel[group] or 0
    if (tonumber(ctx.level) or 0) < minimum then
        if group == "law" or group == "mil" then return "cant" end
        return "refuse"
    end
    if ctx.hasHome ~= true then return "none" end
    if (tonumber(ctx.level) or 0) >= T5.numbers.warmLevel then return "warm" end
    return "tell"
end

function T5.areaOf(x, y)
    local regions = ProjectALife.TownRegions
    x, y = tonumber(x), tonumber(y)
    if regions == nil or x == nil or y == nil then return nil, nil end
    local town = regions.at({ x = x, y = y })
    if town ~= nil then
        local fx = (x - town.minX) / math.max(1, town.maxX - town.minX)
        local fy = (y - town.minY) / math.max(1, town.maxY - town.minY)
        local north = fy < 0.33 and "north" or (fy > 0.67 and "south" or nil)
        local side = fx < 0.33 and "west" or (fx > 0.67 and "east" or nil)
        local part = "the middle of "
        if north ~= nil and side ~= nil then part = "the " .. north .. side .. " side of "
        elseif north ~= nil then part = "the " .. north .. " end of "
        elseif side ~= nil then part = "the " .. side .. " side of " end
        return town.label, (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b308262083271f") or getText("IGUI_ALifeRU_b308262083271f")) .. part .. town.label
    end
    local distance, near = regions.distanceToTown({ x = x, y = y })
    if near == nil or tonumber(distance) == nil then return nil, nil end
    if distance <= 300 then return near.label, (getTextOrNull and getTextOrNull("IGUI_ALifeRU_75a0897cd41eda") or getText("IGUI_ALifeRU_75a0897cd41eda")) .. near.label end
    return near.label, (getTextOrNull and getTextOrNull("IGUI_ALifeRU_7d7961e1b02370") or getText("IGUI_ALifeRU_7d7961e1b02370")) .. near.label
end

T5.placeKinds = { church = true, store = true, diner = true, motel = true, station = true, firehouse = true, clinic = true,
    [(getTextOrNull and getTextOrNull("IGUI_ALifeRU_1fd3db4ae532fb") or getText("IGUI_ALifeRU_1fd3db4ae532fb"))] = true, warehouse = true, [(getTextOrNull and getTextOrNull("IGUI_ALifeRU_de63080a7561f6") or getText("IGUI_ALifeRU_de63080a7561f6"))] = true, school = true }

function T5.kindWord(kind)
    if kind == "camp" or kind == "house" or kind == "outpost" or kind == "post" or kind == "stall" then return kind end
    if T5.placeKinds[kind] == true and T5.on("populate_home_link") == true then return kind end
    return "place"
end

function T5.pick(key, info)
    local Lines = ProjectALife.FactionTalkLines
    local set = Lines ~= nil and Lines.sets[key] or nil
    if type(set) ~= "table" then return nil end
    local profession = type(info) == "table" and info.profession or nil
    local group = type(info) == "table" and info.group or nil
    local list = set[profession]
    if type(list) ~= "table" then list = set[group] end
    if type(list) ~= "table" then list = set.any end
    if type(list) ~= "table" then return nil end
    local records = {}
    for index = 1, #list do records[index] = { t = list[index], w = 1 } end
    return records
end

local sets = {
    ["T5_HOME.tell"] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_e22253d0b5298f") or getText("IGUI_ALifeRU_e22253d0b5298f")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_56de317c7b6ad2") or getText("IGUI_ALifeRU_56de317c7b6ad2")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_6cc804c950727a") or getText("IGUI_ALifeRU_6cc804c950727a")),
            (getTextOrNull and getTextOrNull("IGUI_ALifeRU_85164c919934c3") or getText("IGUI_ALifeRU_85164c919934c3")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_5b9d6c7614045d") or getText("IGUI_ALifeRU_5b9d6c7614045d")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_342a9a7d162d39") or getText("IGUI_ALifeRU_342a9a7d162d39")) },
        civ = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_2367900bfc704d") or getText("IGUI_ALifeRU_2367900bfc704d")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_7c1e3decbf8351") or getText("IGUI_ALifeRU_7c1e3decbf8351")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_12008aca133b3e") or getText("IGUI_ALifeRU_12008aca133b3e")) },
        work = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_6374adca9d16fc") or getText("IGUI_ALifeRU_6374adca9d16fc")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ee59e7d411ad6d") or getText("IGUI_ALifeRU_ee59e7d411ad6d")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_e03dadbb70fe32") or getText("IGUI_ALifeRU_e03dadbb70fe32")) },
        rescue = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4dbfdab5438ab9") or getText("IGUI_ALifeRU_4dbfdab5438ab9")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_7e1d3b2a5cd108") or getText("IGUI_ALifeRU_7e1d3b2a5cd108")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_e475f4ad25b33c") or getText("IGUI_ALifeRU_e475f4ad25b33c")) },
        medic = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_40e94f3cb93bb1") or getText("IGUI_ALifeRU_40e94f3cb93bb1")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_19ca2c5072a46b") or getText("IGUI_ALifeRU_19ca2c5072a46b")) },
        farmer = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_bcbb19eea4b6c3") or getText("IGUI_ALifeRU_bcbb19eea4b6c3")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_139363ce80a444") or getText("IGUI_ALifeRU_139363ce80a444")) },
        mechanic = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_91ea3acec2d89b") or getText("IGUI_ALifeRU_91ea3acec2d89b")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_6bc42cb0769f60") or getText("IGUI_ALifeRU_6bc42cb0769f60")) },
        builder = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_3864685ed89db2") or getText("IGUI_ALifeRU_3864685ed89db2")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f9365d35071afb") or getText("IGUI_ALifeRU_f9365d35071afb")) },
        clergy = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_0a6be9192c6395") or getText("IGUI_ALifeRU_0a6be9192c6395")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4aa6300b5c47e3") or getText("IGUI_ALifeRU_4aa6300b5c47e3")) },
        firefighter = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_51c599cb8063a2") or getText("IGUI_ALifeRU_51c599cb8063a2")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_02459c5dcaf75e") or getText("IGUI_ALifeRU_02459c5dcaf75e")) },
        law = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_373a96d76b8f79") or getText("IGUI_ALifeRU_373a96d76b8f79")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_227b864fc0c3e0") or getText("IGUI_ALifeRU_227b864fc0c3e0")) },
        mil = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_fa4b0988511add") or getText("IGUI_ALifeRU_fa4b0988511add")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_28a24ea87189f3") or getText("IGUI_ALifeRU_28a24ea87189f3")) },
    },
    ["T5_HOME.warm"] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b99b7b87399c20") or getText("IGUI_ALifeRU_b99b7b87399c20")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_14d7d7d7a03ecc") or getText("IGUI_ALifeRU_14d7d7d7a03ecc")),
            (getTextOrNull and getTextOrNull("IGUI_ALifeRU_6e53db8bfb844f") or getText("IGUI_ALifeRU_6e53db8bfb844f")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_0ffdaae8912afa") or getText("IGUI_ALifeRU_0ffdaae8912afa")) },
        law = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a0294880f6e12f") or getText("IGUI_ALifeRU_a0294880f6e12f")) },
        mil = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_fdb78ea5a6c1b0") or getText("IGUI_ALifeRU_fdb78ea5a6c1b0")) },
        out = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c464d1da77af9a") or getText("IGUI_ALifeRU_c464d1da77af9a")) },
    },
    ["T5_HOME.stall"] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_7c23a3cc4e8cba") or getText("IGUI_ALifeRU_7c23a3cc4e8cba")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_fc24cca5554bf8") or getText("IGUI_ALifeRU_fc24cca5554bf8")),
            (getTextOrNull and getTextOrNull("IGUI_ALifeRU_6c7b508eae3c1a") or getText("IGUI_ALifeRU_6c7b508eae3c1a")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_40cab349e0d87f") or getText("IGUI_ALifeRU_40cab349e0d87f")) },
    },
    ["T5_HOME.again"] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_8b5a148f58abb4") or getText("IGUI_ALifeRU_8b5a148f58abb4")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b08afa31c895a2") or getText("IGUI_ALifeRU_b08afa31c895a2")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_8df48579fd601b") or getText("IGUI_ALifeRU_8df48579fd601b")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_86257fb4f85df0") or getText("IGUI_ALifeRU_86257fb4f85df0")) },
        civ = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_e2d515f6ad54d2") or getText("IGUI_ALifeRU_e2d515f6ad54d2")) },
        work = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_e89c0976c65bad") or getText("IGUI_ALifeRU_e89c0976c65bad")) },
        rescue = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c52070ae5dfdcb") or getText("IGUI_ALifeRU_c52070ae5dfdcb")) },
    },
    ["T5_HOME.refuse"] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_7848bbb99925b6") or getText("IGUI_ALifeRU_7848bbb99925b6")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_8b71c93f65c931") or getText("IGUI_ALifeRU_8b71c93f65c931")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_551d0285768115") or getText("IGUI_ALifeRU_551d0285768115")) },
        civ = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_0b98196e58e3c1") or getText("IGUI_ALifeRU_0b98196e58e3c1")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_d1dfaece5a0ecb") or getText("IGUI_ALifeRU_d1dfaece5a0ecb")) },
        work = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_03b042b10fe374") or getText("IGUI_ALifeRU_03b042b10fe374")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_837eb7b59cb97c") or getText("IGUI_ALifeRU_837eb7b59cb97c")) },
        rescue = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f49fd4c814d559") or getText("IGUI_ALifeRU_f49fd4c814d559")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a0e7a82e24013d") or getText("IGUI_ALifeRU_a0e7a82e24013d")) },
        law = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_df9e7474b939b3") or getText("IGUI_ALifeRU_df9e7474b939b3")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f51b48e5a3c353") or getText("IGUI_ALifeRU_f51b48e5a3c353")) },
        mil = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_401380f615eb74") or getText("IGUI_ALifeRU_401380f615eb74")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_514b9b3a05ac5f") or getText("IGUI_ALifeRU_514b9b3a05ac5f")) },
        out = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_d6796ff024e787") or getText("IGUI_ALifeRU_d6796ff024e787")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_886d57735c3484") or getText("IGUI_ALifeRU_886d57735c3484")) },
        raid = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_79adb06b8995af") or getText("IGUI_ALifeRU_79adb06b8995af")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f274fa69ab9a2c") or getText("IGUI_ALifeRU_f274fa69ab9a2c")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_7e2ef48e3a9bd4") or getText("IGUI_ALifeRU_7e2ef48e3a9bd4")) },
    },
    ["T5_HOME.cant"] = {
        law = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b4fedf03fdfad5") or getText("IGUI_ALifeRU_b4fedf03fdfad5")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_1b28c8849d8fa6") or getText("IGUI_ALifeRU_1b28c8849d8fa6")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_66279ec117228f") or getText("IGUI_ALifeRU_66279ec117228f")) },
        mil = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_05ad69648c91b7") or getText("IGUI_ALifeRU_05ad69648c91b7")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_e743618e59ae47") or getText("IGUI_ALifeRU_e743618e59ae47")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_980b58fa4e6259") or getText("IGUI_ALifeRU_980b58fa4e6259")) },
        out = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_5ffa5528945671") or getText("IGUI_ALifeRU_5ffa5528945671")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_5f9ca9728631c3") or getText("IGUI_ALifeRU_5f9ca9728631c3")) },
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_7ac3a958b13cbb") or getText("IGUI_ALifeRU_7ac3a958b13cbb")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_23967162bc3444") or getText("IGUI_ALifeRU_23967162bc3444")) },
    },
    ["T5_HOME.none"] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_431fd1ed92e8dd") or getText("IGUI_ALifeRU_431fd1ed92e8dd")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a951d8076d1295") or getText("IGUI_ALifeRU_a951d8076d1295")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_da9b4ceac18c35") or getText("IGUI_ALifeRU_da9b4ceac18c35")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_6808952249d0db") or getText("IGUI_ALifeRU_6808952249d0db")) },
        civ = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_277d7d9d4a0c4f") or getText("IGUI_ALifeRU_277d7d9d4a0c4f")) },
        work = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_e81767aa5364bb") or getText("IGUI_ALifeRU_e81767aa5364bb")) },
        rescue = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_6f7c0c854e437d") or getText("IGUI_ALifeRU_6f7c0c854e437d")) },
    },
}

function T5.mergeLines()
    local Lines = ProjectALife.FactionTalkLines
    if Lines == nil then return 0 end
    local count = 0
    for key, set in pairs(sets) do
        Lines.sets[key] = set
        count = count + 1
    end
    return count
end

T5.sets = sets
T5.mergeLines()
T5.patchPools()

return T5
