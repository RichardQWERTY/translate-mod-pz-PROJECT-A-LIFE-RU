require "ProjectALife/Talk/ALifeTalk3"
require "ProjectALife/Talk/ALifeFactionTalk"
require "ProjectALife/Talk/ALifeFactionTalkLines"

ProjectALife = ProjectALife or {}

local T3 = ProjectALife.Talk3
local Lines = ProjectALife.FactionTalkLines

local A = { metrics = { reacted = 0, ordered = 0, skipped = 0, replaced = 0 } }
ProjectALife.Talk4Ask = A

A.numbers = {
    chance = 40,
    orderChance = 35,
    delayBaseMs = 1700,
    delayPerChar = 22,
    delayMaxMs = 4200,
    replaceMax = 1,
}

A.askOrder = { "hurt", "kills", "meds", "water", "gun", "melee", "night", "indoors", "trusted", "wary" }
A.orderOrder = { "hurt", "gun", "melee", "kills", "meds", "night", "trusted", "wary" }

A.orderEvents = { ORD_HANDS_UP_OK = true, ORD_DROP_OK = true, ORD_LEAVE_OK = true, ORD_FOLLOW_OK = true, ORD_ROB_OK = true, ORD_REFUSE_SOFT = true }

A.askExtra = { HOW_ARE_YOU = true }

