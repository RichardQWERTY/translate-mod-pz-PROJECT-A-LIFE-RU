require "ProjectALife/Core/ALifeExperiments"
require "ProjectALife/Talk/ALifeTalkIntents"
require "ProjectALife/Talk/ALifeFactionTalkData"
require "ProjectALife/Talk/ALifeFactionTalk"
require "ProjectALife/Talk/ALifeFactionTalkLines"

ProjectALife = ProjectALife or {}

local TG = { metrics = { rows = 0, lines = 0 } }
ProjectALife.TalkGeneral = TG

TG.row = "dialogue4_general"
TG.topic = "World"

TG.ids = { "GQ_STORY", "ASK_HOME", "ASK_NEWS", "ASK_LOOT_SPOT", "GQ_GROUPS", "GQ_HOWLONG", "GQ_RUMOUR" }
TG.set = {}
for _, id in ipairs(TG.ids) do TG.set[id] = true end

TG.rows = {
    { id = "GQ_STORY", text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_844fc04025d169") or getText("IGUI_ALifeRU_844fc04025d169")), words = "what is your story",
        variants = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f4065a6abcef16") or getText("IGUI_ALifeRU_f4065a6abcef16")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c6c41a2f3858c1") or getText("IGUI_ALifeRU_c6c41a2f3858c1")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_9336b9e24de2d3") or getText("IGUI_ALifeRU_9336b9e24de2d3")) } },
    { id = "GQ_GROUPS", text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b09997c63c5eb5") or getText("IGUI_ALifeRU_b09997c63c5eb5")), words = "who should i avoid",
        variants = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_9c6bfba4ff8d81") or getText("IGUI_ALifeRU_9c6bfba4ff8d81")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4894df56981494") or getText("IGUI_ALifeRU_4894df56981494")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_d1f7972315c1a8") or getText("IGUI_ALifeRU_d1f7972315c1a8")) } },
    { id = "GQ_HOWLONG", text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4538e044c3d6ea") or getText("IGUI_ALifeRU_4538e044c3d6ea")), words = "how long have you been out here",
        variants = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_367867f030cb9e") or getText("IGUI_ALifeRU_367867f030cb9e")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_5ab347eb30f5cb") or getText("IGUI_ALifeRU_5ab347eb30f5cb")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_cc6a1a97a35a62") or getText("IGUI_ALifeRU_cc6a1a97a35a62")) } },
    { id = "GQ_RUMOUR", text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_dbf919ca90a94a") or getText("IGUI_ALifeRU_dbf919ca90a94a")), words = "heard any rumours",
        variants = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_82cf46641a6828") or getText("IGUI_ALifeRU_82cf46641a6828")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_25fd85d2cd1ae3") or getText("IGUI_ALifeRU_25fd85d2cd1ae3")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_47fdee89e1be14") or getText("IGUI_ALifeRU_47fdee89e1be14")) } },
}

TG.impacts = {
    GQ_STORY = { impact = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4d927acf3f19dc") or getText("IGUI_ALifeRU_4d927acf3f19dc")), risk = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_8bb9ca7be24686") or getText("IGUI_ALifeRU_8bb9ca7be24686")) },
    GQ_GROUPS = { impact = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_cec9a851a01a31") or getText("IGUI_ALifeRU_cec9a851a01a31")), risk = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ed818b874f4ec9") or getText("IGUI_ALifeRU_ed818b874f4ec9")) },
    GQ_HOWLONG = { impact = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_9e9f7b607447c9") or getText("IGUI_ALifeRU_9e9f7b607447c9")) },
    GQ_RUMOUR = { impact = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_17100000451c13") or getText("IGUI_ALifeRU_17100000451c13")), risk = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_396f410843127a") or getText("IGUI_ALifeRU_396f410843127a")) },
    ASK_NEWS = { impact = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f7bd3d4e184266") or getText("IGUI_ALifeRU_f7bd3d4e184266")) },
    ASK_LOOT_SPOT = { impact = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_82bbbb5ec50638") or getText("IGUI_ALifeRU_82bbbb5ec50638")), risk = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_e7977224972a91") or getText("IGUI_ALifeRU_e7977224972a91")) },
}

