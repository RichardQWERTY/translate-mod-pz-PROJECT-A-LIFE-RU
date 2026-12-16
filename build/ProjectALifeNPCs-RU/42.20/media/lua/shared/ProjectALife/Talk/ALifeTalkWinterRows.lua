ProjectALife = ProjectALife or {}
require "ProjectALife/Talk/ALifeTalkIntents"
require "ProjectALife/World/ALifeSeasons"

local Intents = ProjectALife.TalkIntents

local Winter = {
    defs = {},
    metrics = { rows = 0 },
}
ProjectALife.TalkWinterRows = Winter

function Winter.build()
    local seasons = ProjectALife.Seasons
    local w = seasons.weather()
    return { season = seasons.current(), sky = seasons.skyOf(w), air = w ~= nil and w.air or 15,
        ground = w ~= nil and w.ground or 0, snowing = w ~= nil and w.snowing == true }
end

function Winter.snapshot()
    local lab = ProjectALife.Experiments
    if lab == nil or type(lab.enabled) ~= "function" or lab.enabled("audfix_a17_winter") ~= true
            or type(getTimestampMs) ~= "function" then
        return Winter.build()
    end
    local stamp = getTimestampMs()
    local held = Winter.held
    if held ~= nil and stamp >= (Winter.heldAtMs or 0) and stamp - Winter.heldAtMs < 1000 then return held end
    held = Winter.build()
    Winter.held, Winter.heldAtMs = held, stamp
    return held
end

function Winter.chilly(now)
    return now.air < 10 or now.sky == "snow" or now.sky == "cold" or now.season == "winter"
end

Winter.rules = {
    ASK_COLD_FEEL = function(now) return now.air < 13 or now.sky == "snow" or now.sky == "rain" or now.sky == "storm" end,
    ASK_GOT_COLD = function(now) return now.air < 16 end,
    ASK_STAY_WARM = function(now) return now.air < 9 or now.sky == "snow" end,
    ASK_REMEDY = function(now) return now.air < 14 end,
    ASK_WINTER = function(now) return now.season ~= "summer" or now.sky == "cold" end,
    ASK_WEATHER = function() return true end,
    ASK_SEASON = function() return true end,
    ASK_SNOW = function(now) return now.snowing or now.ground > 0.2 end,
    ASK_HEAT = function(now) return now.sky == "hot" or now.air >= 28 end,
    ASK_WARM_PLACE = function(now) return now.air < 8 or now.sky == "snow" end,
    ASK_HARVEST = function(now) return now.season ~= "winter" end,
}

function Winter.add(row)
    local rule = Winter.rules[row.id]
    row.show = function() return rule == nil or rule(Winter.snapshot()) == true end
    Winter.defs[#Winter.defs + 1] = row
    if Intents.addChoice(row) then Winter.metrics.rows = Winter.metrics.rows + 1 end
end

Winter.add({ id = "ASK_COLD_FEEL", text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_84a3e0ff489a78") or getText("IGUI_ALifeRU_84a3e0ff489a78")), words = "are you cold", topic = "Personal",
    variants = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b6969166ad1215") or getText("IGUI_ALifeRU_b6969166ad1215")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_064987e6f3361d") or getText("IGUI_ALifeRU_064987e6f3361d")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_efd1a6a1e92d61") or getText("IGUI_ALifeRU_efd1a6a1e92d61")) } })
Winter.add({ id = "ASK_GOT_COLD", text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c0ab951e5c4046") or getText("IGUI_ALifeRU_c0ab951e5c4046")), words = "do you have a cold", topic = "Personal",
    variants = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_3ec8e4f1b09056") or getText("IGUI_ALifeRU_3ec8e4f1b09056")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_811969de99c5d1") or getText("IGUI_ALifeRU_811969de99c5d1")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_8fdb3a578405a2") or getText("IGUI_ALifeRU_8fdb3a578405a2")) } })
Winter.add({ id = "ASK_STAY_WARM", text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4829c2ee7652d5") or getText("IGUI_ALifeRU_4829c2ee7652d5")), words = "how do you stay warm", topic = "Personal",
    variants = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_852f09b20c3daf") or getText("IGUI_ALifeRU_852f09b20c3daf")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_71f173c1fd985d") or getText("IGUI_ALifeRU_71f173c1fd985d")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_0c535941321d2b") or getText("IGUI_ALifeRU_0c535941321d2b")) } })
Winter.add({ id = "ASK_REMEDY", text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_de0755db10b9e8") or getText("IGUI_ALifeRU_de0755db10b9e8")), words = "something for a cough", topic = "Personal" })
Winter.add({ id = "ASK_WINTER", text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_72fbf70250bafa") or getText("IGUI_ALifeRU_72fbf70250bafa")), words = "what is winter like here", topic = "World",
    variants = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_51d8047f9d7884") or getText("IGUI_ALifeRU_51d8047f9d7884")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_7e04b55aec9093") or getText("IGUI_ALifeRU_7e04b55aec9093")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_25b63211806a5a") or getText("IGUI_ALifeRU_25b63211806a5a")) } })
Winter.add({ id = "ASK_WEATHER", text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c4c12c05e783ad") or getText("IGUI_ALifeRU_c4c12c05e783ad")), words = "how is the weather", topic = "World",
    variants = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_93bb33bdae39e5") or getText("IGUI_ALifeRU_93bb33bdae39e5")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_834dce99f900a2") or getText("IGUI_ALifeRU_834dce99f900a2")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_e1a94da3de13c2") or getText("IGUI_ALifeRU_e1a94da3de13c2")) } })
Winter.add({ id = "ASK_SEASON", text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_3fe6ea76027708") or getText("IGUI_ALifeRU_3fe6ea76027708")), words = "how do you like this season", topic = "World",
    variants = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a7c803e2244c06") or getText("IGUI_ALifeRU_a7c803e2244c06")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_0d6da79f17c6a1") or getText("IGUI_ALifeRU_0d6da79f17c6a1")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_59c561c73f3219") or getText("IGUI_ALifeRU_59c561c73f3219")) } })
Winter.add({ id = "ASK_SNOW", text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b76db1f8b9f56b") or getText("IGUI_ALifeRU_b76db1f8b9f56b")), words = "have you seen snow like this", topic = "World" })
Winter.add({ id = "ASK_HEAT", text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b92af8b7c0be93") or getText("IGUI_ALifeRU_b92af8b7c0be93")), words = "is it hot enough", topic = "World" })
Winter.add({ id = "ASK_WARM_PLACE", text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_35cbf68210ffce") or getText("IGUI_ALifeRU_35cbf68210ffce")), words = "where can i get warm", topic = "World",
    variants = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_404a0925ca8242") or getText("IGUI_ALifeRU_404a0925ca8242")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_be7bc1a25d4a4b") or getText("IGUI_ALifeRU_be7bc1a25d4a4b")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_dfad0af988215e") or getText("IGUI_ALifeRU_dfad0af988215e")) } })
Winter.add({ id = "ASK_HARVEST", text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_107050496f5a32") or getText("IGUI_ALifeRU_107050496f5a32")), words = "is anyone growing food", topic = "World" })

return Winter
