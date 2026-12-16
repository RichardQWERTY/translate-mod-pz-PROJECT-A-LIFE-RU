require "ProjectALife/Core/ALifeExperiments"
require "ProjectALife/Talk/ALifeFactionTalkData"
require "ProjectALife/Talk/ALifeFactionTalkLines"
require "ProjectALife/Talk/ALifeDialogueGuard"
require "ProjectALife/Talk/ALifeDialogueTrees"

ProjectALife = ProjectALife or {}

local Sit = { option = "dialogue_situation_questions", maxShown = 2, cacheMs = 1500, nightFrom = 21, nightTo = 5, hurtBelow = 85 }
ProjectALife.TalkSituation = Sit

Sit.rows = {
    { id = "F3_HURT_SELF", text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f490c9d8e33b01") or getText("IGUI_ALifeRU_f490c9d8e33b01")), sit = { "me_hurt" },
        impact = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4d54edc85a7c2c") or getText("IGUI_ALifeRU_4d54edc85a7c2c")) },
    { id = "F3_HURT_THEM", text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_79863d5aef8c66") or getText("IGUI_ALifeRU_79863d5aef8c66")), sit = { "they_hurt" },
        impact = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_692014571bf355") or getText("IGUI_ALifeRU_692014571bf355")) },
    { id = "F3_NIGHT_SAFE", text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ff347adbd01e85") or getText("IGUI_ALifeRU_ff347adbd01e85")), sit = { "night" },
        impact = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_beee96a33341ce") or getText("IGUI_ALifeRU_beee96a33341ce")) },
    { id = "F3_NIGHT_WATCH", text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_24c8f323f81df8") or getText("IGUI_ALifeRU_24c8f323f81df8")), sit = { "night", "squad" },
        impact = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_14a1a95e4cfe5f") or getText("IGUI_ALifeRU_14a1a95e4cfe5f")) },
    { id = "F3_RAIN_SHELTER", text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_053bf019e6fbe3") or getText("IGUI_ALifeRU_053bf019e6fbe3")), sit = { "rain" },
        impact = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_96a61f01b21ed1") or getText("IGUI_ALifeRU_96a61f01b21ed1")) },
    { id = "F3_COLD_WARM", text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a50f3873b02117") or getText("IGUI_ALifeRU_a50f3873b02117")), sit = { "cold" },
        impact = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_05a765c277ce07") or getText("IGUI_ALifeRU_05a765c277ce07")) },
    { id = "F3_HEAT", text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4f355e791e8c05") or getText("IGUI_ALifeRU_4f355e791e8c05")), sit = { "hot" },
        impact = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4d6b639a9b5980") or getText("IGUI_ALifeRU_4d6b639a9b5980")) },
    { id = "F3_ARMED", text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_2adc665bc6c58c") or getText("IGUI_ALifeRU_2adc665bc6c58c")), sit = { "armed" },
        impact = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_e009d53d0241c3") or getText("IGUI_ALifeRU_e009d53d0241c3")) },
    { id = "F3_LEADER", text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_6abd0ed7ada52a") or getText("IGUI_ALifeRU_6abd0ed7ada52a")), sit = { "squad" },
        impact = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ffb50ca2683a56") or getText("IGUI_ALifeRU_ffb50ca2683a56")) },
    { id = "F3_FOG", text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_3e56ec70e8c194") or getText("IGUI_ALifeRU_3e56ec70e8c194")), sit = { "fog" },
        impact = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_99dccf0908e929") or getText("IGUI_ALifeRU_99dccf0908e929")) },
    { id = "F3_SNOW", text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f2b7b9fe635edc") or getText("IGUI_ALifeRU_f2b7b9fe635edc")), sit = { "snow" },
        impact = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_735612e9a90f7c") or getText("IGUI_ALifeRU_735612e9a90f7c")) },
    { id = "F3_STORM", text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a5c39f3cea798e") or getText("IGUI_ALifeRU_a5c39f3cea798e")), sit = { "storm" },
        impact = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_0b9a6d45476ff0") or getText("IGUI_ALifeRU_0b9a6d45476ff0")) },
}

Sit.lines = {
    ["F3_HURT_SELF.ok"] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_6eec0111f1746b") or getText("IGUI_ALifeRU_6eec0111f1746b")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_dfdff185894733") or getText("IGUI_ALifeRU_dfdff185894733")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_52c724ed484d13") or getText("IGUI_ALifeRU_52c724ed484d13")) },
        rescue = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_5a6c9ecf281748") or getText("IGUI_ALifeRU_5a6c9ecf281748")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_d0ecfd8f82d728") or getText("IGUI_ALifeRU_d0ecfd8f82d728")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_690a445591c87a") or getText("IGUI_ALifeRU_690a445591c87a")) },
        law = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_9e52bea65d75f5") or getText("IGUI_ALifeRU_9e52bea65d75f5")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_001c5212c04faf") or getText("IGUI_ALifeRU_001c5212c04faf")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_192cbd7c0e1246") or getText("IGUI_ALifeRU_192cbd7c0e1246")) },
        mil = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c114b70affee2c") or getText("IGUI_ALifeRU_c114b70affee2c")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b0990d9d2b70bb") or getText("IGUI_ALifeRU_b0990d9d2b70bb")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_6ba54b1a5ad0b7") or getText("IGUI_ALifeRU_6ba54b1a5ad0b7")) },
        out = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_37c50c3168c870") or getText("IGUI_ALifeRU_37c50c3168c870")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_7869cd9623c0ac") or getText("IGUI_ALifeRU_7869cd9623c0ac")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b86c48f67bde36") or getText("IGUI_ALifeRU_b86c48f67bde36")) },
        raid = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a7bcf75fdc2910") or getText("IGUI_ALifeRU_a7bcf75fdc2910")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c2f7d25193ca0a") or getText("IGUI_ALifeRU_c2f7d25193ca0a")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_d56ce8bd991135") or getText("IGUI_ALifeRU_d56ce8bd991135")) },
    },
    ["F3_HURT_THEM.ok"] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ca725a0470551c") or getText("IGUI_ALifeRU_ca725a0470551c")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_d0764eec5721f7") or getText("IGUI_ALifeRU_d0764eec5721f7")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_3ce92ca8d6c03b") or getText("IGUI_ALifeRU_3ce92ca8d6c03b")) },
        civ = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c0bad43eb0b43b") or getText("IGUI_ALifeRU_c0bad43eb0b43b")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_0fff457502ea61") or getText("IGUI_ALifeRU_0fff457502ea61")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_9c1fe57e69fc00") or getText("IGUI_ALifeRU_9c1fe57e69fc00")) },
        rescue = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_aa184f138bbeff") or getText("IGUI_ALifeRU_aa184f138bbeff")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c16a631fab0781") or getText("IGUI_ALifeRU_c16a631fab0781")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_242b9592ffa8cd") or getText("IGUI_ALifeRU_242b9592ffa8cd")) },
        law = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_824aad8e23cbc1") or getText("IGUI_ALifeRU_824aad8e23cbc1")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_46a3cf479fc70a") or getText("IGUI_ALifeRU_46a3cf479fc70a")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_80fd141569a013") or getText("IGUI_ALifeRU_80fd141569a013")) },
        mil = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_04d137aa3696fb") or getText("IGUI_ALifeRU_04d137aa3696fb")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_20962bdf57cef2") or getText("IGUI_ALifeRU_20962bdf57cef2")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_fe99cd3b29b35f") or getText("IGUI_ALifeRU_fe99cd3b29b35f")) },
        out = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_af2d96139dd548") or getText("IGUI_ALifeRU_af2d96139dd548")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_be694b14a97e2f") or getText("IGUI_ALifeRU_be694b14a97e2f")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_3d4dd3ff56ad98") or getText("IGUI_ALifeRU_3d4dd3ff56ad98")) },
        raid = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_3a86d777423e77") or getText("IGUI_ALifeRU_3a86d777423e77")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_0ca37bc46a374e") or getText("IGUI_ALifeRU_0ca37bc46a374e")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f9f436fb8353cc") or getText("IGUI_ALifeRU_f9f436fb8353cc")) },
    },
    ["F3_NIGHT_SAFE.ok"] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_de38dea18ba261") or getText("IGUI_ALifeRU_de38dea18ba261")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_047ea071ea42a2") or getText("IGUI_ALifeRU_047ea071ea42a2")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_d239bfff515498") or getText("IGUI_ALifeRU_d239bfff515498")) },
        civ = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a4c92b77ec6b38") or getText("IGUI_ALifeRU_a4c92b77ec6b38")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_bc5d792a8c1691") or getText("IGUI_ALifeRU_bc5d792a8c1691")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_155c5f5150f743") or getText("IGUI_ALifeRU_155c5f5150f743")) },
        law = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_cb2431750daa1f") or getText("IGUI_ALifeRU_cb2431750daa1f")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_49a77e72d622b5") or getText("IGUI_ALifeRU_49a77e72d622b5")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_91002e64acab73") or getText("IGUI_ALifeRU_91002e64acab73")) },
        mil = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_82e89487c51c48") or getText("IGUI_ALifeRU_82e89487c51c48")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_33a285ba479d2a") or getText("IGUI_ALifeRU_33a285ba479d2a")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_d68672d3670b41") or getText("IGUI_ALifeRU_d68672d3670b41")) },
        out = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_7c076a95a12615") or getText("IGUI_ALifeRU_7c076a95a12615")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_3b7c4fbb502e0c") or getText("IGUI_ALifeRU_3b7c4fbb502e0c")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a25e450b4431e7") or getText("IGUI_ALifeRU_a25e450b4431e7")) },
        raid = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_318f729c59120b") or getText("IGUI_ALifeRU_318f729c59120b")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f20ef1d22aa4de") or getText("IGUI_ALifeRU_f20ef1d22aa4de")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_e8e02806be121a") or getText("IGUI_ALifeRU_e8e02806be121a")) },
    },
    ["F3_NIGHT_WATCH.ok"] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_8d7a3300f8619f") or getText("IGUI_ALifeRU_8d7a3300f8619f")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_671d1873e05d65") or getText("IGUI_ALifeRU_671d1873e05d65")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_371b89b0ff465d") or getText("IGUI_ALifeRU_371b89b0ff465d")) },
        law = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_960033f5123fad") or getText("IGUI_ALifeRU_960033f5123fad")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_cf511d5b2ad051") or getText("IGUI_ALifeRU_cf511d5b2ad051")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_d85c06a9036817") or getText("IGUI_ALifeRU_d85c06a9036817")) },
        mil = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_d996c0e022a81b") or getText("IGUI_ALifeRU_d996c0e022a81b")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_25d969fe01d0b1") or getText("IGUI_ALifeRU_25d969fe01d0b1")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_06e7515f01eb45") or getText("IGUI_ALifeRU_06e7515f01eb45")) },
        out = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ec5b1ca82aed4c") or getText("IGUI_ALifeRU_ec5b1ca82aed4c")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_2ffd82fa7a46c5") or getText("IGUI_ALifeRU_2ffd82fa7a46c5")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_7f634cb8ea6794") or getText("IGUI_ALifeRU_7f634cb8ea6794")) },
        raid = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_51e70cc4647a75") or getText("IGUI_ALifeRU_51e70cc4647a75")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_1cc385c7bd9bfb") or getText("IGUI_ALifeRU_1cc385c7bd9bfb")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_9b4f6840280ef3") or getText("IGUI_ALifeRU_9b4f6840280ef3")) },
    },
    ["F3_RAIN_SHELTER.ok"] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_8fbcaae3ce820e") or getText("IGUI_ALifeRU_8fbcaae3ce820e")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_189dfa18849364") or getText("IGUI_ALifeRU_189dfa18849364")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_afce0c7c0e236a") or getText("IGUI_ALifeRU_afce0c7c0e236a")) },
        civ = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_73a68b967137e0") or getText("IGUI_ALifeRU_73a68b967137e0")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_18c95438c09933") or getText("IGUI_ALifeRU_18c95438c09933")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_15bac7f498e710") or getText("IGUI_ALifeRU_15bac7f498e710")) },
        law = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_9af3f5ba293586") or getText("IGUI_ALifeRU_9af3f5ba293586")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_132669af80492f") or getText("IGUI_ALifeRU_132669af80492f")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_fdd6e7a81aa437") or getText("IGUI_ALifeRU_fdd6e7a81aa437")) },
        mil = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_edf2685a9765f2") or getText("IGUI_ALifeRU_edf2685a9765f2")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_0bd6ee91771241") or getText("IGUI_ALifeRU_0bd6ee91771241")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_73996765488790") or getText("IGUI_ALifeRU_73996765488790")) },
        out = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_901f383ea8e042") or getText("IGUI_ALifeRU_901f383ea8e042")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f099960fd931b1") or getText("IGUI_ALifeRU_f099960fd931b1")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_9d3f512df7a882") or getText("IGUI_ALifeRU_9d3f512df7a882")) },
        raid = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_8e6d3ee4534d77") or getText("IGUI_ALifeRU_8e6d3ee4534d77")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_9b730d63ce0b0d") or getText("IGUI_ALifeRU_9b730d63ce0b0d")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_7aa82db1b4ef09") or getText("IGUI_ALifeRU_7aa82db1b4ef09")) },
    },
    [(getTextOrNull and getTextOrNull("IGUI_ALifeRU_2534b7da3bb4ea") or getText("IGUI_ALifeRU_2534b7da3bb4ea"))] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4f4f291ce2bf54") or getText("IGUI_ALifeRU_4f4f291ce2bf54")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_1478e36bb7010c") or getText("IGUI_ALifeRU_1478e36bb7010c")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_6592193866cafb") or getText("IGUI_ALifeRU_6592193866cafb")) },
        civ = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_8994dcbf655bb2") or getText("IGUI_ALifeRU_8994dcbf655bb2")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_577e874a53c810") or getText("IGUI_ALifeRU_577e874a53c810")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_743e07a6601ebf") or getText("IGUI_ALifeRU_743e07a6601ebf")) },
        rescue = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_8fa4c36a4ec5b0") or getText("IGUI_ALifeRU_8fa4c36a4ec5b0")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ebbc8da13be588") or getText("IGUI_ALifeRU_ebbc8da13be588")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_9bb946946cf961") or getText("IGUI_ALifeRU_9bb946946cf961")) },
        law = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_d83fb7c8c5f9d0") or getText("IGUI_ALifeRU_d83fb7c8c5f9d0")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_03753a729bea3b") or getText("IGUI_ALifeRU_03753a729bea3b")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_89f49ea5a0313a") or getText("IGUI_ALifeRU_89f49ea5a0313a")) },
        mil = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a58e9a7871d232") or getText("IGUI_ALifeRU_a58e9a7871d232")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_57f72f1b79e76c") or getText("IGUI_ALifeRU_57f72f1b79e76c")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_3a68a067ae3a9b") or getText("IGUI_ALifeRU_3a68a067ae3a9b")) },
        out = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_49eac3ec30aecd") or getText("IGUI_ALifeRU_49eac3ec30aecd")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_5e9766f3ebd474") or getText("IGUI_ALifeRU_5e9766f3ebd474")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_7454371fc972da") or getText("IGUI_ALifeRU_7454371fc972da")) },
        raid = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_06e79ad3b882f1") or getText("IGUI_ALifeRU_06e79ad3b882f1")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_abd729b19b932a") or getText("IGUI_ALifeRU_abd729b19b932a")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_371369313bd159") or getText("IGUI_ALifeRU_371369313bd159")) },
    },
    ["F3_HEAT.ok"] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_6a42a1e6445ae8") or getText("IGUI_ALifeRU_6a42a1e6445ae8")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_e0c5d3b7d57f4a") or getText("IGUI_ALifeRU_e0c5d3b7d57f4a")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_549cb762f4e692") or getText("IGUI_ALifeRU_549cb762f4e692")) },
        civ = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_6f6f3df1e3ee33") or getText("IGUI_ALifeRU_6f6f3df1e3ee33")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_d8186b3b9b9758") or getText("IGUI_ALifeRU_d8186b3b9b9758")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_50e89f78116007") or getText("IGUI_ALifeRU_50e89f78116007")) },
        rescue = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_760f7173821f8f") or getText("IGUI_ALifeRU_760f7173821f8f")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_e17964eeb04e01") or getText("IGUI_ALifeRU_e17964eeb04e01")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_9011588ef6bc35") or getText("IGUI_ALifeRU_9011588ef6bc35")) },
        law = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_1fc67771345323") or getText("IGUI_ALifeRU_1fc67771345323")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_36176d4c90d7d5") or getText("IGUI_ALifeRU_36176d4c90d7d5")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4294a85ae85baa") or getText("IGUI_ALifeRU_4294a85ae85baa")) },
        mil = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_56c816f99d6b5a") or getText("IGUI_ALifeRU_56c816f99d6b5a")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_5250a81ede7433") or getText("IGUI_ALifeRU_5250a81ede7433")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4419622f018b39") or getText("IGUI_ALifeRU_4419622f018b39")) },
        out = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_e471850543173e") or getText("IGUI_ALifeRU_e471850543173e")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_877feec47ddc42") or getText("IGUI_ALifeRU_877feec47ddc42")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ca08806ffbbe2b") or getText("IGUI_ALifeRU_ca08806ffbbe2b")) },
        raid = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_cccb5d033a7a2a") or getText("IGUI_ALifeRU_cccb5d033a7a2a")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_aa60040f19d28f") or getText("IGUI_ALifeRU_aa60040f19d28f")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_aca6a3712121b2") or getText("IGUI_ALifeRU_aca6a3712121b2")) },
    },
    ["F3_ARMED.ok"] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_8eed1c8400ca4e") or getText("IGUI_ALifeRU_8eed1c8400ca4e")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f4c57acc5a291a") or getText("IGUI_ALifeRU_f4c57acc5a291a")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_35ada9acf2e2d0") or getText("IGUI_ALifeRU_35ada9acf2e2d0")) },
        civ = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_97470158734ef6") or getText("IGUI_ALifeRU_97470158734ef6")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_de154b559707f9") or getText("IGUI_ALifeRU_de154b559707f9")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_93d18395ac2276") or getText("IGUI_ALifeRU_93d18395ac2276")) },
        law = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_789004e12a8380") or getText("IGUI_ALifeRU_789004e12a8380")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_5bcaa94d093126") or getText("IGUI_ALifeRU_5bcaa94d093126")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_d93729e314ba54") or getText("IGUI_ALifeRU_d93729e314ba54")) },
        mil = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_8acdba10687197") or getText("IGUI_ALifeRU_8acdba10687197")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_faa65f6dd01bb8") or getText("IGUI_ALifeRU_faa65f6dd01bb8")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ab0a70678df7a4") or getText("IGUI_ALifeRU_ab0a70678df7a4")) },
        out = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ad2d9e449a6556") or getText("IGUI_ALifeRU_ad2d9e449a6556")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_7574fd56be059a") or getText("IGUI_ALifeRU_7574fd56be059a")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_fab8a889bcd716") or getText("IGUI_ALifeRU_fab8a889bcd716")) },
        raid = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ebb5c7b01b6f43") or getText("IGUI_ALifeRU_ebb5c7b01b6f43")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_54fe174296377d") or getText("IGUI_ALifeRU_54fe174296377d")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_32d0f1497f5d51") or getText("IGUI_ALifeRU_32d0f1497f5d51")) },
    },
    ["F3_LEADER.ok"] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_55c792ae8fbfc1") or getText("IGUI_ALifeRU_55c792ae8fbfc1")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b593872442ac42") or getText("IGUI_ALifeRU_b593872442ac42")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_115bf023f10ff0") or getText("IGUI_ALifeRU_115bf023f10ff0")) },
        civ = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_cd73a5141273ef") or getText("IGUI_ALifeRU_cd73a5141273ef")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_894c2691b2bf4f") or getText("IGUI_ALifeRU_894c2691b2bf4f")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_127b55daea69c4") or getText("IGUI_ALifeRU_127b55daea69c4")) },
        law = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_36a578db6b67aa") or getText("IGUI_ALifeRU_36a578db6b67aa")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f1b9ac1ba35751") or getText("IGUI_ALifeRU_f1b9ac1ba35751")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_9cfd8878273b0e") or getText("IGUI_ALifeRU_9cfd8878273b0e")) },
        mil = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_0437d06223113c") or getText("IGUI_ALifeRU_0437d06223113c")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_67c0ca4c0cc29b") or getText("IGUI_ALifeRU_67c0ca4c0cc29b")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_630353af7762d5") or getText("IGUI_ALifeRU_630353af7762d5")) },
        out = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_76144229a1bea5") or getText("IGUI_ALifeRU_76144229a1bea5")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_e6ccb0c51e7ec5") or getText("IGUI_ALifeRU_e6ccb0c51e7ec5")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ed2e374b33dd3d") or getText("IGUI_ALifeRU_ed2e374b33dd3d")) },
        raid = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a42e2bc61fe1e8") or getText("IGUI_ALifeRU_a42e2bc61fe1e8")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_38cce8239851bb") or getText("IGUI_ALifeRU_38cce8239851bb")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_d123fc1af7df18") or getText("IGUI_ALifeRU_d123fc1af7df18")) },
    },
    ["F3_FOG.ok"] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_3f041c331ae3da") or getText("IGUI_ALifeRU_3f041c331ae3da")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_85e0235324da71") or getText("IGUI_ALifeRU_85e0235324da71")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_24f203caa2ffc4") or getText("IGUI_ALifeRU_24f203caa2ffc4")) },
        civ = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_9635bbcc9f749e") or getText("IGUI_ALifeRU_9635bbcc9f749e")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_7a5a650e285663") or getText("IGUI_ALifeRU_7a5a650e285663")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_7faefebcef477e") or getText("IGUI_ALifeRU_7faefebcef477e")) },
        law = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_0d155201bdf832") or getText("IGUI_ALifeRU_0d155201bdf832")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_e46f1e3bf48baf") or getText("IGUI_ALifeRU_e46f1e3bf48baf")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_366da8b3b08348") or getText("IGUI_ALifeRU_366da8b3b08348")) },
        mil = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c5af859bdcd383") or getText("IGUI_ALifeRU_c5af859bdcd383")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_1fb55a50f2a8ed") or getText("IGUI_ALifeRU_1fb55a50f2a8ed")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_587a4fe56f936a") or getText("IGUI_ALifeRU_587a4fe56f936a")) },
        out = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_87c3392d7f2491") or getText("IGUI_ALifeRU_87c3392d7f2491")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_3179d198c84712") or getText("IGUI_ALifeRU_3179d198c84712")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_bfa48181d5e5ba") or getText("IGUI_ALifeRU_bfa48181d5e5ba")) },
        raid = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_00bbbcc486a980") or getText("IGUI_ALifeRU_00bbbcc486a980")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_15adaa68c078cb") or getText("IGUI_ALifeRU_15adaa68c078cb")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_58c525f5238ee1") or getText("IGUI_ALifeRU_58c525f5238ee1")) },
    },
    ["F3_SNOW.ok"] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4a176c65aff3fa") or getText("IGUI_ALifeRU_4a176c65aff3fa")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_64b5bdf04ebdaa") or getText("IGUI_ALifeRU_64b5bdf04ebdaa")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_892eb3afe91229") or getText("IGUI_ALifeRU_892eb3afe91229")) },
        civ = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4481ff837819a1") or getText("IGUI_ALifeRU_4481ff837819a1")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_90c21dac561b72") or getText("IGUI_ALifeRU_90c21dac561b72")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_103acafcceab28") or getText("IGUI_ALifeRU_103acafcceab28")) },
        law = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_479f8dd1da8434") or getText("IGUI_ALifeRU_479f8dd1da8434")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_68ad9a40fb9e02") or getText("IGUI_ALifeRU_68ad9a40fb9e02")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_8cd8e580c87ec7") or getText("IGUI_ALifeRU_8cd8e580c87ec7")) },
        mil = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_54fe54751ebc6c") or getText("IGUI_ALifeRU_54fe54751ebc6c")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_defee664c737a1") or getText("IGUI_ALifeRU_defee664c737a1")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_486acf34ea237d") or getText("IGUI_ALifeRU_486acf34ea237d")) },
        out = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_0a3b9ac2a3b3aa") or getText("IGUI_ALifeRU_0a3b9ac2a3b3aa")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_8584e083309000") or getText("IGUI_ALifeRU_8584e083309000")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_9c1e44d7be9fe8") or getText("IGUI_ALifeRU_9c1e44d7be9fe8")) },
        raid = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_37ac56e1424dc9") or getText("IGUI_ALifeRU_37ac56e1424dc9")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ac8c93b47ec94a") or getText("IGUI_ALifeRU_ac8c93b47ec94a")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_df79f504cfe3b5") or getText("IGUI_ALifeRU_df79f504cfe3b5")) },
    },
    ["F3_STORM.ok"] = {
        any = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_0d95ad20c7bffd") or getText("IGUI_ALifeRU_0d95ad20c7bffd")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_2b701e790991cd") or getText("IGUI_ALifeRU_2b701e790991cd")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c8ab65b6f767b8") or getText("IGUI_ALifeRU_c8ab65b6f767b8")) },
        civ = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_53b2ef32f0dcf7") or getText("IGUI_ALifeRU_53b2ef32f0dcf7")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_69ab73a4a0bd37") or getText("IGUI_ALifeRU_69ab73a4a0bd37")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c6aa3aacb34663") or getText("IGUI_ALifeRU_c6aa3aacb34663")) },
        law = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_0e1bf217ec164b") or getText("IGUI_ALifeRU_0e1bf217ec164b")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_8f0a96b10bf9ae") or getText("IGUI_ALifeRU_8f0a96b10bf9ae")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a65d854a0d0b90") or getText("IGUI_ALifeRU_a65d854a0d0b90")) },
        mil = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_0cda2ebefed821") or getText("IGUI_ALifeRU_0cda2ebefed821")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_81adad7eae21d2") or getText("IGUI_ALifeRU_81adad7eae21d2")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_53d73af5364b7c") or getText("IGUI_ALifeRU_53d73af5364b7c")) },
        out = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_10d3d92899a979") or getText("IGUI_ALifeRU_10d3d92899a979")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_d56eb2ce9a5ee1") or getText("IGUI_ALifeRU_d56eb2ce9a5ee1")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_0fe5184cb73687") or getText("IGUI_ALifeRU_0fe5184cb73687")) },
        raid = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_82521115de5573") or getText("IGUI_ALifeRU_82521115de5573")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c0125fb92a7fe7") or getText("IGUI_ALifeRU_c0125fb92a7fe7")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_855efb5c574755") or getText("IGUI_ALifeRU_855efb5c574755")) },
    },
}

