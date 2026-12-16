ProjectALife = ProjectALife or {}

local L = {}
ProjectALife.Talk6Lines = L

L.sets = {
    ["T6_OPEN.party"] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_91fd6c97694942") or getText("IGUI_ALifeRU_91fd6c97694942")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_3a8f50979ed021") or getText("IGUI_ALifeRU_3a8f50979ed021")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_478874e64b375c") or getText("IGUI_ALifeRU_478874e64b375c")) },
        civ = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_2b5bef6d5fe613") or getText("IGUI_ALifeRU_2b5bef6d5fe613")) },
        law = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_889f0371520e12") or getText("IGUI_ALifeRU_889f0371520e12")) },
        mil = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_097817c1585ea0") or getText("IGUI_ALifeRU_097817c1585ea0")) },
        out = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_fecfd051b608ce") or getText("IGUI_ALifeRU_fecfd051b608ce")) },
        raid = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_7ade2189e16814") or getText("IGUI_ALifeRU_7ade2189e16814")) },
    },
    ["T6_OPEN.repLow"] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_fa55be7e9ac22e") or getText("IGUI_ALifeRU_fa55be7e9ac22e")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_7059129bca9696") or getText("IGUI_ALifeRU_7059129bca9696")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_2f5c52a560d2a2") or getText("IGUI_ALifeRU_2f5c52a560d2a2")) },
        civ = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_e844b2f0f93ba3") or getText("IGUI_ALifeRU_e844b2f0f93ba3")) },
        rescue = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_3ecbd8aff8dfe4") or getText("IGUI_ALifeRU_3ecbd8aff8dfe4")) },
        law = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_1f06ee442f6c78") or getText("IGUI_ALifeRU_1f06ee442f6c78")) },
        mil = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c11263dfcbc77d") or getText("IGUI_ALifeRU_c11263dfcbc77d")) },
        out = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a1d458457c575c") or getText("IGUI_ALifeRU_a1d458457c575c")) },
        raid = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ef822d2c0edd54") or getText("IGUI_ALifeRU_ef822d2c0edd54")) },
    },
    ["T6_OPEN.repHigh"] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_e4f9a3b99d9c5a") or getText("IGUI_ALifeRU_e4f9a3b99d9c5a")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ebf02b66e9d90a") or getText("IGUI_ALifeRU_ebf02b66e9d90a")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_17b9813586ce2c") or getText("IGUI_ALifeRU_17b9813586ce2c")) },
        civ = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_5f9149f617cfb5") or getText("IGUI_ALifeRU_5f9149f617cfb5")) },
        work = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c0c2912ee7fc3f") or getText("IGUI_ALifeRU_c0c2912ee7fc3f")) },
        law = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_763b3755f16f77") or getText("IGUI_ALifeRU_763b3755f16f77")) },
        mil = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_35326023e1b69e") or getText("IGUI_ALifeRU_35326023e1b69e")) },
        out = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_3bb88ce133b94b") or getText("IGUI_ALifeRU_3bb88ce133b94b")) },
        raid = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_3d870efab3382b") or getText("IGUI_ALifeRU_3d870efab3382b")) },
    },
    ["T6_OPEN.hurt"] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_bc4e44b612169a") or getText("IGUI_ALifeRU_bc4e44b612169a")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_adf2e895644cbc") or getText("IGUI_ALifeRU_adf2e895644cbc")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_0121a28b1a8053") or getText("IGUI_ALifeRU_0121a28b1a8053")) },
        civ = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_8facf2038eb1b7") or getText("IGUI_ALifeRU_8facf2038eb1b7")) },
        rescue = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_e24c77defe9217") or getText("IGUI_ALifeRU_e24c77defe9217")) },
        law = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_065b805babc81d") or getText("IGUI_ALifeRU_065b805babc81d")) },
        mil = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f590d06be71122") or getText("IGUI_ALifeRU_f590d06be71122")) },
        out = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b658b1bc38ffd0") or getText("IGUI_ALifeRU_b658b1bc38ffd0")) },
        raid = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_7f7d3f902c4141") or getText("IGUI_ALifeRU_7f7d3f902c4141")) },
    },
    ["T6_OPEN.gun"] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_3035354cd47393") or getText("IGUI_ALifeRU_3035354cd47393")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_5e5dd5cf627ce5") or getText("IGUI_ALifeRU_5e5dd5cf627ce5")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_d29888a47bcb47") or getText("IGUI_ALifeRU_d29888a47bcb47")) },
        civ = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4181347d85f724") or getText("IGUI_ALifeRU_4181347d85f724")) },
        work = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_5491fe2bfd86cc") or getText("IGUI_ALifeRU_5491fe2bfd86cc")) },
        rescue = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c080e3661cf261") or getText("IGUI_ALifeRU_c080e3661cf261")) },
        law = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_97850ceb44c6d4") or getText("IGUI_ALifeRU_97850ceb44c6d4")) },
        mil = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_9275c4bb3e15ba") or getText("IGUI_ALifeRU_9275c4bb3e15ba")) },
        out = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_847b2f3e926568") or getText("IGUI_ALifeRU_847b2f3e926568")) },
        raid = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_6cccc72dc1043f") or getText("IGUI_ALifeRU_6cccc72dc1043f")) },
    },
    ["T6_OPEN.melee"] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ed1c409d69d495") or getText("IGUI_ALifeRU_ed1c409d69d495")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_fccefdfa8d3822") or getText("IGUI_ALifeRU_fccefdfa8d3822")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_081a217fba031f") or getText("IGUI_ALifeRU_081a217fba031f")) },
        law = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_72e456ffc2de35") or getText("IGUI_ALifeRU_72e456ffc2de35")) },
        mil = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_37c9b70523ecca") or getText("IGUI_ALifeRU_37c9b70523ecca")) },
        out = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a9cf69a65506af") or getText("IGUI_ALifeRU_a9cf69a65506af")) },
        raid = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_25f882be6e79df") or getText("IGUI_ALifeRU_25f882be6e79df")) },
    },
    ["T6_OPEN.kills"] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_9858ffd03cd6a7") or getText("IGUI_ALifeRU_9858ffd03cd6a7")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_fe1754fdef86c9") or getText("IGUI_ALifeRU_fe1754fdef86c9")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_3006ba3ead8ef1") or getText("IGUI_ALifeRU_3006ba3ead8ef1")) },
        civ = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_7410793fe56d4f") or getText("IGUI_ALifeRU_7410793fe56d4f")) },
        law = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c9518dc3df4f85") or getText("IGUI_ALifeRU_c9518dc3df4f85")) },
        mil = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f1e71f72e417af") or getText("IGUI_ALifeRU_f1e71f72e417af")) },
        out = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_55a6f27d90fd89") or getText("IGUI_ALifeRU_55a6f27d90fd89")) },
        raid = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_667ebb7ee661da") or getText("IGUI_ALifeRU_667ebb7ee661da")) },
    },
    ["T6_OPEN.night"] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_6104b6fed74b4b") or getText("IGUI_ALifeRU_6104b6fed74b4b")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_53a40840f9256e") or getText("IGUI_ALifeRU_53a40840f9256e")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_70c4fc989ad2ea") or getText("IGUI_ALifeRU_70c4fc989ad2ea")) },
        civ = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f446591da40167") or getText("IGUI_ALifeRU_f446591da40167")) },
        law = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_921f585281422f") or getText("IGUI_ALifeRU_921f585281422f")) },
        mil = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_427be1167674a5") or getText("IGUI_ALifeRU_427be1167674a5")) },
        out = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b1ff584a6f16ee") or getText("IGUI_ALifeRU_b1ff584a6f16ee")) },
        raid = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_8e3b73ba2f138b") or getText("IGUI_ALifeRU_8e3b73ba2f138b")) },
    },
    ["T6_OPEN.indoors"] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_bfe761903b54e7") or getText("IGUI_ALifeRU_bfe761903b54e7")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_3da9534b7c7d4b") or getText("IGUI_ALifeRU_3da9534b7c7d4b")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_9f878ffae66164") or getText("IGUI_ALifeRU_9f878ffae66164")) },
        law = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ea99aa7f126fb4") or getText("IGUI_ALifeRU_ea99aa7f126fb4")) },
        out = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_e127a8e2c862f0") or getText("IGUI_ALifeRU_e127a8e2c862f0")) },
    },

    ["T6_JOB.medic"] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_021f354661068c") or getText("IGUI_ALifeRU_021f354661068c")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c5cf1d846988c7") or getText("IGUI_ALifeRU_c5cf1d846988c7")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c12b16591df59c") or getText("IGUI_ALifeRU_c12b16591df59c")) },
    },
    ["T6_JOB.clergy"] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_51fbaa6382985c") or getText("IGUI_ALifeRU_51fbaa6382985c")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_18bc65e9cf02aa") or getText("IGUI_ALifeRU_18bc65e9cf02aa")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_265d6d86f0a130") or getText("IGUI_ALifeRU_265d6d86f0a130")) },
    },
    ["T6_JOB.firefighter"] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f09623d39ae899") or getText("IGUI_ALifeRU_f09623d39ae899")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_6b8b4dc7b6eed0") or getText("IGUI_ALifeRU_6b8b4dc7b6eed0")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_7983ae862b2e18") or getText("IGUI_ALifeRU_7983ae862b2e18")) },
    },
    ["T6_JOB.mechanic"] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4b8314185807c7") or getText("IGUI_ALifeRU_4b8314185807c7")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_208d2eff0e1351") or getText("IGUI_ALifeRU_208d2eff0e1351")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b328917d82dfd2") or getText("IGUI_ALifeRU_b328917d82dfd2")) },
    },
    ["T6_JOB.builder"] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_59165446c640af") or getText("IGUI_ALifeRU_59165446c640af")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_0b80ba78e87098") or getText("IGUI_ALifeRU_0b80ba78e87098")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_1bbf403862892e") or getText("IGUI_ALifeRU_1bbf403862892e")) },
    },
    ["T6_JOB.farmer"] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_6c2e427605a6eb") or getText("IGUI_ALifeRU_6c2e427605a6eb")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_cded7f0f83891f") or getText("IGUI_ALifeRU_cded7f0f83891f")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_abc3f115f1501a") or getText("IGUI_ALifeRU_abc3f115f1501a")) },
    },
    ["T6_JOB.police"] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_72037d752cfaf2") or getText("IGUI_ALifeRU_72037d752cfaf2")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a8384abeb63b62") or getText("IGUI_ALifeRU_a8384abeb63b62")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_da7cd1ce2e1539") or getText("IGUI_ALifeRU_da7cd1ce2e1539")) },
        law = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ec3f1bb22fe32b") or getText("IGUI_ALifeRU_ec3f1bb22fe32b")) },
    },
    ["T6_JOB.soldier"] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_dad902b3ff52df") or getText("IGUI_ALifeRU_dad902b3ff52df")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_5cf10fb04b6b8b") or getText("IGUI_ALifeRU_5cf10fb04b6b8b")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_6464997cbb3e04") or getText("IGUI_ALifeRU_6464997cbb3e04")) },
        mil = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_bbde954bec6a0b") or getText("IGUI_ALifeRU_bbde954bec6a0b")) },
    },
    ["T6_JOB.crook"] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_08186b77390c5d") or getText("IGUI_ALifeRU_08186b77390c5d")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_36bba688f1eebc") or getText("IGUI_ALifeRU_36bba688f1eebc")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_460c05e2de82c0") or getText("IGUI_ALifeRU_460c05e2de82c0")) },
        raid = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_d45f36835da816") or getText("IGUI_ALifeRU_d45f36835da816")) },
    },
    ["T6_JOB.survivor"] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_9b5a5245cb9fc4") or getText("IGUI_ALifeRU_9b5a5245cb9fc4")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a390906ed9afcd") or getText("IGUI_ALifeRU_a390906ed9afcd")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a8d33b4df5bbff") or getText("IGUI_ALifeRU_a8d33b4df5bbff")) },
    },
    ["T6_JOB.laborer"] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_910a4f6a1a8880") or getText("IGUI_ALifeRU_910a4f6a1a8880")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_afacbadf6f9bbe") or getText("IGUI_ALifeRU_afacbadf6f9bbe")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_d89290677fb629") or getText("IGUI_ALifeRU_d89290677fb629")) },
    },

    ["T6_NEED.medic"] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_755e2acc9e08f6") or getText("IGUI_ALifeRU_755e2acc9e08f6")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_887d189c840556") or getText("IGUI_ALifeRU_887d189c840556")) },
    },
    ["T6_NEED.clergy"] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f6d9b3975deb49") or getText("IGUI_ALifeRU_f6d9b3975deb49")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_d3908876483635") or getText("IGUI_ALifeRU_d3908876483635")) },
    },
    ["T6_NEED.firefighter"] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_0009bb47f2377a") or getText("IGUI_ALifeRU_0009bb47f2377a")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ae7f4ca6ec7d87") or getText("IGUI_ALifeRU_ae7f4ca6ec7d87")) },
    },
    ["T6_NEED.mechanic"] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_734afe5c06355b") or getText("IGUI_ALifeRU_734afe5c06355b")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_bc5dfb6dc9993f") or getText("IGUI_ALifeRU_bc5dfb6dc9993f")) },
    },
    ["T6_NEED.builder"] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_23655192e64e24") or getText("IGUI_ALifeRU_23655192e64e24")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ced3b3820fa6ff") or getText("IGUI_ALifeRU_ced3b3820fa6ff")) },
    },
    ["T6_NEED.farmer"] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_0aba2097dba3cc") or getText("IGUI_ALifeRU_0aba2097dba3cc")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_21ae7d6669a6b5") or getText("IGUI_ALifeRU_21ae7d6669a6b5")) },
    },
    ["T6_NEED.police"] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_e5229227c35574") or getText("IGUI_ALifeRU_e5229227c35574")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_bf8ac13316ba59") or getText("IGUI_ALifeRU_bf8ac13316ba59")) },
    },
    ["T6_NEED.soldier"] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4f6c1aafe7ec9e") or getText("IGUI_ALifeRU_4f6c1aafe7ec9e")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_8ae19bf6c5036e") or getText("IGUI_ALifeRU_8ae19bf6c5036e")) },
    },
    ["T6_NEED.crook"] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_909ecaf760592b") or getText("IGUI_ALifeRU_909ecaf760592b")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_435ca317ae0741") or getText("IGUI_ALifeRU_435ca317ae0741")) },
    },
    ["T6_NEED.survivor"] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_468d6fa8237f26") or getText("IGUI_ALifeRU_468d6fa8237f26")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_5e6c5495c26314") or getText("IGUI_ALifeRU_5e6c5495c26314")) },
    },
    ["T6_NEED.laborer"] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_0a3cd978489689") or getText("IGUI_ALifeRU_0a3cd978489689")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_9d963ce0ee8ad8") or getText("IGUI_ALifeRU_9d963ce0ee8ad8")) },
    },

    ["T6_TRADE.have"] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_225764852e46bd") or getText("IGUI_ALifeRU_225764852e46bd")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_8324be22fc0c58") or getText("IGUI_ALifeRU_8324be22fc0c58")) },
        civ = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_7ba3a22316e3e0") or getText("IGUI_ALifeRU_7ba3a22316e3e0")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b17c8687f3681e") or getText("IGUI_ALifeRU_b17c8687f3681e")) },
        work = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c08c53a32ef9c2") or getText("IGUI_ALifeRU_c08c53a32ef9c2")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_e20c1ea691658b") or getText("IGUI_ALifeRU_e20c1ea691658b")) },
        rescue = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_90ff46eac23d89") or getText("IGUI_ALifeRU_90ff46eac23d89")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_9bebf7fc97dc01") or getText("IGUI_ALifeRU_9bebf7fc97dc01")) },
        law = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_2988c970b45dd7") or getText("IGUI_ALifeRU_2988c970b45dd7")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_71d93beb346889") or getText("IGUI_ALifeRU_71d93beb346889")) },
        mil = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_d1a4ac2efe3280") or getText("IGUI_ALifeRU_d1a4ac2efe3280")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_d04b0284077372") or getText("IGUI_ALifeRU_d04b0284077372")) },
        out = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_fbad691ba6587a") or getText("IGUI_ALifeRU_fbad691ba6587a")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_50ebd7a7175791") or getText("IGUI_ALifeRU_50ebd7a7175791")) },
        raid = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_5fe006826b4514") or getText("IGUI_ALifeRU_5fe006826b4514")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_480099f817e1be") or getText("IGUI_ALifeRU_480099f817e1be")) },
    },
    ["T6_TRADE.none"] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_568c272f398945") or getText("IGUI_ALifeRU_568c272f398945")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_3decce0aff34be") or getText("IGUI_ALifeRU_3decce0aff34be")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c7ecb192fde73f") or getText("IGUI_ALifeRU_c7ecb192fde73f")) },
    },
    ["T6_TRADE.cold"] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_e869fa6dc8f88e") or getText("IGUI_ALifeRU_e869fa6dc8f88e")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_2edee2921dedb4") or getText("IGUI_ALifeRU_2edee2921dedb4")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_d861c8834eae3d") or getText("IGUI_ALifeRU_d861c8834eae3d")) },
    },

    ["T6_AROUND.town"] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_6052e6a7c31415") or getText("IGUI_ALifeRU_6052e6a7c31415")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_9a962b69041815") or getText("IGUI_ALifeRU_9a962b69041815")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c80a53b43a3075") or getText("IGUI_ALifeRU_c80a53b43a3075")) },
    },
    ["T6_AROUND.plain"] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_662ba8c4d539f4") or getText("IGUI_ALifeRU_662ba8c4d539f4")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ac098a4e97c825") or getText("IGUI_ALifeRU_ac098a4e97c825")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_52a3c77217e39d") or getText("IGUI_ALifeRU_52a3c77217e39d")) },
        law = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_6166dea2e87ac3") or getText("IGUI_ALifeRU_6166dea2e87ac3")) },
        mil = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4432626c06f976") or getText("IGUI_ALifeRU_4432626c06f976")) },
        out = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_5af96875886a47") or getText("IGUI_ALifeRU_5af96875886a47")) },
        raid = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_87dfbd3d76c450") or getText("IGUI_ALifeRU_87dfbd3d76c450")) },
    },

    ["T6_FU.home_way"] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_d682bfda86f7a5") or getText("IGUI_ALifeRU_d682bfda86f7a5")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_91661e63dd1da9") or getText("IGUI_ALifeRU_91661e63dd1da9")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_7a5335ffae69b9") or getText("IGUI_ALifeRU_7a5335ffae69b9")) },
    },
    ["T6_FU.home_visit.ok"] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_6254a289ae2b75") or getText("IGUI_ALifeRU_6254a289ae2b75")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_67fb6685cabc5d") or getText("IGUI_ALifeRU_67fb6685cabc5d")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_761a0ba668dd1c") or getText("IGUI_ALifeRU_761a0ba668dd1c")) },
        law = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_8b0bb7e37527e2") or getText("IGUI_ALifeRU_8b0bb7e37527e2")) },
        mil = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_18011bcf52b45c") or getText("IGUI_ALifeRU_18011bcf52b45c")) },
        out = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f0c3659ec4fbab") or getText("IGUI_ALifeRU_f0c3659ec4fbab")) },
        raid = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_3d7f97e84386b0") or getText("IGUI_ALifeRU_3d7f97e84386b0")) },
    },
    ["T6_FU.danger_where.hit"] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b07b8726d022c8") or getText("IGUI_ALifeRU_b07b8726d022c8")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_65a430edc656a0") or getText("IGUI_ALifeRU_65a430edc656a0")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_db53f05a3d3d1b") or getText("IGUI_ALifeRU_db53f05a3d3d1b")) },
    },
    ["T6_FU.danger_where.none"] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a322f43bb84f37") or getText("IGUI_ALifeRU_a322f43bb84f37")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_5fb63d1ea96fc6") or getText("IGUI_ALifeRU_5fb63d1ea96fc6")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_8d4f8ec9d92699") or getText("IGUI_ALifeRU_8d4f8ec9d92699")) },
    },
    [(getTextOrNull and getTextOrNull("IGUI_ALifeRU_e3592bccc579aa") or getText("IGUI_ALifeRU_e3592bccc579aa"))] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_eb2e65c4e12926") or getText("IGUI_ALifeRU_eb2e65c4e12926")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_1a5fe24fc07210") or getText("IGUI_ALifeRU_1a5fe24fc07210")) },
    },
    [(getTextOrNull and getTextOrNull("IGUI_ALifeRU_f0d38753ab64d7") or getText("IGUI_ALifeRU_f0d38753ab64d7"))] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_261fd3a8d0f73a") or getText("IGUI_ALifeRU_261fd3a8d0f73a")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c715916d5cd231") or getText("IGUI_ALifeRU_c715916d5cd231")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_cb101bcecb4046") or getText("IGUI_ALifeRU_cb101bcecb4046")) },
    },
    [(getTextOrNull and getTextOrNull("IGUI_ALifeRU_04f56adb9a6ccb") or getText("IGUI_ALifeRU_04f56adb9a6ccb"))] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_291cda4611eb76") or getText("IGUI_ALifeRU_291cda4611eb76")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_12968fd80f146c") or getText("IGUI_ALifeRU_12968fd80f146c")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_761dcc6038d674") or getText("IGUI_ALifeRU_761dcc6038d674")) },
    },
    [(getTextOrNull and getTextOrNull("IGUI_ALifeRU_ad5f97f9c5bc7b") or getText("IGUI_ALifeRU_ad5f97f9c5bc7b"))] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_7015083adf32ca") or getText("IGUI_ALifeRU_7015083adf32ca")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_9e159ede1456a1") or getText("IGUI_ALifeRU_9e159ede1456a1")) },
        civ = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_351881131774d0") or getText("IGUI_ALifeRU_351881131774d0")) },
        work = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b7eaa23c2fb52d") or getText("IGUI_ALifeRU_b7eaa23c2fb52d")) },
        rescue = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4f7f144ad5e723") or getText("IGUI_ALifeRU_4f7f144ad5e723")) },
        law = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_73b2f9c794f18f") or getText("IGUI_ALifeRU_73b2f9c794f18f")) },
        mil = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_cadba53ce9c679") or getText("IGUI_ALifeRU_cadba53ce9c679")) },
        out = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_da76a36a15356d") or getText("IGUI_ALifeRU_da76a36a15356d")) },
        raid = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f32a6dfdf01373") or getText("IGUI_ALifeRU_f32a6dfdf01373")) },
    },
    [(getTextOrNull and getTextOrNull("IGUI_ALifeRU_99fbe0835be6ec") or getText("IGUI_ALifeRU_99fbe0835be6ec"))] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_2139bd71865cca") or getText("IGUI_ALifeRU_2139bd71865cca")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_739b6c4fefe143") or getText("IGUI_ALifeRU_739b6c4fefe143")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_cb24b031b23f2a") or getText("IGUI_ALifeRU_cb24b031b23f2a")) },
    },
    [(getTextOrNull and getTextOrNull("IGUI_ALifeRU_e62ea895cc6b20") or getText("IGUI_ALifeRU_e62ea895cc6b20"))] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_481110faba9f27") or getText("IGUI_ALifeRU_481110faba9f27")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4a7918f0af8363") or getText("IGUI_ALifeRU_4a7918f0af8363")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_91ab0396dcd376") or getText("IGUI_ALifeRU_91ab0396dcd376")) },
    },
    [(getTextOrNull and getTextOrNull("IGUI_ALifeRU_ae47f46fb65142") or getText("IGUI_ALifeRU_ae47f46fb65142"))] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_3f1466c47f6397") or getText("IGUI_ALifeRU_3f1466c47f6397")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_49c1700dfa2f3b") or getText("IGUI_ALifeRU_49c1700dfa2f3b")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_80dd46f564e384") or getText("IGUI_ALifeRU_80dd46f564e384")) },
        civ = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f70fe33725f2b9") or getText("IGUI_ALifeRU_f70fe33725f2b9")) },
        law = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_eec4e5660e9ef8") or getText("IGUI_ALifeRU_eec4e5660e9ef8")) },
        mil = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_833978661e214c") or getText("IGUI_ALifeRU_833978661e214c")) },
        out = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b1886a1db4e0fe") or getText("IGUI_ALifeRU_b1886a1db4e0fe")) },
        raid = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_9ad51ec0ec0040") or getText("IGUI_ALifeRU_9ad51ec0ec0040")) },
    },
    ["T6_FU.around_avoid"] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_2fd8cf4312b446") or getText("IGUI_ALifeRU_2fd8cf4312b446")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f45a4d03b954b1") or getText("IGUI_ALifeRU_f45a4d03b954b1")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a5b6ce6d576e4e") or getText("IGUI_ALifeRU_a5b6ce6d576e4e")) },
        civ = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_dfe66d3b87d48b") or getText("IGUI_ALifeRU_dfe66d3b87d48b")) },
        law = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_e945b548514a42") or getText("IGUI_ALifeRU_e945b548514a42")) },
        mil = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_35edb315264baf") or getText("IGUI_ALifeRU_35edb315264baf")) },
        out = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_adbcd8a8930c9c") or getText("IGUI_ALifeRU_adbcd8a8930c9c")) },
        raid = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_1b12ba0d911ac6") or getText("IGUI_ALifeRU_1b12ba0d911ac6")) },
    },
    ["T6_FU.job_why"] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_9329a11d217f86") or getText("IGUI_ALifeRU_9329a11d217f86")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_3d5e623fb89411") or getText("IGUI_ALifeRU_3d5e623fb89411")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a1dedb6334b129") or getText("IGUI_ALifeRU_a1dedb6334b129")) },
        civ = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_2ce83554eca12a") or getText("IGUI_ALifeRU_2ce83554eca12a")) },
        law = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_30f978639229b1") or getText("IGUI_ALifeRU_30f978639229b1")) },
        mil = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_626055f7ec857d") or getText("IGUI_ALifeRU_626055f7ec857d")) },
        out = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_7e565899e7811e") or getText("IGUI_ALifeRU_7e565899e7811e")) },
        raid = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_40cb7b667c90de") or getText("IGUI_ALifeRU_40cb7b667c90de")) },
    },
}

return L
