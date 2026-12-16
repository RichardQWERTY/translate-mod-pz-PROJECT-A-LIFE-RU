require "ProjectALife/Talk/ALifeTalk3"
require "ProjectALife/Talk/ALifeFactionTalk"
require "ProjectALife/Talk/ALifeFactionTalkLines"
require "ProjectALife/Talk/ALifeTalkRowHook"

ProjectALife = ProjectALife or {}

local T3 = ProjectALife.Talk3
local Hook = ProjectALife.TalkRowHook
local FT = ProjectALife.FactionTalk
local Lines = ProjectALife.FactionTalkLines

local R = { metrics = { picked = 0, rows = 0 } }
ProjectALife.Talk3React = R

R.numbers = {
    chance = 45,
    killsDelta = 5,
    nightFrom = 22,
    nightTo = 5,
    hurtBelow = 60,
    doctorLevel = 3,
    trustedLevel = 4,
    rowTrustLevel = 3,
    rowCooldownHours = 6,
    usedMax = 96,
}

R.order = { "hurt", "kills", "gun", "melee", "night", "indoors", "trusted" }

R.sets = {
    [(getTextOrNull and getTextOrNull("IGUI_ALifeRU_64849cfca05bdd") or getText("IGUI_ALifeRU_64849cfca05bdd"))] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f393279f2ab0fb") or getText("IGUI_ALifeRU_f393279f2ab0fb")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_03056d2d7669e1") or getText("IGUI_ALifeRU_03056d2d7669e1")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ec1d72a82eb7be") or getText("IGUI_ALifeRU_ec1d72a82eb7be")) },
        law = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_27392bac5619f6") or getText("IGUI_ALifeRU_27392bac5619f6")) },
        mil = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_063bae4ffe6e4a") or getText("IGUI_ALifeRU_063bae4ffe6e4a")) },
        out = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_06a9a309c0e09a") or getText("IGUI_ALifeRU_06a9a309c0e09a")) },
        raid = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_88094dbbd442fa") or getText("IGUI_ALifeRU_88094dbbd442fa")) },
    },
    [(getTextOrNull and getTextOrNull("IGUI_ALifeRU_1e551fcc60b953") or getText("IGUI_ALifeRU_1e551fcc60b953"))] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_404725fba43cb2") or getText("IGUI_ALifeRU_404725fba43cb2")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a2eeb1319f678f") or getText("IGUI_ALifeRU_a2eeb1319f678f")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_592e36a11d7e24") or getText("IGUI_ALifeRU_592e36a11d7e24")) },
        law = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f13e600e63c336") or getText("IGUI_ALifeRU_f13e600e63c336")) },
        mil = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_2563b2e3eda723") or getText("IGUI_ALifeRU_2563b2e3eda723")) },
        out = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_2aacb89931d597") or getText("IGUI_ALifeRU_2aacb89931d597")) },
        raid = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a2a76e41005aab") or getText("IGUI_ALifeRU_a2a76e41005aab")) },
    },
    [(getTextOrNull and getTextOrNull("IGUI_ALifeRU_687a5eaf1fb8f6") or getText("IGUI_ALifeRU_687a5eaf1fb8f6"))] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_7247593daeb359") or getText("IGUI_ALifeRU_7247593daeb359")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b55f1ba70019ed") or getText("IGUI_ALifeRU_b55f1ba70019ed")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_e5a4103b2db24c") or getText("IGUI_ALifeRU_e5a4103b2db24c")) },
        law = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a13aa84d838752") or getText("IGUI_ALifeRU_a13aa84d838752")) },
        mil = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_e0ed535eda4e99") or getText("IGUI_ALifeRU_e0ed535eda4e99")) },
        out = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_3177fc204fddf5") or getText("IGUI_ALifeRU_3177fc204fddf5")) },
        raid = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_496421211dcf68") or getText("IGUI_ALifeRU_496421211dcf68")) },
    },
    [(getTextOrNull and getTextOrNull("IGUI_ALifeRU_aba60e4a197565") or getText("IGUI_ALifeRU_aba60e4a197565"))] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_6ea81b472cdcbf") or getText("IGUI_ALifeRU_6ea81b472cdcbf")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b70d1b2756917c") or getText("IGUI_ALifeRU_b70d1b2756917c")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_7b738bd8c1ec8d") or getText("IGUI_ALifeRU_7b738bd8c1ec8d")) },
        law = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b8576afaa490f8") or getText("IGUI_ALifeRU_b8576afaa490f8")) },
        mil = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_cdea80c75b55b8") or getText("IGUI_ALifeRU_cdea80c75b55b8")) },
        out = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_df30cf9dae2ff7") or getText("IGUI_ALifeRU_df30cf9dae2ff7")) },
        raid = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_6069bac54c550b") or getText("IGUI_ALifeRU_6069bac54c550b")) },
    },
    [(getTextOrNull and getTextOrNull("IGUI_ALifeRU_b8f918fb2bb26b") or getText("IGUI_ALifeRU_b8f918fb2bb26b"))] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_6be3a6ea12220f") or getText("IGUI_ALifeRU_6be3a6ea12220f")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_000487255085ce") or getText("IGUI_ALifeRU_000487255085ce")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_77aa11ebecaa6b") or getText("IGUI_ALifeRU_77aa11ebecaa6b")) },
        law = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_be4cdf5a2201ef") or getText("IGUI_ALifeRU_be4cdf5a2201ef")) },
        mil = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_464230695b65a1") or getText("IGUI_ALifeRU_464230695b65a1")) },
        out = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_6e86ee425e2ecf") or getText("IGUI_ALifeRU_6e86ee425e2ecf")) },
        raid = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_843265fc071d76") or getText("IGUI_ALifeRU_843265fc071d76")) },
    },
    ["T3_REACT.indoors"] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a932172795649f") or getText("IGUI_ALifeRU_a932172795649f")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_47a9c8ba1e763f") or getText("IGUI_ALifeRU_47a9c8ba1e763f")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_74d0eac5f8c6c4") or getText("IGUI_ALifeRU_74d0eac5f8c6c4")) },
        law = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_86895d0fbe6730") or getText("IGUI_ALifeRU_86895d0fbe6730")) },
        mil = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_12930e53d6dc7e") or getText("IGUI_ALifeRU_12930e53d6dc7e")) },
        out = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_d8aa1b0b2e891d") or getText("IGUI_ALifeRU_d8aa1b0b2e891d")) },
        raid = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_2a7454bfc207ee") or getText("IGUI_ALifeRU_2a7454bfc207ee")) },
    },
    ["T3_REACT.trusted"] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_9f75ee386a6917") or getText("IGUI_ALifeRU_9f75ee386a6917")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_7bb1a6fde2b8a2") or getText("IGUI_ALifeRU_7bb1a6fde2b8a2")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_dba068f080144a") or getText("IGUI_ALifeRU_dba068f080144a")) },
        law = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_d3fa31fe87f166") or getText("IGUI_ALifeRU_d3fa31fe87f166")) },
        mil = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_1a7a69bf07fdbd") or getText("IGUI_ALifeRU_1a7a69bf07fdbd")) },
        out = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_5dd46830398383") or getText("IGUI_ALifeRU_5dd46830398383")) },
        raid = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_da1d47cc183050") or getText("IGUI_ALifeRU_da1d47cc183050")) },
    },
    ["T3_KILLS.ok"] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_9e9a11ee02ff65") or getText("IGUI_ALifeRU_9e9a11ee02ff65")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ece9a0f69b5fe8") or getText("IGUI_ALifeRU_ece9a0f69b5fe8")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f107562b0fadf7") or getText("IGUI_ALifeRU_f107562b0fadf7")) },
        law = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c8645b02d7be88") or getText("IGUI_ALifeRU_c8645b02d7be88")) },
        mil = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_2eddb597494731") or getText("IGUI_ALifeRU_2eddb597494731")) },
        out = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ec697c581cbbf7") or getText("IGUI_ALifeRU_ec697c581cbbf7")) },
        raid = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ed2d11e59bf7e3") or getText("IGUI_ALifeRU_ed2d11e59bf7e3")) },
    },
    ["T3_HURT.ok"] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a0a667551a6fae") or getText("IGUI_ALifeRU_a0a667551a6fae")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_8dba00ea22bd7a") or getText("IGUI_ALifeRU_8dba00ea22bd7a")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b6f33c0ab9933a") or getText("IGUI_ALifeRU_b6f33c0ab9933a")) },
        law = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_3377d7b8603a23") or getText("IGUI_ALifeRU_3377d7b8603a23")) },
        mil = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_caf0498d0ebcac") or getText("IGUI_ALifeRU_caf0498d0ebcac")) },
        out = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_0b465bb8dd4bf3") or getText("IGUI_ALifeRU_0b465bb8dd4bf3")) },
        raid = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_673dcb5bc2ef98") or getText("IGUI_ALifeRU_673dcb5bc2ef98")) },
    },
    ["T3_DOC.ok"] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_d5f2e3fc897fe5") or getText("IGUI_ALifeRU_d5f2e3fc897fe5")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_2b7eda903cde56") or getText("IGUI_ALifeRU_2b7eda903cde56")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_86d615a387beb1") or getText("IGUI_ALifeRU_86d615a387beb1")) },
        law = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f8be2a4e5501e2") or getText("IGUI_ALifeRU_f8be2a4e5501e2")) },
        mil = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_40e7595b319e90") or getText("IGUI_ALifeRU_40e7595b319e90")) },
        out = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_84aa6f0d7a169f") or getText("IGUI_ALifeRU_84aa6f0d7a169f")) },
        raid = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_96071c82479e2c") or getText("IGUI_ALifeRU_96071c82479e2c")) },
    },
    ["T3_NIGHT.ok"] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b7be22932afc98") or getText("IGUI_ALifeRU_b7be22932afc98")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_bcee2fc7220071") or getText("IGUI_ALifeRU_bcee2fc7220071")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_9358366cbea496") or getText("IGUI_ALifeRU_9358366cbea496")) },
        law = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b40b5c64a4d9e9") or getText("IGUI_ALifeRU_b40b5c64a4d9e9")) },
        mil = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_bab2bac17c1f47") or getText("IGUI_ALifeRU_bab2bac17c1f47")) },
        out = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_72c15cf266e3dc") or getText("IGUI_ALifeRU_72c15cf266e3dc")) },
        raid = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_6ee83a325cca5f") or getText("IGUI_ALifeRU_6ee83a325cca5f")) },
    },
    ["T3_TRUSTED.ok"] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_544a7fd193f7e4") or getText("IGUI_ALifeRU_544a7fd193f7e4")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_90ea2246be8d62") or getText("IGUI_ALifeRU_90ea2246be8d62")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_1c8e217ebdb808") or getText("IGUI_ALifeRU_1c8e217ebdb808")) },
        law = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f1dfee16293b11") or getText("IGUI_ALifeRU_f1dfee16293b11")) },
        mil = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_19a08cc99d5d46") or getText("IGUI_ALifeRU_19a08cc99d5d46")) },
        out = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_654f444a75b392") or getText("IGUI_ALifeRU_654f444a75b392")) },
        raid = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_7753ce0575846c") or getText("IGUI_ALifeRU_7753ce0575846c")) },
    },
}

