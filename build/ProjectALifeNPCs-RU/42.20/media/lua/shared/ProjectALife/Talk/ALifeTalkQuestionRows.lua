require "ProjectALife/Talk/ALifeTalkIntents"

ProjectALife = ProjectALife or {}
local Intents = ProjectALife.TalkIntents
local Rows = {
    row = "npcask_more",
    base = { "NPC_ASKS_COPING", "NPC_ASKS_DESTINATION", "NPC_ASKS_ROAD" },
    events = { "NPC_ASKS_COPING", "NPC_ASKS_DESTINATION", "NPC_ASKS_ROAD", "NPC_ASKS_SLEEP", "NPC_ASKS_ORIGIN",
        "NPC_ASKS_EATING", "NPC_ASKS_SURVIVORS", "NPC_ASKS_BEFORE", "NPC_ASKS_COMPANY", "NPC_ASKS_TIME",
        "NPC_ASKS_HURT", "NPC_ASKS_FAMILY", "NPC_ASKS_PROTECTION" },
    answers = {
        { id = "NPC_ANSWER_COPING_GOOD", text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b3afb8ece45f56") or getText("IGUI_ALifeRU_b3afb8ece45f56")), ask = "NPC_ASKS_COPING", kind = true,
            variants = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b99f618d9983fd") or getText("IGUI_ALifeRU_b99f618d9983fd")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_9967a6b332f407") or getText("IGUI_ALifeRU_9967a6b332f407")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_499a4697b1979a") or getText("IGUI_ALifeRU_499a4697b1979a")) } },
        { id = "NPC_ANSWER_COPING_BAD", text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_1980658667dc0c") or getText("IGUI_ALifeRU_1980658667dc0c")), ask = "NPC_ASKS_COPING", kind = true,
            variants = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_49a39e40f1b7c5") or getText("IGUI_ALifeRU_49a39e40f1b7c5")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b5f7df51187fe3") or getText("IGUI_ALifeRU_b5f7df51187fe3")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_933a97368108f4") or getText("IGUI_ALifeRU_933a97368108f4")) } },
        { id = "NPC_ANSWER_COPING_PRIVATE", text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_2afaba8885a604") or getText("IGUI_ALifeRU_2afaba8885a604")), ask = "NPC_ASKS_COPING",
            variants = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_0a5c4c2b0feb86") or getText("IGUI_ALifeRU_0a5c4c2b0feb86")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_7350799293249e") or getText("IGUI_ALifeRU_7350799293249e")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f84fa9c60c19f8") or getText("IGUI_ALifeRU_f84fa9c60c19f8")) } },
        { id = "NPC_ANSWER_DESTINATION_HOME", text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c74b8a93a60bb9") or getText("IGUI_ALifeRU_c74b8a93a60bb9")), ask = "NPC_ASKS_DESTINATION",
            variants = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f3e1394b63d5ba") or getText("IGUI_ALifeRU_f3e1394b63d5ba")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b171a029db5000") or getText("IGUI_ALifeRU_b171a029db5000")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_465e719cafb527") or getText("IGUI_ALifeRU_465e719cafb527")) } },
        { id = "NPC_ANSWER_DESTINATION_SUPPLIES", text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_070724aa8b8a75") or getText("IGUI_ALifeRU_070724aa8b8a75")), ask = "NPC_ASKS_DESTINATION",
            variants = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a14292359432bd") or getText("IGUI_ALifeRU_a14292359432bd")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4cd42df07d0d1f") or getText("IGUI_ALifeRU_4cd42df07d0d1f")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_5a51ca4eb079f2") or getText("IGUI_ALifeRU_5a51ca4eb079f2")) } },
        { id = "NPC_ANSWER_DESTINATION_PRIVATE", text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_acc8b1b8376256") or getText("IGUI_ALifeRU_acc8b1b8376256")), ask = "NPC_ASKS_DESTINATION",
            variants = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_abd9273dd1796f") or getText("IGUI_ALifeRU_abd9273dd1796f")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ade918e804509d") or getText("IGUI_ALifeRU_ade918e804509d")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_7e048742c8d437") or getText("IGUI_ALifeRU_7e048742c8d437")) } },
        { id = "NPC_ANSWER_ROAD_CLEAR", text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_49a61fa5418993") or getText("IGUI_ALifeRU_49a61fa5418993")), ask = "NPC_ASKS_ROAD", kind = true,
            variants = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_32c019547072da") or getText("IGUI_ALifeRU_32c019547072da")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f3cdc4ecd35976") or getText("IGUI_ALifeRU_f3cdc4ecd35976")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a24a071306feb0") or getText("IGUI_ALifeRU_a24a071306feb0")) } },
        { id = "NPC_ANSWER_ROAD_DEAD", text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_1b7ad1544da8ab") or getText("IGUI_ALifeRU_1b7ad1544da8ab")), ask = "NPC_ASKS_ROAD", kind = true,
            variants = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_66cbfe547e38b9") or getText("IGUI_ALifeRU_66cbfe547e38b9")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_606d84dcf5bce3") or getText("IGUI_ALifeRU_606d84dcf5bce3")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_e76b5ffdbce7da") or getText("IGUI_ALifeRU_e76b5ffdbce7da")) } },
        { id = "NPC_ANSWER_ROAD_UNKNOWN", text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_842078e1644f23") or getText("IGUI_ALifeRU_842078e1644f23")), ask = "NPC_ASKS_ROAD",
            variants = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_67cdefad5f3fdc") or getText("IGUI_ALifeRU_67cdefad5f3fdc")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_256dbdfa187f2b") or getText("IGUI_ALifeRU_256dbdfa187f2b")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_01cbc2eaa16a3e") or getText("IGUI_ALifeRU_01cbc2eaa16a3e")) } },
        { id = "NPC_ANSWER_SLEEP_GOOD", text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_5e5ffd93c8b5e2") or getText("IGUI_ALifeRU_5e5ffd93c8b5e2")), ask = "NPC_ASKS_SLEEP", kind = true,
            variants = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ed813ed98d70ec") or getText("IGUI_ALifeRU_ed813ed98d70ec")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c24570fc803083") or getText("IGUI_ALifeRU_c24570fc803083")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_2cdc3a4d30edd3") or getText("IGUI_ALifeRU_2cdc3a4d30edd3")) } },
        { id = "NPC_ANSWER_SLEEP_BAD", text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_91f9c832f930e0") or getText("IGUI_ALifeRU_91f9c832f930e0")), ask = "NPC_ASKS_SLEEP", kind = true,
            variants = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_258141721fba05") or getText("IGUI_ALifeRU_258141721fba05")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_966cfe9574161f") or getText("IGUI_ALifeRU_966cfe9574161f")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b0bf58c02fcdce") or getText("IGUI_ALifeRU_b0bf58c02fcdce")) } },
        { id = "NPC_ANSWER_SLEEP_PRIVATE", text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_602495cbad5c9c") or getText("IGUI_ALifeRU_602495cbad5c9c")), ask = "NPC_ASKS_SLEEP",
            variants = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_835f45c80caadc") or getText("IGUI_ALifeRU_835f45c80caadc")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_df3aa80df5174b") or getText("IGUI_ALifeRU_df3aa80df5174b")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_bfd0ef82c38342") or getText("IGUI_ALifeRU_bfd0ef82c38342")) } },
        { id = "NPC_ANSWER_ORIGIN_NEAR", text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_2f06d7f9c0baec") or getText("IGUI_ALifeRU_2f06d7f9c0baec")), ask = "NPC_ASKS_ORIGIN", kind = true,
            variants = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ee050d77202983") or getText("IGUI_ALifeRU_ee050d77202983")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_cb4b823e7e4e13") or getText("IGUI_ALifeRU_cb4b823e7e4e13")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4b970e0e7cae3d") or getText("IGUI_ALifeRU_4b970e0e7cae3d")) } },
        { id = "NPC_ANSWER_ORIGIN_GONE", text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_9fa75540b0145d") or getText("IGUI_ALifeRU_9fa75540b0145d")), ask = "NPC_ASKS_ORIGIN", kind = true,
            variants = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_11227d5e12656a") or getText("IGUI_ALifeRU_11227d5e12656a")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_e3f8ab7d5c7b56") or getText("IGUI_ALifeRU_e3f8ab7d5c7b56")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_017dfc912d46a6") or getText("IGUI_ALifeRU_017dfc912d46a6")) } },
        { id = "NPC_ANSWER_ORIGIN_PRIVATE", text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_06e0df796224e7") or getText("IGUI_ALifeRU_06e0df796224e7")), ask = "NPC_ASKS_ORIGIN",
            variants = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b5aac2c6a6b41b") or getText("IGUI_ALifeRU_b5aac2c6a6b41b")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_868eb251b21055") or getText("IGUI_ALifeRU_868eb251b21055")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a562cc7e7ecfc9") or getText("IGUI_ALifeRU_a562cc7e7ecfc9")) } },
        { id = "NPC_ANSWER_EATING_OKAY", text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_44817e83ae366f") or getText("IGUI_ALifeRU_44817e83ae366f")), ask = "NPC_ASKS_EATING", kind = true,
            variants = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_d45d690317f17d") or getText("IGUI_ALifeRU_d45d690317f17d")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_8a26de88cfdd4f") or getText("IGUI_ALifeRU_8a26de88cfdd4f")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_70001a8cab8e23") or getText("IGUI_ALifeRU_70001a8cab8e23")) } },
        { id = "NPC_ANSWER_EATING_LEAN", text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_671673499cbe4c") or getText("IGUI_ALifeRU_671673499cbe4c")), ask = "NPC_ASKS_EATING", kind = true,
            variants = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_1de2b1f33028e8") or getText("IGUI_ALifeRU_1de2b1f33028e8")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_30353c476438fa") or getText("IGUI_ALifeRU_30353c476438fa")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_afa09d19536691") or getText("IGUI_ALifeRU_afa09d19536691")) } },
        { id = "NPC_ANSWER_EATING_PRIVATE", text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_02f36149c8d1d9") or getText("IGUI_ALifeRU_02f36149c8d1d9")), ask = "NPC_ASKS_EATING",
            variants = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_6c0006e4b3f7eb") or getText("IGUI_ALifeRU_6c0006e4b3f7eb")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_d9895da871e935") or getText("IGUI_ALifeRU_d9895da871e935")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_72154cbe8c9db4") or getText("IGUI_ALifeRU_72154cbe8c9db4")) } },
        { id = "NPC_ANSWER_SURVIVORS_SOME", text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_fcfcecb37eeaa5") or getText("IGUI_ALifeRU_fcfcecb37eeaa5")), ask = "NPC_ASKS_SURVIVORS", kind = true,
            variants = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_7cf1d63bd4cc67") or getText("IGUI_ALifeRU_7cf1d63bd4cc67")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_9f1c3324190ef9") or getText("IGUI_ALifeRU_9f1c3324190ef9")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_6459efa3ed4196") or getText("IGUI_ALifeRU_6459efa3ed4196")) } },
        { id = "NPC_ANSWER_SURVIVORS_NONE", text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_d7e33f6d31d6e8") or getText("IGUI_ALifeRU_d7e33f6d31d6e8")), ask = "NPC_ASKS_SURVIVORS", kind = true,
            variants = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_1ce10ae8e79111") or getText("IGUI_ALifeRU_1ce10ae8e79111")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_6912e998e9de6e") or getText("IGUI_ALifeRU_6912e998e9de6e")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a2bf8260d8f30c") or getText("IGUI_ALifeRU_a2bf8260d8f30c")) } },
        { id = "NPC_ANSWER_SURVIVORS_PRIVATE", text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_bea0e27905f394") or getText("IGUI_ALifeRU_bea0e27905f394")), ask = "NPC_ASKS_SURVIVORS",
            variants = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_d41fbc1dad355d") or getText("IGUI_ALifeRU_d41fbc1dad355d")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_96c21dc6e5e530") or getText("IGUI_ALifeRU_96c21dc6e5e530")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c60c3f0681125a") or getText("IGUI_ALifeRU_c60c3f0681125a")) } },
        { id = "NPC_ANSWER_BEFORE_WORK", text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a8084936dfc956") or getText("IGUI_ALifeRU_a8084936dfc956")), ask = "NPC_ASKS_BEFORE", kind = true,
            variants = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a1899b78a7c92d") or getText("IGUI_ALifeRU_a1899b78a7c92d")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4100233cc6ba70") or getText("IGUI_ALifeRU_4100233cc6ba70")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_26b10601880ea8") or getText("IGUI_ALifeRU_26b10601880ea8")) } },
        { id = "NPC_ANSWER_BEFORE_NOTHING", text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_01922d636a2678") or getText("IGUI_ALifeRU_01922d636a2678")), ask = "NPC_ASKS_BEFORE", kind = true,
            variants = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a5a497d3b8ce6d") or getText("IGUI_ALifeRU_a5a497d3b8ce6d")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_fe14475315031d") or getText("IGUI_ALifeRU_fe14475315031d")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b706d88c1d75c8") or getText("IGUI_ALifeRU_b706d88c1d75c8")) } },
        { id = "NPC_ANSWER_BEFORE_PRIVATE", text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_efdd813a12c848") or getText("IGUI_ALifeRU_efdd813a12c848")), ask = "NPC_ASKS_BEFORE",
            variants = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_fadbac6cfcc593") or getText("IGUI_ALifeRU_fadbac6cfcc593")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_5ee005f8b36838") or getText("IGUI_ALifeRU_5ee005f8b36838")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_10d1eb764d22d2") or getText("IGUI_ALifeRU_10d1eb764d22d2")) } },
        { id = "NPC_ANSWER_COMPANY_PEOPLE", text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f29b9f3a65a35d") or getText("IGUI_ALifeRU_f29b9f3a65a35d")), ask = "NPC_ASKS_COMPANY", kind = true,
            variants = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_95b3681a3db265") or getText("IGUI_ALifeRU_95b3681a3db265")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f47af7a46e25b8") or getText("IGUI_ALifeRU_f47af7a46e25b8")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_daabdefd5f2f63") or getText("IGUI_ALifeRU_daabdefd5f2f63")) } },
        { id = "NPC_ANSWER_COMPANY_ALONE", text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_fc2896f4955c0e") or getText("IGUI_ALifeRU_fc2896f4955c0e")), ask = "NPC_ASKS_COMPANY", kind = true,
            variants = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b53edf1e880f25") or getText("IGUI_ALifeRU_b53edf1e880f25")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a9b18f14f67fba") or getText("IGUI_ALifeRU_a9b18f14f67fba")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_3525bd964d15e4") or getText("IGUI_ALifeRU_3525bd964d15e4")) } },
        { id = "NPC_ANSWER_COMPANY_PRIVATE", text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_26fb83c41a96e0") or getText("IGUI_ALifeRU_26fb83c41a96e0")), ask = "NPC_ASKS_COMPANY",
            variants = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_da6efa1770759f") or getText("IGUI_ALifeRU_da6efa1770759f")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ada1ac616f64df") or getText("IGUI_ALifeRU_ada1ac616f64df")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_d5e244c15afc11") or getText("IGUI_ALifeRU_d5e244c15afc11")) } },
        { id = "NPC_ANSWER_TIME_START", text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_9953f9a497e75c") or getText("IGUI_ALifeRU_9953f9a497e75c")), ask = "NPC_ASKS_TIME", kind = true,
            variants = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_05e0607a431bc9") or getText("IGUI_ALifeRU_05e0607a431bc9")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_089f4e9ec93808") or getText("IGUI_ALifeRU_089f4e9ec93808")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_cbe3e5de956506") or getText("IGUI_ALifeRU_cbe3e5de956506")) } },
        { id = "NPC_ANSWER_TIME_LONG", text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_e68a0eeeb31dc7") or getText("IGUI_ALifeRU_e68a0eeeb31dc7")), ask = "NPC_ASKS_TIME", kind = true,
            variants = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_1c6585e4c5018f") or getText("IGUI_ALifeRU_1c6585e4c5018f")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_0ed06a5c4e1fac") or getText("IGUI_ALifeRU_0ed06a5c4e1fac")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_5b221aecb198cc") or getText("IGUI_ALifeRU_5b221aecb198cc")) } },
        { id = "NPC_ANSWER_TIME_PRIVATE", text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_2e3932db5f8cd1") or getText("IGUI_ALifeRU_2e3932db5f8cd1")), ask = "NPC_ASKS_TIME",
            variants = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_2108d36c0a6b98") or getText("IGUI_ALifeRU_2108d36c0a6b98")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4594492af61044") or getText("IGUI_ALifeRU_4594492af61044")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a8da6f7a6123da") or getText("IGUI_ALifeRU_a8da6f7a6123da")) } },
        { id = "NPC_ANSWER_HURT_FINE", text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_eae447eefc35cb") or getText("IGUI_ALifeRU_eae447eefc35cb")), ask = "NPC_ASKS_HURT", kind = true,
            variants = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_37c81420d3157e") or getText("IGUI_ALifeRU_37c81420d3157e")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_6053eeef61d8c0") or getText("IGUI_ALifeRU_6053eeef61d8c0")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_7797f6e47b99fd") or getText("IGUI_ALifeRU_7797f6e47b99fd")) } },
        { id = "NPC_ANSWER_HURT_SCRAPES", text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_42581e8b2c6cf3") or getText("IGUI_ALifeRU_42581e8b2c6cf3")), ask = "NPC_ASKS_HURT", kind = true,
            variants = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f62231fd5d6580") or getText("IGUI_ALifeRU_f62231fd5d6580")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b38a15a13724d9") or getText("IGUI_ALifeRU_b38a15a13724d9")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_deea4f28b4678c") or getText("IGUI_ALifeRU_deea4f28b4678c")) } },
        { id = "NPC_ANSWER_HURT_PRIVATE", text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4603e3a4b5f73a") or getText("IGUI_ALifeRU_4603e3a4b5f73a")), ask = "NPC_ASKS_HURT",
            variants = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_6df63921af9e87") or getText("IGUI_ALifeRU_6df63921af9e87")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_91dcfda67d01ff") or getText("IGUI_ALifeRU_91dcfda67d01ff")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ec8e95030448fc") or getText("IGUI_ALifeRU_ec8e95030448fc")) } },
        { id = "NPC_ANSWER_FAMILY_HOPE", text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ff2cba9c3faab5") or getText("IGUI_ALifeRU_ff2cba9c3faab5")), ask = "NPC_ASKS_FAMILY", kind = true,
            variants = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c68215d431e574") or getText("IGUI_ALifeRU_c68215d431e574")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a5f6053059554c") or getText("IGUI_ALifeRU_a5f6053059554c")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_aa6bca566b0614") or getText("IGUI_ALifeRU_aa6bca566b0614")) } },
        { id = "NPC_ANSWER_FAMILY_GONE", text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_7fbb23103d5126") or getText("IGUI_ALifeRU_7fbb23103d5126")), ask = "NPC_ASKS_FAMILY", kind = true,
            variants = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_314bd23e940ae9") or getText("IGUI_ALifeRU_314bd23e940ae9")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4b66f4a776cf90") or getText("IGUI_ALifeRU_4b66f4a776cf90")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b147a2dd2677a0") or getText("IGUI_ALifeRU_b147a2dd2677a0")) } },
        { id = "NPC_ANSWER_FAMILY_PRIVATE", text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_28746e94bcc4ad") or getText("IGUI_ALifeRU_28746e94bcc4ad")), ask = "NPC_ASKS_FAMILY",
            variants = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_649d1c069de99b") or getText("IGUI_ALifeRU_649d1c069de99b")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f16ca0bae3db37") or getText("IGUI_ALifeRU_f16ca0bae3db37")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_311d1c90fae368") or getText("IGUI_ALifeRU_311d1c90fae368")) } },
        { id = "NPC_ANSWER_PROTECTION_ENOUGH", text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_382abbebc09371") or getText("IGUI_ALifeRU_382abbebc09371")), ask = "NPC_ASKS_PROTECTION", kind = true,
            variants = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_aeeca87485519a") or getText("IGUI_ALifeRU_aeeca87485519a")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_00d533198fd5e8") or getText("IGUI_ALifeRU_00d533198fd5e8")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_21514dbfcf4118") or getText("IGUI_ALifeRU_21514dbfcf4118")) } },
        { id = "NPC_ANSWER_PROTECTION_LITTLE", text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c86d991754fd95") or getText("IGUI_ALifeRU_c86d991754fd95")), ask = "NPC_ASKS_PROTECTION", kind = true,
            variants = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_67bdf6d2619047") or getText("IGUI_ALifeRU_67bdf6d2619047")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_502205a6cefc0e") or getText("IGUI_ALifeRU_502205a6cefc0e")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f4121482ddfb17") or getText("IGUI_ALifeRU_f4121482ddfb17")) } },
        { id = "NPC_ANSWER_PROTECTION_PRIVATE", text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f9b7fdd26db497") or getText("IGUI_ALifeRU_f9b7fdd26db497")), ask = "NPC_ASKS_PROTECTION",
            variants = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_36a19cad52569c") or getText("IGUI_ALifeRU_36a19cad52569c")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_9a0446ecf59d58") or getText("IGUI_ALifeRU_9a0446ecf59d58")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_236e15f8a4861c") or getText("IGUI_ALifeRU_236e15f8a4861c")) } },
    },
    open = {
        YES = { variants = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_2de621106a0fca") or getText("IGUI_ALifeRU_2de621106a0fca")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a2f92f403fb8ab") or getText("IGUI_ALifeRU_a2f92f403fb8ab")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4cb1edffd2bab5") or getText("IGUI_ALifeRU_4cb1edffd2bab5")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4bbd5cb480096f") or getText("IGUI_ALifeRU_4bbd5cb480096f")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f95f3108c8f3f8") or getText("IGUI_ALifeRU_f95f3108c8f3f8")) } },
        NO = { variants = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4da44eed8121d6") or getText("IGUI_ALifeRU_4da44eed8121d6")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_924d1361599980") or getText("IGUI_ALifeRU_924d1361599980")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_47a3570743316c") or getText("IGUI_ALifeRU_47a3570743316c")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_0942b53f649093") or getText("IGUI_ALifeRU_0942b53f649093")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_dfce36c54b28ef") or getText("IGUI_ALifeRU_dfce36c54b28ef")) } },
    },
}
ProjectALife.TalkQuestionRows = Rows