function Sit.on()
    local experiments = ProjectALife.Experiments
    return experiments ~= nil and experiments.enabled(Sit.option) == true
end

function Sit.install()
    local data, lines = ProjectALife.FactionTalkData, ProjectALife.FactionTalkLines
    if data.sitInstalled == true then return 0 end
    data.sitInstalled = true
    local added = 0
    for _, row in ipairs(Sit.rows) do
        data.rows[#data.rows + 1] = { id = row.id, tab = "Personal", text = row.text, impact = row.impact, effect = "flavor",
            sit = row.sit, flag = Sit.option, stances = { friendly = true, neutral = true, careful = true } }
        added = added + 1
    end
    for key, set in pairs(Sit.lines) do lines.sets[key] = set end
    return added
end

function Sit.hour()
    if type(getGameTime) ~= "function" then return nil end
    local time = getGameTime()
    if time == nil or type(time.getHour) ~= "function" then return nil end
    return tonumber(time:getHour())
end

function Sit.addWeather(tags)
    local facts = ProjectALife.WorldFacts
    if facts == nil or type(facts.weatherTags) ~= "function" then return end
    facts.weatherTags(tags, facts.nowMs())
end

function Sit.playerHurt(player)
    if player == nil or type(player.getBodyDamage) ~= "function" then return false end
    local damage = player:getBodyDamage()
    if damage == nil or type(damage.getOverallBodyHealth) ~= "function" then return false end
    return (tonumber(damage:getOverallBodyHealth()) or 100) < Sit.hurtBelow