R.extra = {
    ["F2_MED_BLEED.ok"] = { any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_157435c27f8356") or getText("IGUI_ALifeRU_157435c27f8356")) }, rescue = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_7a6abfb53c9785") or getText("IGUI_ALifeRU_7a6abfb53c9785")) } },
    ["F2_MED_BITTEN.ok"] = { any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f92f9480da69f8") or getText("IGUI_ALifeRU_f92f9480da69f8")) }, rescue = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_7d34228cd79172") or getText("IGUI_ALifeRU_7d34228cd79172")) }, mil = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f32d07121aae19") or getText("IGUI_ALifeRU_f32d07121aae19")) } },
    ["F2_LAW_PAPERS.ok"] = { any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_d61e50d74481e0") or getText("IGUI_ALifeRU_d61e50d74481e0")) }, law = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c63fd33e0dc708") or getText("IGUI_ALifeRU_c63fd33e0dc708")) } },
    ["F2_FARM_CROP.ok"] = { any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_38a97b18771b5d") or getText("IGUI_ALifeRU_38a97b18771b5d")) }, civ = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_cf442f1a3a95a5") or getText("IGUI_ALifeRU_cf442f1a3a95a5")) } },
    ["F2_MECH_CARS.ok"] = { any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_94ec5b0ec46395") or getText("IGUI_ALifeRU_94ec5b0ec46395")) }, work = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_889ba9e82d8fbb") or getText("IGUI_ALifeRU_889ba9e82d8fbb")) } },
    ["F2_MECH_TOOLS.ok"] = { any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_db08d7cfd9d6a0") or getText("IGUI_ALifeRU_db08d7cfd9d6a0")) }, work = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_27ef2a94b91e8f") or getText("IGUI_ALifeRU_27ef2a94b91e8f")) } },
    ["F2_BUILD_WALLS.ok"] = { any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_0e48c5d84d6225") or getText("IGUI_ALifeRU_0e48c5d84d6225")) }, work = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4690bc28a5fbbc") or getText("IGUI_ALifeRU_4690bc28a5fbbc")) } },
    ["F2_FIRE_WRECKS.ok"] = { any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_0123ddb9f73738") or getText("IGUI_ALifeRU_0123ddb9f73738")) }, rescue = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_80ceb172c0a5c4") or getText("IGUI_ALifeRU_80ceb172c0a5c4")) } },
    ["F2_PRAY.ok"] = { any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_493bcbb4b67496") or getText("IGUI_ALifeRU_493bcbb4b67496")) }, rescue = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_bdcf8e9806c453") or getText("IGUI_ALifeRU_bdcf8e9806c453")) } },
    ["GREET_AGAIN.same"] = {
        civ = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_2581a30681b6c1") or getText("IGUI_ALifeRU_2581a30681b6c1")) },
        work = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_cde38fdb0f0547") or getText("IGUI_ALifeRU_cde38fdb0f0547")) },
        rescue = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_e6dd13dd04c57a") or getText("IGUI_ALifeRU_e6dd13dd04c57a")) },
        law = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_397c4021cd9c93") or getText("IGUI_ALifeRU_397c4021cd9c93")) },
        mil = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a50bd5157e0dcc") or getText("IGUI_ALifeRU_a50bd5157e0dcc")) },
        out = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_394358d0e7bc4b") or getText("IGUI_ALifeRU_394358d0e7bc4b")) },
        raid = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a247d63cbb7952") or getText("IGUI_ALifeRU_a247d63cbb7952")) },
    },
    ["GREET_AGAIN.warm"] = {
        civ = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b6007a80f94c50") or getText("IGUI_ALifeRU_b6007a80f94c50")) },
        work = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_aa108008a05257") or getText("IGUI_ALifeRU_aa108008a05257")) },
        rescue = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_e9d6b7b7e8b4a2") or getText("IGUI_ALifeRU_e9d6b7b7e8b4a2")) },
        law = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_acdf9de41ede29") or getText("IGUI_ALifeRU_acdf9de41ede29")) },
        mil = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_34927ebefe3468") or getText("IGUI_ALifeRU_34927ebefe3468")) },
        out = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f12a894bd0ae01") or getText("IGUI_ALifeRU_f12a894bd0ae01")) },
        raid = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_1bb639f7ac7434") or getText("IGUI_ALifeRU_1bb639f7ac7434")) },
    },
}