A.sets = {
    ["T4_ASK.hurt"] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_184b0f6a74abf9") or getText("IGUI_ALifeRU_184b0f6a74abf9")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_54da07c0a74d23") or getText("IGUI_ALifeRU_54da07c0a74d23")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b6b9cd0c4df613") or getText("IGUI_ALifeRU_b6b9cd0c4df613")) },
        rescue = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_3d2369393885bc") or getText("IGUI_ALifeRU_3d2369393885bc")) },
        law = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_fd66e99ca1b9f1") or getText("IGUI_ALifeRU_fd66e99ca1b9f1")) },
        mil = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_195c49e62a73ec") or getText("IGUI_ALifeRU_195c49e62a73ec")) },
        out = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f0c2f5f70aac1c") or getText("IGUI_ALifeRU_f0c2f5f70aac1c")) },
        raid = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_e2f174b125bf37") or getText("IGUI_ALifeRU_e2f174b125bf37")) },
    },
    ["T4_ASK.kills"] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_1849d687e1ccb3") or getText("IGUI_ALifeRU_1849d687e1ccb3")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_3e2f72d48a9729") or getText("IGUI_ALifeRU_3e2f72d48a9729")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b0bf47fcb6e313") or getText("IGUI_ALifeRU_b0bf47fcb6e313")) },
        law = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c947928fbc5b1e") or getText("IGUI_ALifeRU_c947928fbc5b1e")) },
        mil = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_d98c32ccd6d20c") or getText("IGUI_ALifeRU_d98c32ccd6d20c")) },
        out = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_7a224bb55b5f2c") or getText("IGUI_ALifeRU_7a224bb55b5f2c")) },
        raid = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_2718bfe8be2876") or getText("IGUI_ALifeRU_2718bfe8be2876")) },
    },
    ["T4_ASK.meds"] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f328fcc58ec628") or getText("IGUI_ALifeRU_f328fcc58ec628")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_742d5e0e233b3d") or getText("IGUI_ALifeRU_742d5e0e233b3d")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b7c6cc553ae169") or getText("IGUI_ALifeRU_b7c6cc553ae169")) },
        rescue = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_0ac0a59c835eb2") or getText("IGUI_ALifeRU_0ac0a59c835eb2")) },
        law = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4a2095dc56d541") or getText("IGUI_ALifeRU_4a2095dc56d541")) },
        mil = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_0c1c417b893cfc") or getText("IGUI_ALifeRU_0c1c417b893cfc")) },
        out = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_e48c76032fdbe7") or getText("IGUI_ALifeRU_e48c76032fdbe7")) },
        raid = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ee03f120dff580") or getText("IGUI_ALifeRU_ee03f120dff580")) },
    },
    ["T4_ASK.water"] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_07d3396fdb95e5") or getText("IGUI_ALifeRU_07d3396fdb95e5")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_9a80c4d558f6c6") or getText("IGUI_ALifeRU_9a80c4d558f6c6")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c93f17d5561105") or getText("IGUI_ALifeRU_c93f17d5561105")) },
        law = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_db1bbd2e4d001b") or getText("IGUI_ALifeRU_db1bbd2e4d001b")) },
        mil = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_30f18c2bdb4854") or getText("IGUI_ALifeRU_30f18c2bdb4854")) },
        out = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b95807ae328680") or getText("IGUI_ALifeRU_b95807ae328680")) },
        raid = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_05a5f52436e571") or getText("IGUI_ALifeRU_05a5f52436e571")) },
    },
    ["T4_ASK.gun"] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_6dbdfaafde630b") or getText("IGUI_ALifeRU_6dbdfaafde630b")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f09ee01bf5a4a8") or getText("IGUI_ALifeRU_f09ee01bf5a4a8")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_049b2cb3acf359") or getText("IGUI_ALifeRU_049b2cb3acf359")) },
        law = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_e345a5d45a338c") or getText("IGUI_ALifeRU_e345a5d45a338c")) },
        mil = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c98b41b5edda02") or getText("IGUI_ALifeRU_c98b41b5edda02")) },
        out = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_36333ab5fe0314") or getText("IGUI_ALifeRU_36333ab5fe0314")) },
        raid = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_40e9b7e90a9db0") or getText("IGUI_ALifeRU_40e9b7e90a9db0")) },
    },
    ["T4_ASK.melee"] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_2f096362445093") or getText("IGUI_ALifeRU_2f096362445093")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_3221857a121256") or getText("IGUI_ALifeRU_3221857a121256")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_6e09459fd3dd3d") or getText("IGUI_ALifeRU_6e09459fd3dd3d")) },
        law = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_94b3ff9c9708be") or getText("IGUI_ALifeRU_94b3ff9c9708be")) },
        mil = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_707de25285acaf") or getText("IGUI_ALifeRU_707de25285acaf")) },
        out = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_50c54eae1783da") or getText("IGUI_ALifeRU_50c54eae1783da")) },
        raid = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a43b93b0a1eba8") or getText("IGUI_ALifeRU_a43b93b0a1eba8")) },
    },
    ["T4_ASK.night"] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_cd82683e4c122b") or getText("IGUI_ALifeRU_cd82683e4c122b")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a1e832b7735742") or getText("IGUI_ALifeRU_a1e832b7735742")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_df2d08a5bbd21d") or getText("IGUI_ALifeRU_df2d08a5bbd21d")) },
        law = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_48739b420469fc") or getText("IGUI_ALifeRU_48739b420469fc")) },
        mil = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_0646065ab864e6") or getText("IGUI_ALifeRU_0646065ab864e6")) },
        out = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_175a5264141daf") or getText("IGUI_ALifeRU_175a5264141daf")) },
        raid = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_0125a7bf0aa57c") or getText("IGUI_ALifeRU_0125a7bf0aa57c")) },
    },
    ["T4_ASK.indoors"] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_bc93194a9f9e64") or getText("IGUI_ALifeRU_bc93194a9f9e64")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_90ed1c20b47145") or getText("IGUI_ALifeRU_90ed1c20b47145")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_d5c5e7e2da4eb3") or getText("IGUI_ALifeRU_d5c5e7e2da4eb3")) },
        law = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_0902bd611660b8") or getText("IGUI_ALifeRU_0902bd611660b8")) },
        mil = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_8ebf9796c48e16") or getText("IGUI_ALifeRU_8ebf9796c48e16")) },
        out = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_921d928bbf2602") or getText("IGUI_ALifeRU_921d928bbf2602")) },
        raid = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_aa3143bb4dadd0") or getText("IGUI_ALifeRU_aa3143bb4dadd0")) },
    },
    ["T4_ASK.trusted"] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_cf2a723d24cd45") or getText("IGUI_ALifeRU_cf2a723d24cd45")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_faca3ebf2806d1") or getText("IGUI_ALifeRU_faca3ebf2806d1")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_71e9d981bd7bcb") or getText("IGUI_ALifeRU_71e9d981bd7bcb")) },
        law = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_8295655253c1ca") or getText("IGUI_ALifeRU_8295655253c1ca")) },
        mil = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_3e18a6ef376015") or getText("IGUI_ALifeRU_3e18a6ef376015")) },
        out = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ce0487e056b856") or getText("IGUI_ALifeRU_ce0487e056b856")) },
        raid = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_af6a2af92a667a") or getText("IGUI_ALifeRU_af6a2af92a667a")) },
    },
    ["T4_ASK.wary"] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f0f73b86b30e2c") or getText("IGUI_ALifeRU_f0f73b86b30e2c")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_78383c511d97a4") or getText("IGUI_ALifeRU_78383c511d97a4")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_687adff71f5580") or getText("IGUI_ALifeRU_687adff71f5580")) },
        law = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_590386165413d5") or getText("IGUI_ALifeRU_590386165413d5")) },
        mil = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_cffb6526e5a888") or getText("IGUI_ALifeRU_cffb6526e5a888")) },
        out = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_3d04917bd4403e") or getText("IGUI_ALifeRU_3d04917bd4403e")) },
        raid = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_80025fcfc4dd91") or getText("IGUI_ALifeRU_80025fcfc4dd91")) },
    },
    ["T4_ORD.hurt"] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_9ff64a3c720ec1") or getText("IGUI_ALifeRU_9ff64a3c720ec1")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_2ca3f70ec56708") or getText("IGUI_ALifeRU_2ca3f70ec56708")) },
        law = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_0c1a7c3fc0f864") or getText("IGUI_ALifeRU_0c1a7c3fc0f864")) },
        mil = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ca548ebb75177a") or getText("IGUI_ALifeRU_ca548ebb75177a")) },
        out = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_23596a4bc18406") or getText("IGUI_ALifeRU_23596a4bc18406")) },
        raid = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_72190be0e30fb8") or getText("IGUI_ALifeRU_72190be0e30fb8")) },
    },
    ["T4_ORD.gun"] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_5d664c505b4767") or getText("IGUI_ALifeRU_5d664c505b4767")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_04a0c5c0ca44b4") or getText("IGUI_ALifeRU_04a0c5c0ca44b4")) },
        law = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c2c7f2bbfe365c") or getText("IGUI_ALifeRU_c2c7f2bbfe365c")) },
        mil = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_1c794cd6e92d99") or getText("IGUI_ALifeRU_1c794cd6e92d99")) },
        out = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_39b1c584fcee20") or getText("IGUI_ALifeRU_39b1c584fcee20")) },
        raid = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_6e43ef83e39729") or getText("IGUI_ALifeRU_6e43ef83e39729")) },
    },
    ["T4_ORD.melee"] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_5bc905ed0decd6") or getText("IGUI_ALifeRU_5bc905ed0decd6")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a3e733ae6ae91d") or getText("IGUI_ALifeRU_a3e733ae6ae91d")) },
        law = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_6aa781199bdefb") or getText("IGUI_ALifeRU_6aa781199bdefb")) },
        mil = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_3ed05af413fed1") or getText("IGUI_ALifeRU_3ed05af413fed1")) },
        out = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_8c1c7aeaeaa144") or getText("IGUI_ALifeRU_8c1c7aeaeaa144")) },
        raid = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_09dfaac40e99fc") or getText("IGUI_ALifeRU_09dfaac40e99fc")) },
    },
    ["T4_ORD.kills"] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_44bc698a74c5a8") or getText("IGUI_ALifeRU_44bc698a74c5a8")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b2bc2b2db1cadc") or getText("IGUI_ALifeRU_b2bc2b2db1cadc")) },
        law = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_46b73ab88d392d") or getText("IGUI_ALifeRU_46b73ab88d392d")) },
        mil = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4552225abc16a6") or getText("IGUI_ALifeRU_4552225abc16a6")) },
        out = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ccda43918ac943") or getText("IGUI_ALifeRU_ccda43918ac943")) },
        raid = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b986b4298bf200") or getText("IGUI_ALifeRU_b986b4298bf200")) },
    },
    ["T4_ORD.meds"] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a3869e6c72d733") or getText("IGUI_ALifeRU_a3869e6c72d733")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b1d5cc861c807a") or getText("IGUI_ALifeRU_b1d5cc861c807a")) },
        law = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4c598849e2b105") or getText("IGUI_ALifeRU_4c598849e2b105")) },
        mil = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f18e5d131576ba") or getText("IGUI_ALifeRU_f18e5d131576ba")) },
        out = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_9ed7a7f16cd200") or getText("IGUI_ALifeRU_9ed7a7f16cd200")) },
        raid = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_86057d58d47962") or getText("IGUI_ALifeRU_86057d58d47962")) },
    },
    ["T4_ORD.night"] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_1322aa731b4e95") or getText("IGUI_ALifeRU_1322aa731b4e95")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_cbb2261170ccbc") or getText("IGUI_ALifeRU_cbb2261170ccbc")) },
        law = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b2f8eb8fa800a5") or getText("IGUI_ALifeRU_b2f8eb8fa800a5")) },
        mil = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_84ddc8cc3fb817") or getText("IGUI_ALifeRU_84ddc8cc3fb817")) },
        out = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_3751c8476f1aa3") or getText("IGUI_ALifeRU_3751c8476f1aa3")) },
        raid = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_2477c452c9c879") or getText("IGUI_ALifeRU_2477c452c9c879")) },
    },
    ["T4_ORD.trusted"] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a19f381cd96e70") or getText("IGUI_ALifeRU_a19f381cd96e70")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f006f9bb045eba") or getText("IGUI_ALifeRU_f006f9bb045eba")) },
        law = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f211c68aa90e9a") or getText("IGUI_ALifeRU_f211c68aa90e9a")) },
        mil = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_697dab06fd7fc0") or getText("IGUI_ALifeRU_697dab06fd7fc0")) },
        out = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f94467521480b2") or getText("IGUI_ALifeRU_f94467521480b2")) },
        raid = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ed75761a33e8c8") or getText("IGUI_ALifeRU_ed75761a33e8c8")) },
    },
    ["T4_ORD.wary"] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_68a1c5dac41be8") or getText("IGUI_ALifeRU_68a1c5dac41be8")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_969fe0181e0425") or getText("IGUI_ALifeRU_969fe0181e0425")) },
        law = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_16deea3f68be59") or getText("IGUI_ALifeRU_16deea3f68be59")) },
        mil = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_9587b8cd030ab5") or getText("IGUI_ALifeRU_9587b8cd030ab5")) },
        out = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ae1907f63e9d90") or getText("IGUI_ALifeRU_ae1907f63e9d90")) },
        raid = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_9cf67e16dd0edd") or getText("IGUI_ALifeRU_9cf67e16dd0edd")) },
    },
}

function A.on(name)
    return T3.on(name)
end

function A.keyFor(kind, fact)
    return (kind == "ord" and "T4_ORD." or "T4_ASK.") .. tostring(fact)
end

function A.isAsk(intent)
    if type(intent) ~= "string" then return false end
    return string.sub(intent, 1, 4) == "ASK_" or A.askExtra[intent] == true
end

function A.pick(order, facts, used)
    if type(facts) ~= "table" then return nil end
    used = used or {}
    for _, id in ipairs(order) do
        if facts[id] == true and used[id] ~= true then return id end
    end
    return nil
end

function A.delayFor(text)
    local n = A.numbers
    local ms = n.delayBaseMs + #tostring(text or "") * n.delayPerChar
    if ms > n.delayMaxMs then ms = n.delayMaxMs end
    return ms
end

function A.merge()
    for key, set in pairs(A.sets) do Lines.sets[key] = set end
end

A.merge()

return A