function Rows.more()
    local experiments = ProjectALife.Experiments
    return experiments ~= nil and type(experiments.enabled) == "function" and experiments.enabled(Rows.row) == true
end

function Rows.active()
    if Rows.more() then return Rows.events end
    return Rows.base
end

function Rows.mark(context)
    if not Rows.more() then return context end
    local facts = {}
    for key, value in pairs(type(context.facts) == "table" and context.facts or {}) do facts[key] = value end
    facts.npcask_more = true
    context.facts = facts
    return context
end

function Intents.pendingLabel(choice, pending, turn)
    if type(choice) ~= "table" or type(pending) ~= "string" or not Rows.more() then return nil end
    local list = nil
    if pending == "NPC_OPEN" then
        local open = Rows.open[choice.id]
        if open ~= nil then list = open.variants end
    elseif type(choice.answerTo) == "table" and choice.answerTo[pending] == true then
        list = choice.labels
    end
    if type(list) ~= "table" or #list == 0 then return nil end
    return list[(math.floor(math.max(0, tonumber(turn) or 0)) % #list) + 1]
end

for _, event in ipairs(Rows.events) do Intents.exclusiveAnswers[event] = true end
for _, row in ipairs(Rows.answers) do
    Intents.addChoice({ id = row.id, text = row.text, words = row.text, answer = true,
        answerTo = { [row.ask] = true }, npcAnswer = true, kind = row.kind, labels = row.variants })
end
return Rows