R.rows = {
    { id = "T3_KILLS", text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_8b46bfdb4d5333") or getText("IGUI_ALifeRU_8b46bfdb4d5333")), impact = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_0b22ff41fe01f9") or getText("IGUI_ALifeRU_0b22ff41fe01f9")), fact = "kills", priority = 40 },
    { id = "T3_HURT", text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_dcb088d64d01b4") or getText("IGUI_ALifeRU_dcb088d64d01b4")), impact = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_23f0b370529ea6") or getText("IGUI_ALifeRU_23f0b370529ea6")), fact = "hurt", priority = 41 },
    { id = "T3_DOC", text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_92d375cef1b0ce") or getText("IGUI_ALifeRU_92d375cef1b0ce")), impact = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_6b9c9a11289255") or getText("IGUI_ALifeRU_6b9c9a11289255")), fact = "doctor", priority = 42, notPro = "medic" },
    { id = "T3_NIGHT", text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f5b20682611129") or getText("IGUI_ALifeRU_f5b20682611129")), impact = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c574d580519e37") or getText("IGUI_ALifeRU_c574d580519e37")), fact = "night", priority = 43 },
    { id = "T3_TRUSTED", text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_30dfe8a3a8185f") or getText("IGUI_ALifeRU_30dfe8a3a8185f")), impact = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_8aa1a43566aacb") or getText("IGUI_ALifeRU_8aa1a43566aacb")), risk = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4ede2dab4d9ac7") or getText("IGUI_ALifeRU_4ede2dab4d9ac7")),
        priority = 44, need = { kind = "rep", min = R.numbers.rowTrustLevel } },
}

