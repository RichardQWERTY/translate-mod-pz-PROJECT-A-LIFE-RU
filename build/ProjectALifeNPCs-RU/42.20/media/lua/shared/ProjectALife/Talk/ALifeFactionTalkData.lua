ProjectALife = ProjectALife or {}

local Data = {}
ProjectALife.FactionTalkData = Data

Data.limits = { visible = 4, poolMax = 12, optionMax = 62, impactMax = 58, lineMax = 150, askedHours = 8, hintMax = 1 }

Data.tabs = { talk = "Personal", orders = "Orders" }

Data.groupOf = {
    civilian = "civ", family = "civ", worker = "work", rescue = "rescue", law = "law", swat = "law",
    military = "mil", elite = "mil", outlaw = "out", club = "out", crime = "out", raider = "raid", gang = "raid",
    prison = "raid",
}

Data.words = {
    { id = "medic", words = { "nurse", "doctor", "medic", "paramedic", "orderly", "carer", "pharmac", "surgeon", "emt", "veterinar" } },
    { id = "clergy", words = { "pastor", "deacon", "priest", "congregant", "chaplain" } },
    { id = "firefighter", words = { "firefighter", (getTextOrNull and getTextOrNull("IGUI_ALifeRU_436f1cb99ecd72") or getText("IGUI_ALifeRU_436f1cb99ecd72")), "fireman" } },
    { id = "mechanic", words = { "mechanic", "engineer", "equipment", "driver", "dispatcher", "welder", "lineman", "technician" } },
    { id = "builder", words = { "carpenter", "builder", "foreman", (getTextOrNull and getTextOrNull("IGUI_ALifeRU_940c5bb69acc38") or getText("IGUI_ALifeRU_940c5bb69acc38")), "deckhand", "skipper" } },
    { id = "farmer", words = { "grower", "farm", "picker", "trapper", "hunter", "stable", "orchard", "rancher", (getTextOrNull and getTextOrNull("IGUI_ALifeRU_45ccd90d58713c") or getText("IGUI_ALifeRU_45ccd90d58713c")), "angler" } },
}

Data.roleProfession = {
    rescue_medical = "medic", rescue_firefighter = "firefighter", rescue_clergy = "clergy",
    law_deputy = "police", law_sheriff = "police", law_officer = "police", law_sergeant = "police",
    law_trooper = "police", law_corrections = "police", swat_lead = "police", swat_operator = "police",
    soldier = "soldier", soldier_nco = "soldier", soldier_green = "soldier", elite_operator = "soldier",
    elite_delta = "soldier", militia = "soldier", mercenary = "soldier", deserter = "crook",
    outlaw = "crook", raider = "crook", raider_boss = "crook", gang_member = "crook", gang_boss = "crook",
    biker = "crook", biker_boss = "crook", crime_member = "crook", prisoner = "crook",
    worker = "laborer",
}

Data.groupFallback = { civ = "survivor", work = "laborer", rescue = "survivor", law = "police", mil = "soldier", out = "crook", raid = "crook" }

Data.canAsk = {
    civ = true, work = true, rescue = true, law = false, mil = false, out = false, raid = false,
}

Data.canAskPro = { medic = true, clergy = true, farmer = true, firefighter = true, builder = true, mechanic = true }

Data.headExtras = { "PRO_LAW", "PRO_MEDIC", "PRO_MILITARY", "PRO_TRADE", "THANKS", "SORRY", "FAREWELL", "ASK_OKAY", "OFFER_HELP", "ENCOURAGE" }
Data.headCap = 2