end

function Sit.tags(view)
    if type(view) ~= "table" then return {} end
    local now = ProjectALife.DialogueGuard.nowMs()
    local cache = Sit.cache
    if cache ~= nil and cache.uid == view.uid and cache.record == view.record and now - cache.at < Sit.cacheMs then return cache.tags end
    local tags = Sit.build(view)
    Sit.cache = { uid = view.uid, record = view.record, at = now, tags = tags }
    return tags
end

function Sit.build(view)
    local tags = {}
    local hour = Sit.hour()
    if hour ~= nil and (hour >= Sit.nightFrom or hour < Sit.nightTo) then tags.night = true end
    Sit.addWeather(tags)
    if tags.winter == true then tags.cold = true end
    if tags.storm == true then tags.rain = true end
    if Sit.playerHurt(view.player) then tags.me_hurt = true end
    local record = view.record
    local memory = type(record) == "table" and type(record.memory) == "table" and record.memory or nil
    if memory ~= nil and memory.groupId ~= nil then tags.squad = true end
    local speech = ProjectALife.Speech
    local shell = speech ~= nil and view.uid ~= nil and type(speech.findShell) == "function" and speech.findShell(view.uid) or nil
    if shell ~= nil then
        local guard = ProjectALife.DialogueGuard
        local data = guard.dataOf(shell)
        if guard.hurt(data) then tags.they_hurt = true end
        if guard.weapon(shell) ~= "none" then tags.armed = true end
    end
    return tags
end

function Sit.lead(pool, available, asked, heads, limit)
    local room = math.min(Sit.maxShown, limit - heads - 1)
    if room <= 0 then return pool end
    local picked, taken = {}, {}
    for _, row in ipairs(Sit.rows) do
        if #picked < room and available[row.id] ~= nil and asked[row.id] ~= true then
            picked[#picked + 1] = row.id
            taken[row.id] = true
        end
    end
    if #picked == 0 then return pool end
    local out = { pool[1] }
    for _, id in ipairs(picked) do out[#out + 1] = id end
    for index = 2, #pool do
        if not taken[pool[index]] then out[#out + 1] = pool[index] end
    end
    return out
end

function Sit.matches(row, view)
    if type(row) ~= "table" or type(row.sit) ~= "table" then return true end
    if not Sit.on() then return false end
    local tags = Sit.tags(view)
    for _, need in ipairs(row.sit) do
        if tags[need] ~= true then return false end
    end
    return true
end

Sit.install()

return Sit