function R.on()
    return T3.on("talk3_react")
end

function R.keyFor(fact)
    return "T3_REACT." .. tostring(fact)
end

function R.pick(facts, used)
    if type(facts) ~= "table" then return nil end
    used = used or {}
    for _, id in ipairs(R.order) do
        if facts[id] == true and used[id] ~= true then return id end
    end
    return nil
end

function R.isNight(hour)
    hour = tonumber(hour)
    if hour == nil then return false end
    return hour >= R.numbers.nightFrom or hour < R.numbers.nightTo
end

function R.rowGate(row)
    return function(ctx, def)
        if row.notPro ~= nil and ctx.profession == row.notPro then return false, "pro" end
        if row.fact == nil then return true end
        local facts = Hook.facts(ctx, "talk3")
        if facts == nil or facts[row.fact] ~= true then return false, "fact" end
        return true
    end
end

function R.register()
    for _, row in ipairs(R.rows) do
        local def = { id = row.id, text = row.text, impact = row.impact, risk = row.risk, tab = "Personal", priority = row.priority,
            experiment = "talk3_rows", cooldownHours = R.numbers.rowCooldownHours, need = row.need,
            stances = { friendly = true, neutral = true }, gate = R.rowGate(row) }
        if Hook.register(def) then R.metrics.rows = R.metrics.rows + 1 end
    end
end

function R.merge()
    for key, set in pairs(R.sets) do Lines.sets[key] = set end
end

R.merge()
R.register()

R.previousRecordsFor = FT.recordsFor

function FT.recordsFor(key, group)
    local records = R.previousRecordsFor(key, group)
    if records == nil or not T3.on("talk3_pool") then return records end
    local extra = R.extra[key]
    local list = type(extra) == "table" and extra[group] or nil
    if list == nil and type(extra) == "table" then
        local set = Lines.sets[key]
        if type(set) == "table" and set[group] == nil then list = extra.any end
    end
    if type(list) == "table" then
        for index = 1, #list do records[#records + 1] = { t = list[index], w = 1 } end
    end
    return records
end

return R