Data.pools = {
    medic = { "ASK_MEDS", "F2_MED_BLEED", "F2_MED_BITTEN", "F2_RAID_WARN", "ASK_NEWS", "ASK_DANGER", "HOW_ARE_YOU", "ASK_GROUP", "ASK_HOME", "ASK_ABOUT_ME", "ASK_FAMILY", "ASK_ADVICE" },
    police = { "F2_LAW_AREA", "F2_LAW_PAPERS", "ASK_ORDERS", "ASK_DANGER", "F2_TIP_DEN", "ASK_NEWS", "ASK_PASSAGE", "F2_RAID_WARN", "ASK_GROUP", "ASK_ABOUT_ME", "ASK_JOB_BEFORE", "ASK_RELATIONS" },
    soldier = { "F2_MIL_UNIT", "ASK_ORDERS", "F2_MIL_BRIEF", "ASK_MILITARY", "ASK_DANGER", "F2_TIP_DEN", "ASK_PASSAGE", "ASK_NEWS", "ASK_GROUP", "ASK_ABOUT_ME", "ASK_RELATIONS", "ASK_FORT_KNOX" },
    farmer = { "F2_FARM_CROP", "F2_FARM_SWAP", "ASK_FOOD", "ASK_WATER", "ASK_NEWS", "ASK_DANGER", "ASK_HOME", "ASK_FAMILY", "ASK_DESTINATION", "F2_RAID_WARN", "ASK_ABOUT_ME", "ASK_ADVICE" },
    mechanic = { "F2_MECH_CARS", "F2_MECH_TOOLS", "ASK_FOOD", "ASK_LOOT_SPOT", "ASK_NEWS", "ASK_DANGER", "ASK_JOB_BEFORE", "ASK_GROUP", "ASK_ADVICE", "F2_RAID_WARN", "ASK_ABOUT_ME", "ASK_HOME" },
    builder = { "F2_BUILD_WALLS", "ASK_WATER", "ASK_LOOT_SPOT", "ASK_ADVICE", "ASK_DANGER", "ASK_NEWS", "ASK_GROUP", "ASK_JOB_BEFORE", "F2_RAID_WARN", "ASK_HOME", "ASK_ABOUT_ME", "ASK_SHELTER" },
    firefighter = { "F2_FIRE_WRECKS", "ASK_SHELTER", "ASK_MEDS", "ASK_DANGER", "F2_TIP_DEN", "ASK_NEWS", "ASK_GROUP", "F2_RAID_WARN", "ASK_ADVICE", "ASK_ABOUT_ME", "ASK_HOME", "HOW_ARE_YOU" },
    clergy = { "F2_PRAY", "ASK_SHELTER", "ASK_NEWS", "ASK_FOOD", "ASK_WHAT_HAPPENED", "TELL_STORY", "ASK_DANGER", "F2_RAID_WARN", "ASK_ABOUT_ME", "ASK_HOME", "ASK_FAMILY", "ASK_MISS" },
    crook = { "F2_CROOK_TIME", "F2_BADGE_SHOW", "ASK_TOLL", "ASK_PASSAGE", "ASK_GROUP", "ASK_LOOT_SPOT", "ASK_NEWS", "ASK_DANGER", "ASK_ABOUT_ME", "ASK_RELATIONS", "ASK_NAME", "JOIN_REQUEST" },
    survivor = { "ASK_NEWS", "ASK_DANGER", "ASK_FOOD", "ASK_GROUP", "ASK_HOME", "ASK_ABOUT_ME", "ASK_NAME", "ASK_FAMILY", "ASK_DESTINATION", "F2_RAID_WARN", "JOIN_REQUEST", "WALK_WITH_ME" },
    laborer = { "ASK_JOB_BEFORE", "ASK_FOOD", "ASK_NEWS", "ASK_DANGER", "ASK_LOOT_SPOT", "ASK_GROUP", "ASK_HOME", "ASK_ABOUT_ME", "F2_RAID_WARN", "JOIN_REQUEST", "ASK_NAME", "ASK_ADVICE" },
}