function TG.on()
    local experiments = ProjectALife.Experiments
    return experiments ~= nil and type(experiments.enabled) == "function" and experiments.enabled(TG.row) == true
end

function TG.visitor(record)
    local memory = type(record) == "table" and record.memory or nil
    if type(memory) ~= "table" then return false end
    return type(memory.person) == "table" or type(memory.guest) == "table" or type(memory.visit) == "table"
end

function TG.willing(view)
    if not TG.on() or type(view) ~= "table" then return false end
    if view.surrendered == true or view.stance == "hostile" then return false end
    if TG.visitor(view.record) then return false end
    return true
end

function TG.show(view)
    return TG.willing(view)
end

function TG.register()
    local Intents = ProjectALife.TalkIntents
    local Data = ProjectALife.FactionTalkData
    for _, row in ipairs(TG.rows) do
        local added = Intents.addChoice({ id = row.id, text = row.text, words = row.words, topic = TG.topic, variants = row.variants,
            show = TG.show, general = true })
        if added then TG.metrics.rows = TG.metrics.rows + 1 end
    end
    if type(Data.impacts) == "table" then
        for id, meta in pairs(TG.impacts) do Data.impacts[id] = meta end
    end
end

local sets = {
    ["GQ_STORY.full"] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_94f7f7df75f502") or getText("IGUI_ALifeRU_94f7f7df75f502")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4eea19670eae68") or getText("IGUI_ALifeRU_4eea19670eae68")),
            (getTextOrNull and getTextOrNull("IGUI_ALifeRU_0761dfe4fd9481") or getText("IGUI_ALifeRU_0761dfe4fd9481")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_46c9bc11e1b7ab") or getText("IGUI_ALifeRU_46c9bc11e1b7ab")) },
        civ = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_5dc2e2d4a14c47") or getText("IGUI_ALifeRU_5dc2e2d4a14c47")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_97af784935b055") or getText("IGUI_ALifeRU_97af784935b055")) },
        work = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_672471bce5eec0") or getText("IGUI_ALifeRU_672471bce5eec0")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_28abd889dd98e8") or getText("IGUI_ALifeRU_28abd889dd98e8")) },
        rescue = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_8880e32d4f8274") or getText("IGUI_ALifeRU_8880e32d4f8274")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_0731dfbb6f2784") or getText("IGUI_ALifeRU_0731dfbb6f2784")) },
        law = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_0967473f7629b4") or getText("IGUI_ALifeRU_0967473f7629b4")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_268b95032c874d") or getText("IGUI_ALifeRU_268b95032c874d")) },
        mil = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_27fbd480f2ce00") or getText("IGUI_ALifeRU_27fbd480f2ce00")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b97b7f2e93fc4c") or getText("IGUI_ALifeRU_b97b7f2e93fc4c")) },
        out = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_eea0a1b97f1c25") or getText("IGUI_ALifeRU_eea0a1b97f1c25")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_016c927ab22d60") or getText("IGUI_ALifeRU_016c927ab22d60")) },
        raid = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_e6580e28a53010") or getText("IGUI_ALifeRU_e6580e28a53010")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_103ca30879c501") or getText("IGUI_ALifeRU_103ca30879c501")) },
    },
    ["GQ_STORY.name"] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_09919553c874bb") or getText("IGUI_ALifeRU_09919553c874bb")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b463872a02e6a6") or getText("IGUI_ALifeRU_b463872a02e6a6")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b06196d60e67b8") or getText("IGUI_ALifeRU_b06196d60e67b8")) },
        civ = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_2232b8ba22e176") or getText("IGUI_ALifeRU_2232b8ba22e176")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_eb841810832158") or getText("IGUI_ALifeRU_eb841810832158")) },
        rescue = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ac14a1cffb6e2c") or getText("IGUI_ALifeRU_ac14a1cffb6e2c")) },
        law = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_00ded075cb5b87") or getText("IGUI_ALifeRU_00ded075cb5b87")) },
        mil = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_9d57ee162de62e") or getText("IGUI_ALifeRU_9d57ee162de62e")) },
        raid = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_2d330c3f5bba4a") or getText("IGUI_ALifeRU_2d330c3f5bba4a")) },
    },
    ["GQ_STORY.vague"] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_90be841d53c945") or getText("IGUI_ALifeRU_90be841d53c945")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ee26cf01233012") or getText("IGUI_ALifeRU_ee26cf01233012")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_8091ffcc2b9bce") or getText("IGUI_ALifeRU_8091ffcc2b9bce")),
            (getTextOrNull and getTextOrNull("IGUI_ALifeRU_1aa1ca4b32be25") or getText("IGUI_ALifeRU_1aa1ca4b32be25")) },
        law = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_78d329ac000977") or getText("IGUI_ALifeRU_78d329ac000977")) },
        mil = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_d6382312416142") or getText("IGUI_ALifeRU_d6382312416142")) },
        out = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a9e6c7bea12266") or getText("IGUI_ALifeRU_a9e6c7bea12266")) },
        raid = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c9eb2d3062186a") or getText("IGUI_ALifeRU_c9eb2d3062186a")) },
    },
    ["GQ_STORY.refuse"] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_56504839a25b7b") or getText("IGUI_ALifeRU_56504839a25b7b")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_cd20a4abae3fb7") or getText("IGUI_ALifeRU_cd20a4abae3fb7")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_dc53917c5d0af9") or getText("IGUI_ALifeRU_dc53917c5d0af9")) },
        raid = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ea18fac5b46794") or getText("IGUI_ALifeRU_ea18fac5b46794")) },
    },
    [(getTextOrNull and getTextOrNull("IGUI_ALifeRU_aa8e3daed6b286") or getText("IGUI_ALifeRU_aa8e3daed6b286"))] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_547cd396a4859f") or getText("IGUI_ALifeRU_547cd396a4859f")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_5b3158f618caa1") or getText("IGUI_ALifeRU_5b3158f618caa1")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_66ea5ea45ea5d3") or getText("IGUI_ALifeRU_66ea5ea45ea5d3")) },
        civ = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_e7606ee4ef0f4a") or getText("IGUI_ALifeRU_e7606ee4ef0f4a")) },
        work = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_33794efff1c93e") or getText("IGUI_ALifeRU_33794efff1c93e")) },
        rescue = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_550570d7293a83") or getText("IGUI_ALifeRU_550570d7293a83")) },
        law = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_d99044af9f076c") or getText("IGUI_ALifeRU_d99044af9f076c")) },
        mil = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_90edbba47f6200") or getText("IGUI_ALifeRU_90edbba47f6200")) },
        out = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f3366414a1adb7") or getText("IGUI_ALifeRU_f3366414a1adb7")) },
        raid = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_1caae5a44f26a9") or getText("IGUI_ALifeRU_1caae5a44f26a9")) },
    },
    [(getTextOrNull and getTextOrNull("IGUI_ALifeRU_98a6675f579772") or getText("IGUI_ALifeRU_98a6675f579772"))] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_9f8d81cac3c850") or getText("IGUI_ALifeRU_9f8d81cac3c850")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f8d3b7f35c7b96") or getText("IGUI_ALifeRU_f8d3b7f35c7b96")) },
    },
    [(getTextOrNull and getTextOrNull("IGUI_ALifeRU_5418fd9ed55a18") or getText("IGUI_ALifeRU_5418fd9ed55a18"))] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a57967664cc951") or getText("IGUI_ALifeRU_a57967664cc951")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_18d4c9c172c911") or getText("IGUI_ALifeRU_18d4c9c172c911")) },
    },
    [(getTextOrNull and getTextOrNull("IGUI_ALifeRU_0eeda7a3a88cda") or getText("IGUI_ALifeRU_0eeda7a3a88cda"))] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_27efecb3dc5ffe") or getText("IGUI_ALifeRU_27efecb3dc5ffe")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_6349df5eace341") or getText("IGUI_ALifeRU_6349df5eace341")),
            (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a874750fbafa68") or getText("IGUI_ALifeRU_a874750fbafa68")) },
        law = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_cd96af17dee556") or getText("IGUI_ALifeRU_cd96af17dee556")) },
        mil = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f81d903a4f7f69") or getText("IGUI_ALifeRU_f81d903a4f7f69")) },
        out = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_3aab8c32515583") or getText("IGUI_ALifeRU_3aab8c32515583")) },
    },
    [(getTextOrNull and getTextOrNull("IGUI_ALifeRU_ea6ad04304ed9c") or getText("IGUI_ALifeRU_ea6ad04304ed9c"))] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_e385df838612e6") or getText("IGUI_ALifeRU_e385df838612e6")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_5db8473ee79172") or getText("IGUI_ALifeRU_5db8473ee79172")),
            (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c05ff565c0d954") or getText("IGUI_ALifeRU_c05ff565c0d954")) },
        mil = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c660173c8aa189") or getText("IGUI_ALifeRU_c660173c8aa189")) },
        raid = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_823a167a2877a3") or getText("IGUI_ALifeRU_823a167a2877a3")) },
    },
    ["GQ_GROUPS.good"] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_7daf6993e95c13") or getText("IGUI_ALifeRU_7daf6993e95c13")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_d3f6add7114fc1") or getText("IGUI_ALifeRU_d3f6add7114fc1")),
            (getTextOrNull and getTextOrNull("IGUI_ALifeRU_792461ed11307c") or getText("IGUI_ALifeRU_792461ed11307c")) },
        law = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_93eb591f6b236f") or getText("IGUI_ALifeRU_93eb591f6b236f")) },
    },
    ["GQ_GROUPS.vague"] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f46840eda35f8d") or getText("IGUI_ALifeRU_f46840eda35f8d")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_07b6d28717b953") or getText("IGUI_ALifeRU_07b6d28717b953")),
            (getTextOrNull and getTextOrNull("IGUI_ALifeRU_41ed815be858e0") or getText("IGUI_ALifeRU_41ed815be858e0")) },
        mil = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_2bfcabe6d6e6c9") or getText("IGUI_ALifeRU_2bfcabe6d6e6c9")) },
    },
    ["GQ_GROUPS.vaguegood"] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_473c49289da185") or getText("IGUI_ALifeRU_473c49289da185")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ade180b1059e80") or getText("IGUI_ALifeRU_ade180b1059e80")) },
    },
    ["GQ_GROUPS.none"] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_dfa0e040c5e492") or getText("IGUI_ALifeRU_dfa0e040c5e492")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a4836cff27a618") or getText("IGUI_ALifeRU_a4836cff27a618")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b425778f974738") or getText("IGUI_ALifeRU_b425778f974738")) },
    },
    ["GQ_GROUPS.lie"] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_0127a7500395ef") or getText("IGUI_ALifeRU_0127a7500395ef")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b8f6e7f9bab904") or getText("IGUI_ALifeRU_b8f6e7f9bab904")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c5282c6f373443") or getText("IGUI_ALifeRU_c5282c6f373443")) },
    },
    ["GQ_GROUPS.refuse"] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_da35dbf7783911") or getText("IGUI_ALifeRU_da35dbf7783911")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c9bea4d10e2c50") or getText("IGUI_ALifeRU_c9bea4d10e2c50")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_8c851be6143891") or getText("IGUI_ALifeRU_8c851be6143891")) },
        law = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_030c9b642791db") or getText("IGUI_ALifeRU_030c9b642791db")) },
        mil = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a5075bf23e3744") or getText("IGUI_ALifeRU_a5075bf23e3744")) },
    },
    ["GQ_GROUPS.contact"] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_6f36a3b6ec8ec7") or getText("IGUI_ALifeRU_6f36a3b6ec8ec7")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_5f9ebb5a7893b2") or getText("IGUI_ALifeRU_5f9ebb5a7893b2")) },
    },
    ["GQ_RUMOUR.tell"] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_606c85b8df28e3") or getText("IGUI_ALifeRU_606c85b8df28e3")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_7a1ba309f00baa") or getText("IGUI_ALifeRU_7a1ba309f00baa")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_90b5b90a516716") or getText("IGUI_ALifeRU_90b5b90a516716")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_e521a4a9a62874") or getText("IGUI_ALifeRU_e521a4a9a62874")) },
        civ = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_3711c713a85d2f") or getText("IGUI_ALifeRU_3711c713a85d2f")) },
        law = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_1ef5c4b83e2c6d") or getText("IGUI_ALifeRU_1ef5c4b83e2c6d")) },
        mil = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_e994050ef0c403") or getText("IGUI_ALifeRU_e994050ef0c403")) },
        out = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ff3f3d407b7f2c") or getText("IGUI_ALifeRU_ff3f3d407b7f2c")) },
        raid = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_bce85921ef972d") or getText("IGUI_ALifeRU_bce85921ef972d")) },
    },
    ["GQ_RUMOUR.contact"] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_51fd1d486352ef") or getText("IGUI_ALifeRU_51fd1d486352ef")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c72f4f10db3d2d") or getText("IGUI_ALifeRU_c72f4f10db3d2d")) },
    },
    ["GQ_RUMOUR.vague"] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_98ad6d381aadfa") or getText("IGUI_ALifeRU_98ad6d381aadfa")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f61e50c966785d") or getText("IGUI_ALifeRU_f61e50c966785d")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_8069e761bd2458") or getText("IGUI_ALifeRU_8069e761bd2458")) },
    },
    ["GQ_RUMOUR.none"] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f7f8243eb65d1a") or getText("IGUI_ALifeRU_f7f8243eb65d1a")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_75498faa70335c") or getText("IGUI_ALifeRU_75498faa70335c")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_d9909d55109603") or getText("IGUI_ALifeRU_d9909d55109603")) },
    },
    ["GQ_RUMOUR.lie"] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_6ad990a8a3f1db") or getText("IGUI_ALifeRU_6ad990a8a3f1db")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_fac614bdf4f7d5") or getText("IGUI_ALifeRU_fac614bdf4f7d5")) },
    },
    ["GQ_RUMOUR.refuse"] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4dd5e189d12163") or getText("IGUI_ALifeRU_4dd5e189d12163")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f441df9c0902d7") or getText("IGUI_ALifeRU_f441df9c0902d7")) },
    },
    ["GQ_NEWS.tell"] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_aef096d2383db8") or getText("IGUI_ALifeRU_aef096d2383db8")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_6f72382cb60c3d") or getText("IGUI_ALifeRU_6f72382cb60c3d")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_33646cb4d7f284") or getText("IGUI_ALifeRU_33646cb4d7f284")) },
        mil = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_55ab153c23d598") or getText("IGUI_ALifeRU_55ab153c23d598")) },
        raid = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_6b1b98e8f6c5e6") or getText("IGUI_ALifeRU_6b1b98e8f6c5e6")) },
    },
    ["GQ_NEWS.threat"] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_0871307d01c451") or getText("IGUI_ALifeRU_0871307d01c451")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a108630fb428eb") or getText("IGUI_ALifeRU_a108630fb428eb")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_de4da0d3d3fc58") or getText("IGUI_ALifeRU_de4da0d3d3fc58")) },
        mil = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_9e5198639b52ea") or getText("IGUI_ALifeRU_9e5198639b52ea")) },
    },
    ["GQ_LOOT.tell"] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_33a3148f143bfb") or getText("IGUI_ALifeRU_33a3148f143bfb")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_1a92dceda0db20") or getText("IGUI_ALifeRU_1a92dceda0db20")),
            (getTextOrNull and getTextOrNull("IGUI_ALifeRU_cca04039a6b018") or getText("IGUI_ALifeRU_cca04039a6b018")) },
        work = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_fe8b5aeab3e80c") or getText("IGUI_ALifeRU_fe8b5aeab3e80c")) },
    },
    ["GQ_LOOT.safe"] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_322c12c4f2c0fd") or getText("IGUI_ALifeRU_322c12c4f2c0fd")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_465a1f5100f79e") or getText("IGUI_ALifeRU_465a1f5100f79e")) },
    },
}

function TG.mergeLines()
    local Lines = ProjectALife.FactionTalkLines
    if Lines == nil or type(Lines.sets) ~= "table" then return 0 end
    local count = 0
    for key, set in pairs(sets) do
        Lines.sets[key] = set
        count = count + 1
    end
    TG.metrics.lines = count
    return count
end

TG.sets = sets
TG.register()
TG.mergeLines()

return TG
