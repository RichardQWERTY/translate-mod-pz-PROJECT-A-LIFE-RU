require "ProjectALife/Talk/ALifeFactionTalkLines"

ProjectALife = ProjectALife or {}

local Lines = ProjectALife.FactionTalkLines
local Extra = {}
ProjectALife.TalkRowLines = Extra

Extra.sets = {
    [(getTextOrNull and getTextOrNull("IGUI_ALifeRU_bd9cb989b22bc2") or getText("IGUI_ALifeRU_bd9cb989b22bc2"))] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_51a18db08fac1f") or getText("IGUI_ALifeRU_51a18db08fac1f")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ade7dac406f6f6") or getText("IGUI_ALifeRU_ade7dac406f6f6")) },
        out = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_fb9519c1157f15") or getText("IGUI_ALifeRU_fb9519c1157f15")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a330b1af13a14f") or getText("IGUI_ALifeRU_a330b1af13a14f")) },
        raid = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_1f0b28b7b6ceb5") or getText("IGUI_ALifeRU_1f0b28b7b6ceb5")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ef036acdda6cbe") or getText("IGUI_ALifeRU_ef036acdda6cbe")) },
    },
    [(getTextOrNull and getTextOrNull("IGUI_ALifeRU_d9f3b3a88eafce") or getText("IGUI_ALifeRU_d9f3b3a88eafce"))] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_57f12dc2116391") or getText("IGUI_ALifeRU_57f12dc2116391")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_156fc2b1fe0c17") or getText("IGUI_ALifeRU_156fc2b1fe0c17")) },
    },
    [(getTextOrNull and getTextOrNull("IGUI_ALifeRU_d117c88c7960ea") or getText("IGUI_ALifeRU_d117c88c7960ea"))] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_89a5d1dba7dddb") or getText("IGUI_ALifeRU_89a5d1dba7dddb")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_3f3184b1f95110") or getText("IGUI_ALifeRU_3f3184b1f95110")) },
        out = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b1ab5cd03a0b85") or getText("IGUI_ALifeRU_b1ab5cd03a0b85")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_e27fdcfb416fb0") or getText("IGUI_ALifeRU_e27fdcfb416fb0")) },
        raid = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_68a39045c7ba84") or getText("IGUI_ALifeRU_68a39045c7ba84")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_8ca159dfc25eec") or getText("IGUI_ALifeRU_8ca159dfc25eec")) },
    },
    [(getTextOrNull and getTextOrNull("IGUI_ALifeRU_dfed8b3312da7b") or getText("IGUI_ALifeRU_dfed8b3312da7b"))] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_d8cb42a7467c83") or getText("IGUI_ALifeRU_d8cb42a7467c83")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_34cb9bc6af2c32") or getText("IGUI_ALifeRU_34cb9bc6af2c32")) },
    },
    [(getTextOrNull and getTextOrNull("IGUI_ALifeRU_99a58c96e42d25") or getText("IGUI_ALifeRU_99a58c96e42d25"))] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ac95db5b9dded3") or getText("IGUI_ALifeRU_ac95db5b9dded3")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f23ba09e01a7c7") or getText("IGUI_ALifeRU_f23ba09e01a7c7")) },
    },
    [(getTextOrNull and getTextOrNull("IGUI_ALifeRU_b6acc195014bf5") or getText("IGUI_ALifeRU_b6acc195014bf5"))] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_5b8ee32f24659a") or getText("IGUI_ALifeRU_5b8ee32f24659a")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_eb97ea3ce12627") or getText("IGUI_ALifeRU_eb97ea3ce12627")) },
        civ = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c2cb33e4cb2159") or getText("IGUI_ALifeRU_c2cb33e4cb2159")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_782d33a346b191") or getText("IGUI_ALifeRU_782d33a346b191")) },
        out = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_53ac6582a1d0bf") or getText("IGUI_ALifeRU_53ac6582a1d0bf")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_27644fce97c5fc") or getText("IGUI_ALifeRU_27644fce97c5fc")) },
        raid = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f19613fae9473e") or getText("IGUI_ALifeRU_f19613fae9473e")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a445683b36d4f1") or getText("IGUI_ALifeRU_a445683b36d4f1")) },
    },
    [(getTextOrNull and getTextOrNull("IGUI_ALifeRU_0c00563b3f638d") or getText("IGUI_ALifeRU_0c00563b3f638d"))] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_cb788bf16e7179") or getText("IGUI_ALifeRU_cb788bf16e7179")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_d2f5a5d58ab9d9") or getText("IGUI_ALifeRU_d2f5a5d58ab9d9")) },
        civ = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ac58e34091a1ae") or getText("IGUI_ALifeRU_ac58e34091a1ae")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_547d9aff007f6a") or getText("IGUI_ALifeRU_547d9aff007f6a")) },
        out = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_8b39ca3c3eca53") or getText("IGUI_ALifeRU_8b39ca3c3eca53")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_9f5840babf1fcb") or getText("IGUI_ALifeRU_9f5840babf1fcb")) },
        raid = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_1509cc4c577db9") or getText("IGUI_ALifeRU_1509cc4c577db9")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4b778f8b9b38f3") or getText("IGUI_ALifeRU_4b778f8b9b38f3")) },
    },
    [(getTextOrNull and getTextOrNull("IGUI_ALifeRU_bce89ed8e0f84e") or getText("IGUI_ALifeRU_bce89ed8e0f84e"))] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_55cdba7f51e6b6") or getText("IGUI_ALifeRU_55cdba7f51e6b6")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_db425cbe7d85b3") or getText("IGUI_ALifeRU_db425cbe7d85b3")) },
        civ = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_50ddc996a38ba4") or getText("IGUI_ALifeRU_50ddc996a38ba4")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_802a8d09b12edc") or getText("IGUI_ALifeRU_802a8d09b12edc")) },
        out = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a994ddee5d75ff") or getText("IGUI_ALifeRU_a994ddee5d75ff")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4457b80e1f69a3") or getText("IGUI_ALifeRU_4457b80e1f69a3")) },
        raid = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_79cffcbb8fb1ca") or getText("IGUI_ALifeRU_79cffcbb8fb1ca")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_9a92afa70fbec6") or getText("IGUI_ALifeRU_9a92afa70fbec6")) },
    },
    [(getTextOrNull and getTextOrNull("IGUI_ALifeRU_8282b686490fd7") or getText("IGUI_ALifeRU_8282b686490fd7"))] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ee2b46f48c2ad6") or getText("IGUI_ALifeRU_ee2b46f48c2ad6")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_1bf499aae688ed") or getText("IGUI_ALifeRU_1bf499aae688ed")) },
    },
    [(getTextOrNull and getTextOrNull("IGUI_ALifeRU_46fa57b2e5f249") or getText("IGUI_ALifeRU_46fa57b2e5f249"))] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4a80951c696d2b") or getText("IGUI_ALifeRU_4a80951c696d2b")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_3994a92dabacdc") or getText("IGUI_ALifeRU_3994a92dabacdc")) },
        civ = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_6279d08c47b395") or getText("IGUI_ALifeRU_6279d08c47b395")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b39ceaa1335cae") or getText("IGUI_ALifeRU_b39ceaa1335cae")) },
        out = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_5cb6e3b2bb10ca") or getText("IGUI_ALifeRU_5cb6e3b2bb10ca")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b7a9f5968c72a3") or getText("IGUI_ALifeRU_b7a9f5968c72a3")) },
        raid = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_3ef3df8bd45bef") or getText("IGUI_ALifeRU_3ef3df8bd45bef")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_dbd3498c2043bd") or getText("IGUI_ALifeRU_dbd3498c2043bd")) },
    },
    [(getTextOrNull and getTextOrNull("IGUI_ALifeRU_9062bf757ef884") or getText("IGUI_ALifeRU_9062bf757ef884"))] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_1c78cb6b8b25ea") or getText("IGUI_ALifeRU_1c78cb6b8b25ea")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_2b953ca19c3c4f") or getText("IGUI_ALifeRU_2b953ca19c3c4f")) },
        civ = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_e4d2af714995ae") or getText("IGUI_ALifeRU_e4d2af714995ae")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4063a5f26e409b") or getText("IGUI_ALifeRU_4063a5f26e409b")) },
        out = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_debf11f9d31bd2") or getText("IGUI_ALifeRU_debf11f9d31bd2")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_d6590ab2184e55") or getText("IGUI_ALifeRU_d6590ab2184e55")) },
        raid = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_d620a5a856a70f") or getText("IGUI_ALifeRU_d620a5a856a70f")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_60433ae4b20c61") or getText("IGUI_ALifeRU_60433ae4b20c61")) },
    },
    ["T2_CAR_JUMP.no"] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_9db6fa51373434") or getText("IGUI_ALifeRU_9db6fa51373434")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_815c0b8aca3eda") or getText("IGUI_ALifeRU_815c0b8aca3eda")) },
    },
    [(getTextOrNull and getTextOrNull("IGUI_ALifeRU_e87b40080f4cfc") or getText("IGUI_ALifeRU_e87b40080f4cfc"))] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_09425784cf4645") or getText("IGUI_ALifeRU_09425784cf4645")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_26fff36b32e32f") or getText("IGUI_ALifeRU_26fff36b32e32f")) },
        civ = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_8e2b2230dfca59") or getText("IGUI_ALifeRU_8e2b2230dfca59")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_8e8a528af609d7") or getText("IGUI_ALifeRU_8e8a528af609d7")) },
        out = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_60b37afb9743d3") or getText("IGUI_ALifeRU_60b37afb9743d3")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c868026ff7a4ef") or getText("IGUI_ALifeRU_c868026ff7a4ef")) },
        raid = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_85694f12a6d31c") or getText("IGUI_ALifeRU_85694f12a6d31c")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f24f8c4175fa12") or getText("IGUI_ALifeRU_f24f8c4175fa12")) },
    },
    ["T2_CAR_REPAIR.no"] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_53b7e62754f758") or getText("IGUI_ALifeRU_53b7e62754f758")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4b5a040458bf55") or getText("IGUI_ALifeRU_4b5a040458bf55")) },
    },
    ["T2_RADIO_MET.ok"] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_585b9cd6961365") or getText("IGUI_ALifeRU_585b9cd6961365")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_43fe3da3106cc6") or getText("IGUI_ALifeRU_43fe3da3106cc6")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_d62270db9c198d") or getText("IGUI_ALifeRU_d62270db9c198d")) },
        civ = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c2cddf57b13ec3") or getText("IGUI_ALifeRU_c2cddf57b13ec3")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_7ba389686c7aa4") or getText("IGUI_ALifeRU_7ba389686c7aa4")) },
        out = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_23039d1975a479") or getText("IGUI_ALifeRU_23039d1975a479")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_fcd8372876fb35") or getText("IGUI_ALifeRU_fcd8372876fb35")) },
        raid = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_8fbb350b21d5b1") or getText("IGUI_ALifeRU_8fbb350b21d5b1")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_19459a8757166e") or getText("IGUI_ALifeRU_19459a8757166e")) },
    },
    ["T2_CAR_DIRECTIONS.ok"] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c91c964a07e70d") or getText("IGUI_ALifeRU_c91c964a07e70d")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_0d86024bba9e19") or getText("IGUI_ALifeRU_0d86024bba9e19")) },
        civ = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_cbbc5763da9931") or getText("IGUI_ALifeRU_cbbc5763da9931")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_fac75c8220f411") or getText("IGUI_ALifeRU_fac75c8220f411")) },
        out = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_92ed0d07267a37") or getText("IGUI_ALifeRU_92ed0d07267a37")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_aca5d5041d92c8") or getText("IGUI_ALifeRU_aca5d5041d92c8")) },
        raid = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_357afc4e823c79") or getText("IGUI_ALifeRU_357afc4e823c79")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_42a1e5e06cc5c3") or getText("IGUI_ALifeRU_42a1e5e06cc5c3")) },
    },
    ["T2_CAR_TRADE.ok"] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_6c7bf63181cb78") or getText("IGUI_ALifeRU_6c7bf63181cb78")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_6f2e1b7dc24f5d") or getText("IGUI_ALifeRU_6f2e1b7dc24f5d")) },
        civ = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_9fd70481d178ed") or getText("IGUI_ALifeRU_9fd70481d178ed")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_d1ae5a16452b6d") or getText("IGUI_ALifeRU_d1ae5a16452b6d")) },
        out = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c643e34255451a") or getText("IGUI_ALifeRU_c643e34255451a")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_766644fececc87") or getText("IGUI_ALifeRU_766644fececc87")) },
        raid = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_adbde914ba1cfc") or getText("IGUI_ALifeRU_adbde914ba1cfc")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4bbc66af940b6d") or getText("IGUI_ALifeRU_4bbc66af940b6d")) },
    },
    ["T2_CAR_TRADE.no"] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_943d2e81017824") or getText("IGUI_ALifeRU_943d2e81017824")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_316010ee6e7701") or getText("IGUI_ALifeRU_316010ee6e7701")) },
    },
    ["T2_TASK_OFFER.man_building"] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_79f5d1514623ad") or getText("IGUI_ALifeRU_79f5d1514623ad")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_364f664590ede6") or getText("IGUI_ALifeRU_364f664590ede6")) },
        civ = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_93d5e6444a88ee") or getText("IGUI_ALifeRU_93d5e6444a88ee")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f4437bdcb2c62d") or getText("IGUI_ALifeRU_f4437bdcb2c62d")) },
        out = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f303bc4951d6f8") or getText("IGUI_ALifeRU_f303bc4951d6f8")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_1cc27190d5f4ba") or getText("IGUI_ALifeRU_1cc27190d5f4ba")) },
        raid = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_46dd97a1e34eb9") or getText("IGUI_ALifeRU_46dd97a1e34eb9")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4a1604e061f6e0") or getText("IGUI_ALifeRU_4a1604e061f6e0")) },
    },
    ["T2_TASK_OFFER.lookout"] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_1af9dcf80bc395") or getText("IGUI_ALifeRU_1af9dcf80bc395")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_2d41629f0ac817") or getText("IGUI_ALifeRU_2d41629f0ac817")) },
        civ = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_02aa7237475a9b") or getText("IGUI_ALifeRU_02aa7237475a9b")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f5301a09acd470") or getText("IGUI_ALifeRU_f5301a09acd470")) },
        out = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_dcd9bd09ec96f1") or getText("IGUI_ALifeRU_dcd9bd09ec96f1")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_1f973d2d4a68cb") or getText("IGUI_ALifeRU_1f973d2d4a68cb")) },
        raid = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_bb355c34776881") or getText("IGUI_ALifeRU_bb355c34776881")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_845e422712d781") or getText("IGUI_ALifeRU_845e422712d781")) },
    },
    ["T2_TASK_OFFER.link"] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_97a1de6879147a") or getText("IGUI_ALifeRU_97a1de6879147a")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_99ebadaee5d88d") or getText("IGUI_ALifeRU_99ebadaee5d88d")) },
        civ = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_75acf129626a25") or getText("IGUI_ALifeRU_75acf129626a25")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_90c9f038705919") or getText("IGUI_ALifeRU_90c9f038705919")) },
        out = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_1b313c48ad69a5") or getText("IGUI_ALifeRU_1b313c48ad69a5")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_3f7204d9c9d520") or getText("IGUI_ALifeRU_3f7204d9c9d520")) },
        raid = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_5712ddaba4fecd") or getText("IGUI_ALifeRU_5712ddaba4fecd")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_883365e923c030") or getText("IGUI_ALifeRU_883365e923c030")) },
    },
    ["T2_TASK_OFFER.have"] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_949b8793dd253e") or getText("IGUI_ALifeRU_949b8793dd253e")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c15c574e1137b1") or getText("IGUI_ALifeRU_c15c574e1137b1")) },
    },
    ["T2_TASK_OFFER.none"] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_649d8e569edd3f") or getText("IGUI_ALifeRU_649d8e569edd3f")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_e412678e733a9f") or getText("IGUI_ALifeRU_e412678e733a9f")) },
        out = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_69daa1f55e6f19") or getText("IGUI_ALifeRU_69daa1f55e6f19")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_22b5dc17e1e3c9") or getText("IGUI_ALifeRU_22b5dc17e1e3c9")) },
        raid = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_bf72f89ca4be93") or getText("IGUI_ALifeRU_bf72f89ca4be93")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_99768fcd7c07e7") or getText("IGUI_ALifeRU_99768fcd7c07e7")) },
    },
    ["T2_TASK_OFFER.none.low"] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_024d4434e3faa0") or getText("IGUI_ALifeRU_024d4434e3faa0")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_20dfbb102a7518") or getText("IGUI_ALifeRU_20dfbb102a7518")) },
    },
    ["T2_TASK_DONE.ok"] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_1c41f3454fbfe7") or getText("IGUI_ALifeRU_1c41f3454fbfe7")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_1f2197cc6dd767") or getText("IGUI_ALifeRU_1f2197cc6dd767")) },
        out = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_eac490a29a68ce") or getText("IGUI_ALifeRU_eac490a29a68ce")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_7216d457fe1ddb") or getText("IGUI_ALifeRU_7216d457fe1ddb")) },
        raid = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_d8400b1a4d1e2d") or getText("IGUI_ALifeRU_d8400b1a4d1e2d")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a0aed1e1b37949") or getText("IGUI_ALifeRU_a0aed1e1b37949")) },
    },
    ["T2_ORD_CREW.ok"] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_df64e7343db105") or getText("IGUI_ALifeRU_df64e7343db105")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_894b4a6e1d6f2d") or getText("IGUI_ALifeRU_894b4a6e1d6f2d")) },
        out = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_75d9edd9763b9a") or getText("IGUI_ALifeRU_75d9edd9763b9a")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_de74dbd9063351") or getText("IGUI_ALifeRU_de74dbd9063351")) },
        raid = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ea4a0607e2bb66") or getText("IGUI_ALifeRU_ea4a0607e2bb66")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_e0665055449e3b") or getText("IGUI_ALifeRU_e0665055449e3b")) },
    },
    ["T2_ORD_CREW.no_post"] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_29ac3a3d07d2e2") or getText("IGUI_ALifeRU_29ac3a3d07d2e2")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_3da9aa6cd5fcbd") or getText("IGUI_ALifeRU_3da9aa6cd5fcbd")) },
    },
    ["T2_ORD_CREW.refuse"] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_3e44a7783be847") or getText("IGUI_ALifeRU_3e44a7783be847")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_40ae493c04f0fa") or getText("IGUI_ALifeRU_40ae493c04f0fa")) },
        out = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_9332c02703123c") or getText("IGUI_ALifeRU_9332c02703123c")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_0b7cb5ca533827") or getText("IGUI_ALifeRU_0b7cb5ca533827")) },
        raid = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_17f71720f81904") or getText("IGUI_ALifeRU_17f71720f81904")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_64e8a2cbae5045") or getText("IGUI_ALifeRU_64e8a2cbae5045")) },
    },
    ["T2_ORD_CREW.alone"] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c88903d0fa8657") or getText("IGUI_ALifeRU_c88903d0fa8657")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_64dd8d2bb4569d") or getText("IGUI_ALifeRU_64dd8d2bb4569d")) },
    },
}

function Extra.merge()
    for key, set in pairs(Extra.sets) do Lines.sets[key] = set end
end

Extra.merge()

return Extra