Data.orderIds = { "F2_ORD_FOLLOW", "F2_ORD_HOLD", "F2_ORD_GUARD", "F2_ORD_AWAY", "F2_ORD_SHARE", "F2_ORD_STAND" }
Data.holdUpIds = { "ORDER_HANDS_UP", "ORDER_DROP_WEAPON", "ORDER_GET_OUT", "ORDER_ROB" }
Data.holdUpFull = { "ORDER_HANDS_UP", "ORDER_DROP_WEAPON", "ORDER_SURRENDER", "ORDER_ROB", "ORDER_GET_OUT", "ORDER_LEAVE_AREA" }
Data.holdUpSet = {}
for _, id in ipairs(Data.holdUpFull) do Data.holdUpSet[id] = true end

Data.rows = {
    { id = "F2_RAID_WARN", tab = "Personal", text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_abb39653b321f5") or getText("IGUI_ALifeRU_abb39653b321f5")), need = { kind = "rep", min = 2 },
        impact = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_283a194736984e") or getText("IGUI_ALifeRU_283a194736984e")), risk = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_3ea520a8188362") or getText("IGUI_ALifeRU_3ea520a8188362")), effect = "raid_info",
        stances = { friendly = true, neutral = true } },
    { id = "F2_TIP_DEN", tab = "Personal", text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_06f80300fa4cf2") or getText("IGUI_ALifeRU_06f80300fa4cf2")), pro = { "police", "soldier", "firefighter" },
        need = { kind = "rep", min = 1 }, impact = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_601e2bc2da1fe1") or getText("IGUI_ALifeRU_601e2bc2da1fe1")), risk = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_35530d773657bf") or getText("IGUI_ALifeRU_35530d773657bf")),
        effect = "tip_den", stances = { friendly = true, neutral = true } },
    { id = "F2_MED_BLEED", tab = "Personal", text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_6a3c34192202dc") or getText("IGUI_ALifeRU_6a3c34192202dc")), pro = { "medic" },
        impact = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_2ca067ca544822") or getText("IGUI_ALifeRU_2ca067ca544822")), effect = "advice", delta = 1 },
    { id = "F2_MED_BITTEN", tab = "Personal", text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_7ef9c70d2a80ba") or getText("IGUI_ALifeRU_7ef9c70d2a80ba")), pro = { "medic" },
        impact = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_424c5bbd84f6dc") or getText("IGUI_ALifeRU_424c5bbd84f6dc")), effect = "flavor" },
    { id = "F2_LAW_AREA", tab = "Personal", text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_e7d473782af703") or getText("IGUI_ALifeRU_e7d473782af703")), pro = { "police" },
        impact = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_42a95a3937c6eb") or getText("IGUI_ALifeRU_42a95a3937c6eb")), effect = "tip_den_trust", need = { kind = "rep", min = 1, soft = true } },
    { id = "F2_LAW_PAPERS", tab = "Personal", text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_0502378b9c20a8") or getText("IGUI_ALifeRU_0502378b9c20a8")), pro = { "police" },
        impact = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_71c4b721604614") or getText("IGUI_ALifeRU_71c4b721604614")), effect = "flavor" },
    { id = "F2_MIL_UNIT", tab = "Personal", text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_6fc27bff1b9dbc") or getText("IGUI_ALifeRU_6fc27bff1b9dbc")), pro = { "soldier" },
        impact = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_e8bfe4078131c8") or getText("IGUI_ALifeRU_e8bfe4078131c8")), effect = "unit", delta = 1 },
    { id = "F2_MIL_BRIEF", tab = "Personal", text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ec587ae396eb70") or getText("IGUI_ALifeRU_ec587ae396eb70")), pro = { "soldier" },
        need = { kind = "rep", min = 2 }, impact = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a2e419e186f5b5") or getText("IGUI_ALifeRU_a2e419e186f5b5")), risk = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_79fea4d84c0763") or getText("IGUI_ALifeRU_79fea4d84c0763")),
        effect = "raid_info", stances = { friendly = true, neutral = true } },
    { id = "F2_FARM_CROP", tab = "Personal", text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_7d4b2fdc1ea2e7") or getText("IGUI_ALifeRU_7d4b2fdc1ea2e7")), pro = { "farmer" },
        impact = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_41f70e7db88069") or getText("IGUI_ALifeRU_41f70e7db88069")), effect = "advice", delta = 1 },
    { id = "F2_FARM_SWAP", tab = "Personal", text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b0da306a3b0c6e") or getText("IGUI_ALifeRU_b0da306a3b0c6e")), pro = { "farmer" },
        impact = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_10b117ca61de4f") or getText("IGUI_ALifeRU_10b117ca61de4f")), effect = "alias", alias = "ASK_FOOD" },
    { id = "F2_MECH_CARS", tab = "Personal", text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_5a6b71789edb6c") or getText("IGUI_ALifeRU_5a6b71789edb6c")), pro = { "mechanic" },
        impact = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_772a0e32b0223f") or getText("IGUI_ALifeRU_772a0e32b0223f")), effect = "advice", delta = 1 },
    { id = "F2_MECH_TOOLS", tab = "Personal", text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_05fa84e35189a7") or getText("IGUI_ALifeRU_05fa84e35189a7")), pro = { "mechanic" },
        impact = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_e693a21343924c") or getText("IGUI_ALifeRU_e693a21343924c")), effect = "flavor" },
    { id = "F2_BUILD_WALLS", tab = "Personal", text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_e7413c3be8442f") or getText("IGUI_ALifeRU_e7413c3be8442f")), pro = { "builder" },
        impact = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f20927dc469b2c") or getText("IGUI_ALifeRU_f20927dc469b2c")), effect = "advice", delta = 1 },
    { id = "F2_FIRE_WRECKS", tab = "Personal", text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_8b73957ce597e5") or getText("IGUI_ALifeRU_8b73957ce597e5")), pro = { "firefighter" },
        impact = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_7670208368fdb3") or getText("IGUI_ALifeRU_7670208368fdb3")), effect = "flavor" },
    { id = "F2_PRAY", tab = "Personal", text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a6b9a29b8892c2") or getText("IGUI_ALifeRU_a6b9a29b8892c2")), pro = { "clergy" },
        impact = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_e094d343c89ecf") or getText("IGUI_ALifeRU_e094d343c89ecf")), effect = "advice", delta = 2 },
    { id = "F2_CROOK_TIME", tab = "Personal", text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_25f5659a812867") or getText("IGUI_ALifeRU_25f5659a812867")), pro = { "crook" },
        impact = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_57301687f47f9e") or getText("IGUI_ALifeRU_57301687f47f9e")), risk = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_77ba4edd6ccbc7") or getText("IGUI_ALifeRU_77ba4edd6ccbc7")), effect = "kos_didtime",
        stances = { friendly = true, neutral = true, careful = true } },
    { id = "F2_BADGE_SHOW", tab = "Personal", text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_64f5fcbde8fe24") or getText("IGUI_ALifeRU_64f5fcbde8fe24")), pro = { "crook", "police", "soldier" },
        impact = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_dadb0abca40c66") or getText("IGUI_ALifeRU_dadb0abca40c66")), risk = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_1097adb7388a6a") or getText("IGUI_ALifeRU_1097adb7388a6a")), hint = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_39218dd20457ae") or getText("IGUI_ALifeRU_39218dd20457ae")), effect = "kos_badge",
        need = { kind = "badge" }, stances = { friendly = true, neutral = true, careful = true } },

    { id = "F2_ORD_FOLLOW", tab = "Orders", text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_71e78d0510bc38") or getText("IGUI_ALifeRU_71e78d0510bc38")), need = { kind = "rep", min = 2 }, effect = "follow",
        impact = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_edd9a58b882bef") or getText("IGUI_ALifeRU_edd9a58b882bef")), risk = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_cd29e218953cb7") or getText("IGUI_ALifeRU_cd29e218953cb7")), crewOnly = true, cmpTwin = true },
    { id = "F2_ORD_HOLD", tab = "Orders", text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_adc85608e6bcc1") or getText("IGUI_ALifeRU_adc85608e6bcc1")), need = { kind = "rep", min = 1 }, effect = "hold",
        impact = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_fc1a240cefad0f") or getText("IGUI_ALifeRU_fc1a240cefad0f")), risk = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_bedff19b45597e") or getText("IGUI_ALifeRU_bedff19b45597e")), crewOnly = true, cmpTwin = true },
    { id = "F2_ORD_GUARD", tab = "Orders", text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_e5f3698b7bd646") or getText("IGUI_ALifeRU_e5f3698b7bd646")), need = { kind = "rep", min = 2 }, effect = "guard",
        impact = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_de843916294477") or getText("IGUI_ALifeRU_de843916294477")), risk = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_9d70bbda82ebfb") or getText("IGUI_ALifeRU_9d70bbda82ebfb")), crewOnly = true, cmpTwin = true },
    { id = "F2_ORD_AWAY", tab = "Orders", text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a6fb5e48fccc80") or getText("IGUI_ALifeRU_a6fb5e48fccc80")), effect = "away",
        impact = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ee7d96d59fd9cf") or getText("IGUI_ALifeRU_ee7d96d59fd9cf")), risk = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f0404ba683a518") or getText("IGUI_ALifeRU_f0404ba683a518")), crewOnly = true, cmpTwin = true },
    { id = "F2_ORD_SHARE", tab = "Orders", text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f1253170d06e15") or getText("IGUI_ALifeRU_f1253170d06e15")), effect = "share",
        impact = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_30384c3ff5a455") or getText("IGUI_ALifeRU_30384c3ff5a455")), risk = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_036bc27bf834dd") or getText("IGUI_ALifeRU_036bc27bf834dd")), crewOnly = true, cmpTwin = true },
    { id = "F2_ORD_STAND", tab = "Orders", text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_43bda510af9205") or getText("IGUI_ALifeRU_43bda510af9205")), effect = "stand",
        impact = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_16b858015736a8") or getText("IGUI_ALifeRU_16b858015736a8")), crewOnly = true, cmpTwin = true },
    { id = "F2_ASK_SPARE", tab = "Personal", text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ea082992cdfeb6") or getText("IGUI_ALifeRU_ea082992cdfeb6")), effect = "share", stranger = true, flag = "dialogue4_crew_gate",
        pro = { "police", "soldier", "crook" },
        impact = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_0bc6707a2f34eb") or getText("IGUI_ALifeRU_0bc6707a2f34eb")), risk = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_73eb37ac119569") or getText("IGUI_ALifeRU_73eb37ac119569")),
        stances = { friendly = true, neutral = true } },
}

Data.impacts = {
    ASK_FOOD = { impact = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_fe12a63fb47bdf") or getText("IGUI_ALifeRU_fe12a63fb47bdf")), risk = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_105794108c3d6c") or getText("IGUI_ALifeRU_105794108c3d6c")) },
    ASK_WATER = { impact = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_de88464e656744") or getText("IGUI_ALifeRU_de88464e656744")), risk = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_cb44a8744124cc") or getText("IGUI_ALifeRU_cb44a8744124cc")) },
    ASK_MEDS = { impact = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f65b941a9164be") or getText("IGUI_ALifeRU_f65b941a9164be")), risk = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_e75629dd69d9a9") or getText("IGUI_ALifeRU_e75629dd69d9a9")) },
    JOIN_REQUEST = { impact = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_78feb724665b27") or getText("IGUI_ALifeRU_78feb724665b27")), risk = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_abf433723e79db") or getText("IGUI_ALifeRU_abf433723e79db")) },
    WALK_WITH_ME = { impact = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_9350102607e30a") or getText("IGUI_ALifeRU_9350102607e30a")) },
    ASK_HOME = { impact = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_2b4bf2dad350bf") or getText("IGUI_ALifeRU_2b4bf2dad350bf")), risk = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_562d8d29a4dbba") or getText("IGUI_ALifeRU_562d8d29a4dbba")) },
    ASK_ABOUT_ME = { impact = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_5dfd3a406c79ec") or getText("IGUI_ALifeRU_5dfd3a406c79ec")) },
    ASK_TOLL = { impact = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_7ade529932f5ef") or getText("IGUI_ALifeRU_7ade529932f5ef")) },
    ASK_PASSAGE = { impact = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_bdde12a1a9d788") or getText("IGUI_ALifeRU_bdde12a1a9d788")) },
    ASK_RELATIONS = { impact = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4a26c5c8bcf0af") or getText("IGUI_ALifeRU_4a26c5c8bcf0af")) },
    ASK_NEWS = { impact = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_5a15daa498281f") or getText("IGUI_ALifeRU_5a15daa498281f")) },
    ASK_DANGER = { impact = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_30a70de6e959ce") or getText("IGUI_ALifeRU_30a70de6e959ce")) },
    ASK_LOOT_SPOT = { impact = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_70c6c16faae8d1") or getText("IGUI_ALifeRU_70c6c16faae8d1")) },
    ASK_NAME = { impact = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_aa073601b7366d") or getText("IGUI_ALifeRU_aa073601b7366d")) },
    ASK_GROUP = { impact = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4723ffd4aac528") or getText("IGUI_ALifeRU_4723ffd4aac528")) },
    ASK_ORDERS = { impact = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_d68fd6857978f2") or getText("IGUI_ALifeRU_d68fd6857978f2")) },
    ASK_SHELTER = { impact = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_fe3da9dbf211a2") or getText("IGUI_ALifeRU_fe3da9dbf211a2")) },
    ASK_MILITARY = { impact = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_59ac6d571f700a") or getText("IGUI_ALifeRU_59ac6d571f700a")) },
    ASK_FORT_KNOX = { impact = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_aecbe4011d7c24") or getText("IGUI_ALifeRU_aecbe4011d7c24")) },
    ASK_JOB_BEFORE = { impact = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_3fc9d86c12047b") or getText("IGUI_ALifeRU_3fc9d86c12047b")) },
    ASK_FAMILY = { impact = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_faf62f97d6975c") or getText("IGUI_ALifeRU_faf62f97d6975c")) },
    ASK_MISS = { impact = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_043e2bb43f90e0") or getText("IGUI_ALifeRU_043e2bb43f90e0")) },
    TELL_STORY = { impact = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b2db9ec04526f8") or getText("IGUI_ALifeRU_b2db9ec04526f8")) },
    ASK_ADVICE = { impact = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_9547124bec89f4") or getText("IGUI_ALifeRU_9547124bec89f4")) },
    ASK_WHAT_HAPPENED = { impact = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_dfc24605ab4d03") or getText("IGUI_ALifeRU_dfc24605ab4d03")) },
    ASK_DESTINATION = { impact = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_09b72a467b5937") or getText("IGUI_ALifeRU_09b72a467b5937")) },
    HOW_ARE_YOU = { impact = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_211769ccf3bffe") or getText("IGUI_ALifeRU_211769ccf3bffe")) },
    PRO_LAW = { impact = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c7620b2448496e") or getText("IGUI_ALifeRU_c7620b2448496e")) },
    PRO_MEDIC = { impact = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_67d62cb6586f38") or getText("IGUI_ALifeRU_67d62cb6586f38")) },
    PRO_MILITARY = { impact = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_9842f376d5789f") or getText("IGUI_ALifeRU_9842f376d5789f")) },
    PRO_TRADE = { impact = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_812372afab2aa4") or getText("IGUI_ALifeRU_812372afab2aa4")) },
    ORDER_HANDS_UP = { impact = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4ca92c1dfa194b") or getText("IGUI_ALifeRU_4ca92c1dfa194b")), risk = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_e74ab8f336fdc8") or getText("IGUI_ALifeRU_e74ab8f336fdc8")) },
    ORDER_DROP_WEAPON = { impact = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_bedeb915d6a5a3") or getText("IGUI_ALifeRU_bedeb915d6a5a3")), risk = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_3dd695ad8c091e") or getText("IGUI_ALifeRU_3dd695ad8c091e")) },
    ORDER_GET_OUT = { impact = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_1bf240e811e002") or getText("IGUI_ALifeRU_1bf240e811e002")), risk = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_d116fa1d93061e") or getText("IGUI_ALifeRU_d116fa1d93061e")) },
    ORDER_ROB = { impact = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_dcd50a8d8afdff") or getText("IGUI_ALifeRU_dcd50a8d8afdff")), risk = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_8b34c67b9807bb") or getText("IGUI_ALifeRU_8b34c67b9807bb")) },
}

Data.kos = {
    badge = { detectPercent = 50, realJobPercent = 0, item = "Base.Badge", opinion = { ok = 4, fail = -12 } },
    didtime = { madPercent = 25, burglarPercent = 10, opinion = { ok = 4, fail = -10 } },
    claim = { detectPercent = 80, realJobPercent = 0, opinion = { ok = 4, fail = -12 } },
    groups = {
        civ = { badge = "relax", didtime = "wary" },
        work = { badge = "relax", didtime = "wary" },
        rescue = { badge = "relax", didtime = "wary" },
        law = { badge = "check", didtime = "wary" },
        mil = { badge = "check", didtime = "wary" },
        out = { badge = "back_off", didtime = "respect" },
        raid = { badge = "back_off", didtime = "respect" },
    },
}

Data.kos.askTags = {
    badge = { ENC_OPEN = true, ENC_ASK_WHO = true, ENC_DEMAND_TOLL = true, ENC_DEMAND_DROP = true },
    didtime = { ENC_ASK_WHO = true, ENC_ASK_CARRY = true, ENC_DEMAND_TOLL = true },
    claim = { ENC_ASK_WHO = true, ENC_DEMAND_TOLL = true, ENC_DEMAND_DROP = true },
}

Data.encounterAnswers = {
    ENC_OPEN = { "ENC_ANS_ALONE", "ENC_ANS_GROUP", "ENC_ANS_PASSING", "ENC_ANS_REFUSE" },
    ENC_ASK_WHO = { "ENC_ANS_PASSING", "ENC_ANS_ALONE", "ENC_ANS_GROUP", "ENC_ANS_LEAVING", "ENC_ANS_REFUSE" },
    ENC_ASK_INTENT = { "ENC_ANS_PASSING", "ENC_ANS_LEAVING", "ENC_ANS_JOIN", "ENC_ANS_REFUSE" },
    ENC_ASK_HOWMANY = { "ENC_ANS_ALONE", "ENC_ANS_GROUP", "ENC_ANS_LEAVING", "ENC_ANS_REFUSE" },
    ENC_ASK_CARRY = { "ENC_ANS_LITTLE", "ENC_ANS_PAY", "ENC_ANS_LEAVING", "ENC_ANS_REFUSE" },
    ENC_DEMAND_DROP = { "ENC_ANS_COMPLY", "ENC_ANS_REFUSE" },
    ENC_DEMAND_LEAVE = { "ENC_ANS_LEAVING", "ENC_ANS_REFUSE" },
    ENC_DEMAND_TOLL = { "ENC_ANS_PAY", "ENC_ANS_LITTLE", "ENC_ANS_LEAVING", "ENC_ANS_REFUSE" },
    ENC_ASK_HELP = { "ENC_ANS_HELP", "ENC_ANS_SPARE", "ENC_ANS_LEAVING", "ENC_ANS_REFUSE" },
}

Data.encounterGroups = {
    law = "law", mil = "mil", out = "brigand", raid = "brigand", civ = "settler", work = "settler", rescue = "settler",
}

Data.variants = {
    law = {
        { id = "law_checkpoint", weight = 4, patch = { callout = 0.7, toll = false, join = 0.05, questions = { "ENC_ASK_WHO", "ENC_ASK_HOWMANY", "ENC_DEMAND_LEAVE" } },
            gate = {} },
        { id = "law_curfew", weight = 3, patch = { callout = 0.9, toll = false, join = 0.02, questions = { "ENC_ASK_WHO", "ENC_DEMAND_LEAVE" } },
            gate = { hours = { 20, 5 } } },
        { id = "law_help", weight = 3, patch = { callout = 0.5, toll = false, join = 0.6, questions = { "ENC_ASK_HELP" }, afterCallout = "left" },
            gate = { repMin = 2 } },
        { id = "law_clear", weight = 4, patch = { callout = 0.8, toll = false, join = 0.05, questions = { "ENC_DEMAND_DROP", "ENC_ASK_WHO" } },
            gate = { weaponVisible = true } },
    },
    mil = {
        { id = "mil_perimeter", weight = 4, patch = { callout = 0.6, toll = false, join = 0.03, questions = { "ENC_ASK_WHO", "ENC_ASK_HOWMANY", "ENC_DEMAND_LEAVE" } },
            gate = {} },
        { id = "mil_clear", weight = 4, patch = { callout = 0.8, toll = false, join = 0.03, questions = { "ENC_DEMAND_DROP", "ENC_ASK_WHO" } },
            gate = { weaponVisible = true } },
        { id = "mil_recruit", weight = 3, patch = { callout = 0.5, toll = false, join = 0.55, questions = { "ENC_ASK_HELP" }, afterCallout = "left" },
            gate = { repMin = 2 } },
        { id = "mil_night", weight = 3, patch = { callout = 0.9, toll = false, join = 0.01, questions = { "ENC_DEMAND_DROP", "ENC_DEMAND_LEAVE" } },
            gate = { hours = { 21, 5 } } },
    },
    brigand = {
        { id = "brigand_toll", weight = 4, patch = { callout = 0.45, toll = true, questions = { "ENC_ASK_WHO", "ENC_ASK_CARRY", "ENC_DEMAND_TOLL" } },
            gate = {} },
        { id = "brigand_ambush", weight = 3, patch = { callout = 0.2, toll = true, surpriseAttack = 0.45, shakedown = 0.7, questions = { "ENC_ASK_CARRY", "ENC_DEMAND_TOLL" } },
            gate = { hours = { 20, 5 }, soloPlayer = true } },
        { id = "brigand_beg", weight = 3, patch = { callout = 0.5, toll = false, betray = 0.1, surpriseAttack = 0, join = 0.2, questions = { "ENC_ASK_HELP" } },
            gate = { crewMax = 2 } },
        { id = "brigand_respect", weight = 3, patch = { callout = 0.4, toll = false, join = 0.5, betray = 0.05, questions = { "ENC_ASK_WHO", "ENC_ASK_HELP" } },
            gate = { infamous = true } },
    },
    settler = {
        { id = "settler_warn", weight = 4, patch = { callout = 0.5, join = 0.1, questions = { "ENC_ASK_WHO", "ENC_DEMAND_LEAVE" } },
            gate = {} },
        { id = "settler_help", weight = 4, patch = { callout = 0.6, join = 0.5, questions = { "ENC_ASK_HELP" } },
            gate = { repMin = 1 } },
        { id = "settler_wary", weight = 3, patch = { callout = 0.35, join = 0.05, questions = { "ENC_ASK_WHO", "ENC_ASK_INTENT", "ENC_DEMAND_LEAVE" } },
            gate = { weaponVisible = true } },
    },
}

Data.helpAnswers = { "ENC_ANS_HELP", "ENC_ANS_SPARE" }

return Data
