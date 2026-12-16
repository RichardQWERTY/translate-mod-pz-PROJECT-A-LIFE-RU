return {
  bloc = "military",
  lines = {},
  trees = {
    {
      id = "military_d30_battalion_ground", who = { factions = { "alife_guard_remnants" } }, days = { 30, 9999 },
      stance = { "friendly", "neutral", "careful" }, tab = "ask", weight = 3, once = false, cooldownHours = 24,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f9d9761fec6b5c") or getText("IGUI_ALifeRU_f9d9761fec6b5c")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_22cce25a891920") or getText("IGUI_ALifeRU_22cce25a891920")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_17b9e1a9c4d3ca") or getText("IGUI_ALifeRU_17b9e1a9c4d3ca")) }, next = "s2" },
        s2 = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_221214f559cf63") or getText("IGUI_ALifeRU_221214f559cf63")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_67f8bec4350ab3") or getText("IGUI_ALifeRU_67f8bec4350ab3")), go = "whose" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4196baca5840ea") or getText("IGUI_ALifeRU_4196baca5840ea")), go = "curfew" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_1d6bb29e438da0") or getText("IGUI_ALifeRU_1d6bb29e438da0")), go = "ok" } } },
        whose = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_400f4b3b08e49b") or getText("IGUI_ALifeRU_400f4b3b08e49b")) }, finish = { afterMs = 3000 } },
        curfew = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_19ae15516b42ed") or getText("IGUI_ALifeRU_19ae15516b42ed")) }, finish = { afterMs = 3000 } },
        ok = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_72ed307036005b") or getText("IGUI_ALifeRU_72ed307036005b")) }, effect = { rep = 1 }, finish = { afterMs = 3000 } },
      },
    },
    {
      id = "military_d30_toll", who = { factions = { "alife_guard_remnants" } }, days = { 30, 9999 },
      stance = { "neutral", "careful" }, tab = "trade", weight = 2, once = false, cooldownHours = 12,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_1a18755eec9487") or getText("IGUI_ALifeRU_1a18755eec9487")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_bfb1d60de90b72") or getText("IGUI_ALifeRU_bfb1d60de90b72")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a833952dd71cef") or getText("IGUI_ALifeRU_a833952dd71cef")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_07af41111a3457") or getText("IGUI_ALifeRU_07af41111a3457")), go = "pay", need = { item = "Base.TinnedBeans", count = 1 } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c0dc0338e9b31b") or getText("IGUI_ALifeRU_c0dc0338e9b31b")), go = "friend", need = { rep = 20 } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_7da0a71ba0cd9b") or getText("IGUI_ALifeRU_7da0a71ba0cd9b")), go = "rob" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_49d51c777a1a6c") or getText("IGUI_ALifeRU_49d51c777a1a6c")), go = "around" } } },
        pay = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_e59ee05e3a011f") or getText("IGUI_ALifeRU_e59ee05e3a011f")) }, effect = { take = { item = "Base.TinnedBeans", count = 1 } }, finish = { afterMs = 3000 } },
        friend = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c00a89784f8a93") or getText("IGUI_ALifeRU_c00a89784f8a93")) }, effect = { rep = 1 }, finish = { afterMs = 2500, mood = "warm" } },
        rob = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_cfab0a7fb88e49") or getText("IGUI_ALifeRU_cfab0a7fb88e49")) }, finish = { afterMs = 3000, mood = "cold" } },
        around = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_7077da3ecb8f98") or getText("IGUI_ALifeRU_7077da3ecb8f98")) }, finish = { afterMs = 2500 } },
      },
    },
    {
      id = "military_d30_conscription", who = { factions = { "alife_guard_remnants" } }, days = { 30, 9999 },
      stance = { "neutral", "careful" }, tab = "ask", weight = 2, once = false, cooldownHours = 48,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_43bda4055d19c2") or getText("IGUI_ALifeRU_43bda4055d19c2")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_e700916e04e1c9") or getText("IGUI_ALifeRU_e700916e04e1c9")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_2df854558c54b6") or getText("IGUI_ALifeRU_2df854558c54b6")) }, next = "s2" },
        s2 = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_9b3681cc51ebd6") or getText("IGUI_ALifeRU_9b3681cc51ebd6")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4acfd76f4a6280") or getText("IGUI_ALifeRU_4acfd76f4a6280")), go = "no" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b8dcb7ce814508") or getText("IGUI_ALifeRU_b8dcb7ce814508")), go = "forced" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_2a1faff751ab9d") or getText("IGUI_ALifeRU_2a1faff751ab9d")), go = "later" } } },
        no = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_d9c5f5502a3513") or getText("IGUI_ALifeRU_d9c5f5502a3513")) }, finish = { afterMs = 3000 } },
        forced = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_38d40e39cab575") or getText("IGUI_ALifeRU_38d40e39cab575")) }, emote = "look_away", finish = { afterMs = 3500 } },
        later = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_5a9fe978960f0f") or getText("IGUI_ALifeRU_5a9fe978960f0f")) }, finish = { afterMs = 2500 } },
      },
    },
    {
      id = "military_d30_ranks", who = { blocs = { "military" } }, days = { 30, 9999 },
      stance = { "friendly", "neutral" }, tab = "ask", weight = 2, once = false, cooldownHours = 24,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4ff6fbfb5465ec") or getText("IGUI_ALifeRU_4ff6fbfb5465ec")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_1ac42219255f75") or getText("IGUI_ALifeRU_1ac42219255f75")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ddaa943c9ade27") or getText("IGUI_ALifeRU_ddaa943c9ade27")) }, next = "s2" },
        s2 = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_14ca297d16bdf6") or getText("IGUI_ALifeRU_14ca297d16bdf6")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c029ceca3d270f") or getText("IGUI_ALifeRU_c029ceca3d270f")), go = "self" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_50cbc35556b032") or getText("IGUI_ALifeRU_50cbc35556b032")), go = "earned" } } },
        self = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a14eb562880e00") or getText("IGUI_ALifeRU_a14eb562880e00")) }, finish = { afterMs = 3000 } },
        earned = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_eac804818f6197") or getText("IGUI_ALifeRU_eac804818f6197")) }, finish = { afterMs = 3000 } },
      },
    },
    {
      id = "military_d30_task_nails", who = { blocs = { "military" } }, days = { 30, 9999 },
      stance = { "friendly", "neutral" }, tab = "task", weight = 2, once = false, cooldownHours = 48,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ba92fa3078cba1") or getText("IGUI_ALifeRU_ba92fa3078cba1")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_87868ce018681a") or getText("IGUI_ALifeRU_87868ce018681a")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_74de0217ffe278") or getText("IGUI_ALifeRU_74de0217ffe278")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_3e3322cb2a73f6") or getText("IGUI_ALifeRU_3e3322cb2a73f6")), go = "done", need = { taskDone = "fetch_item" } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c7734a044fbadf") or getText("IGUI_ALifeRU_c7734a044fbadf")), go = "ask" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_8fe87ff920cb42") or getText("IGUI_ALifeRU_8fe87ff920cb42")), go = "no" } } },
        ask = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_716cf2e758e728") or getText("IGUI_ALifeRU_716cf2e758e728")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_51b6680aa0cfa7") or getText("IGUI_ALifeRU_51b6680aa0cfa7")), go = "yes", effect = { task = { id = "fetch_item", item = "Base.NailsBox", count = 2, reward = "tools" } } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_cbbe792348bda8") or getText("IGUI_ALifeRU_cbbe792348bda8")), go = "no" } } },
        yes = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_762ed5a258bb90") or getText("IGUI_ALifeRU_762ed5a258bb90")) }, finish = { afterMs = 2500 } },
        done = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_260b9fb4f95a7f") or getText("IGUI_ALifeRU_260b9fb4f95a7f")) }, emote = "smile", choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_1b632a0efe25ad") or getText("IGUI_ALifeRU_1b632a0efe25ad")), go = "paid", effect = { reward = "tools", rep = 3 } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_8e6f98f731cdf1") or getText("IGUI_ALifeRU_8e6f98f731cdf1")), effect = { negotiate = { skill = "charm", dc = 5, win = "win", lose = "lose" } } } } },
        paid = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_1ca3a09b7e7708") or getText("IGUI_ALifeRU_1ca3a09b7e7708")) }, finish = { afterMs = 3000, mood = "warm" } },
        win = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_63398fbf83fbf5") or getText("IGUI_ALifeRU_63398fbf83fbf5")) }, effect = { reward = "tools", give = { item = "Base.Bullets9mmBox", count = 1 }, rep = 2 }, finish = { afterMs = 3000 } },
        lose = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_5baea884ef32d7") or getText("IGUI_ALifeRU_5baea884ef32d7")) }, effect = { reward = "tools" }, finish = { afterMs = 2500 } },
        no = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ab7261f70de497") or getText("IGUI_ALifeRU_ab7261f70de497")) }, finish = { afterMs = 2500 } },
      },
    },
    {
      id = "military_d30_task_count_raiders", who = { blocs = { "military" } }, days = { 30, 9999 },
      stance = { "friendly", "neutral" }, tab = "task", weight = 2, once = false, cooldownHours = 72,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_5c2470d5dd6c64") or getText("IGUI_ALifeRU_5c2470d5dd6c64")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_0772706e7c5473") or getText("IGUI_ALifeRU_0772706e7c5473")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_1caae80f3570b4") or getText("IGUI_ALifeRU_1caae80f3570b4")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_e23b653b0267ad") or getText("IGUI_ALifeRU_e23b653b0267ad")), go = "done", need = { taskDone = "scout_outpost" } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a6bd8c758b54eb") or getText("IGUI_ALifeRU_a6bd8c758b54eb")), go = "yes", effect = { task = { id = "scout_outpost", reward = "outpost_coords" } } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_9993c1aaff40a7") or getText("IGUI_ALifeRU_9993c1aaff40a7")), go = "why" } } },
        why = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_02426b2416ed20") or getText("IGUI_ALifeRU_02426b2416ed20")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_7d91ddf2fae3b3") or getText("IGUI_ALifeRU_7d91ddf2fae3b3")), go = "yes", effect = { task = { id = "scout_outpost", reward = "outpost_coords" } } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_9ca48daa1dc6d0") or getText("IGUI_ALifeRU_9ca48daa1dc6d0")), go = "no" } } },
        yes = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_59b1ef48082a9b") or getText("IGUI_ALifeRU_59b1ef48082a9b")) }, finish = { afterMs = 3000 } },
        done = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_66d93ca6e83a07") or getText("IGUI_ALifeRU_66d93ca6e83a07")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a282a0ffb5c7d3") or getText("IGUI_ALifeRU_a282a0ffb5c7d3")), go = "paid", effect = { reward = "outpost_coords", rep = 3, factionRep = 2 } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b22e9bee97b63a") or getText("IGUI_ALifeRU_b22e9bee97b63a")), effect = { negotiate = { skill = "charm", dc = 6, win = "win", lose = "lose" } } } } },
        paid = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_aa3cbcb5417769") or getText("IGUI_ALifeRU_aa3cbcb5417769")) }, finish = { afterMs = 3000 } },
        win = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_d0c55c381d68fe") or getText("IGUI_ALifeRU_d0c55c381d68fe")) }, effect = { reward = "pistol_1911", rep = 2 }, finish = { afterMs = 3000 } },
        lose = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c23c3189c9f6ef") or getText("IGUI_ALifeRU_c23c3189c9f6ef")) }, effect = { reward = "outpost_coords" }, finish = { afterMs = 2500, mood = "cold" } },
        no = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b56ad7d0e5408b") or getText("IGUI_ALifeRU_b56ad7d0e5408b")) }, finish = { afterMs = 2500 } },
      },
    },
    {
      id = "military_d30_task_deliver_post", who = { factions = { "alife_guard_remnants" } }, days = { 30, 9999 },
      stance = { "friendly", "neutral" }, tab = "task", weight = 2, once = false, cooldownHours = 48,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_e3c73235cf081f") or getText("IGUI_ALifeRU_e3c73235cf081f")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_d933c14fd25c3b") or getText("IGUI_ALifeRU_d933c14fd25c3b")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_af7e7ae2e3a3fd") or getText("IGUI_ALifeRU_af7e7ae2e3a3fd")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_642156e58b5a12") or getText("IGUI_ALifeRU_642156e58b5a12")), go = "done", need = { taskDone = "deliver" } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a42d57e1a6174d") or getText("IGUI_ALifeRU_a42d57e1a6174d")), go = "yes", effect = { task = { id = "deliver", reward = "ammo_small" }, contact = "outpost" } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b00f46e77b3311") or getText("IGUI_ALifeRU_b00f46e77b3311")), go = "what" } } },
        what = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_0c03812207700d") or getText("IGUI_ALifeRU_0c03812207700d")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_059e0e3c238b15") or getText("IGUI_ALifeRU_059e0e3c238b15")), go = "yes", effect = { task = { id = "deliver", reward = "ammo_small" }, contact = "outpost" } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_d702c2a0c596e8") or getText("IGUI_ALifeRU_d702c2a0c596e8")), go = "no" } } },
        yes = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_33f73a889e975c") or getText("IGUI_ALifeRU_33f73a889e975c")) }, finish = { afterMs = 3000 } },
        done = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_37610432864a66") or getText("IGUI_ALifeRU_37610432864a66")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b0025c04f9a2e3") or getText("IGUI_ALifeRU_b0025c04f9a2e3")), go = "paid", effect = { reward = "ammo_small", rep = 3 } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ee8278917e39ea") or getText("IGUI_ALifeRU_ee8278917e39ea")), effect = { negotiate = { skill = "charm", dc = 4, win = "win", lose = "lose" } } } } },
        paid = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_5f501439593ba2") or getText("IGUI_ALifeRU_5f501439593ba2")) }, finish = { afterMs = 2500 } },
        win = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c23c373d7453f7") or getText("IGUI_ALifeRU_c23c373d7453f7")) }, effect = { reward = "ammo_small", give = { item = "Base.Bullets9mmBox", count = 1 }, rep = 3 }, finish = { afterMs = 3000 } },
        lose = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_28673b3916e06a") or getText("IGUI_ALifeRU_28673b3916e06a")) }, effect = { reward = "ammo_small" }, finish = { afterMs = 2500 } },
        no = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a87bcc3cfb8713") or getText("IGUI_ALifeRU_a87bcc3cfb8713")) }, finish = { afterMs = 2000 } },
      },
    },
    {
      id = "military_d30_trade_rifle", who = { blocs = { "military" } }, days = { 30, 9999 },
      stance = { "friendly", "neutral" }, tab = "trade", weight = 2, once = false, cooldownHours = 24,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_77a1244e60fd1b") or getText("IGUI_ALifeRU_77a1244e60fd1b")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_acfed47015fc14") or getText("IGUI_ALifeRU_acfed47015fc14")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4b283d5b7f2f64") or getText("IGUI_ALifeRU_4b283d5b7f2f64")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_2fb3f4bafa87e9") or getText("IGUI_ALifeRU_2fb3f4bafa87e9")), go = "rifle", need = { item = "Base.TinnedBeans", count = 8 } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b6c0110aa22718") or getText("IGUI_ALifeRU_b6c0110aa22718")), go = "shells", need = { item = "Base.Bandage", count = 3 } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_5521ef4146ace7") or getText("IGUI_ALifeRU_5521ef4146ace7")), go = "no" } } },
        rifle = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f257bec47b17ab") or getText("IGUI_ALifeRU_f257bec47b17ab")) }, effect = { take = { item = "Base.TinnedBeans", count = 8 }, give = { item = "Base.556Box", count = 1 }, rep = 1 }, finish = { afterMs = 2500 } },
        shells = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ec240a54b92893") or getText("IGUI_ALifeRU_ec240a54b92893")) }, effect = { take = { item = "Base.Bandage", count = 3 }, give = { item = "Base.ShotgunShellsBox", count = 1 }, rep = 1 }, finish = { afterMs = 2500 } },
        no = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_8985cacdcb434e") or getText("IGUI_ALifeRU_8985cacdcb434e")) }, finish = { afterMs = 2000 } },
      },
    },
    {
      id = "military_d30_army_alive", who = { blocs = { "military" } }, days = { 30, 9999 },
      stance = { "friendly", "neutral", "careful" }, tab = "info", weight = 2, once = false, cooldownHours = 24,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_52ada4abd2f78f") or getText("IGUI_ALifeRU_52ada4abd2f78f")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_99972c34f25d2f") or getText("IGUI_ALifeRU_99972c34f25d2f")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_639d43a7005e27") or getText("IGUI_ALifeRU_639d43a7005e27")) }, emote = "angry", choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_316b8d287a27a8") or getText("IGUI_ALifeRU_316b8d287a27a8")), go = "command" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_5d4cce91bfaa6f") or getText("IGUI_ALifeRU_5d4cce91bfaa6f")), go = "radio" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_e34e373d3f55f8") or getText("IGUI_ALifeRU_e34e373d3f55f8")), go = "sorry" } } },
        command = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_45c3df37649c67") or getText("IGUI_ALifeRU_45c3df37649c67")) }, finish = { afterMs = 3500 } },
        radio = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_5552d0f16c5b90") or getText("IGUI_ALifeRU_5552d0f16c5b90")) }, next = "radio2" },
        radio2 = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_d72e82fe6b5321") or getText("IGUI_ALifeRU_d72e82fe6b5321")) }, emote = "look_away", effect = { rep = 1 }, finish = { afterMs = 3000 } },
        sorry = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_96f83b68bf8dd1") or getText("IGUI_ALifeRU_96f83b68bf8dd1")) }, finish = { afterMs = 2500 } },
      },
    },
    {
      id = "military_d30_courtmartial", who = { factions = { "alife_guard_remnants" } }, days = { 30, 9999 },
      stance = { "friendly", "neutral" }, tab = "ask", weight = 1, once = false, cooldownHours = 48,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_91fcb801af73bd") or getText("IGUI_ALifeRU_91fcb801af73bd")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_1394eefdd3969c") or getText("IGUI_ALifeRU_1394eefdd3969c")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_cc5496a2aa6898") or getText("IGUI_ALifeRU_cc5496a2aa6898")) }, next = "s2" },
        s2 = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_36d43f7ddf81c2") or getText("IGUI_ALifeRU_36d43f7ddf81c2")) }, emote = "look_away", choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4c31b6b1736365") or getText("IGUI_ALifeRU_4c31b6b1736365")), go = "harsh" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b0e54b10868f3b") or getText("IGUI_ALifeRU_b0e54b10868f3b")), go = "sense" } } },
        harsh = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_caff7caefd6a14") or getText("IGUI_ALifeRU_caff7caefd6a14")) }, finish = { afterMs = 3500 } },
        sense = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c37ec7b6fad994") or getText("IGUI_ALifeRU_c37ec7b6fad994")) }, finish = { afterMs = 2500 } },
      },
    },
    {
      id = "military_d30_deserter_made_it", who = { factions = { "alife_deserters" } }, days = { 30, 9999 },
      stance = { "friendly", "neutral" }, tab = "ask", weight = 2, once = false, cooldownHours = 24,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_7401fa2cc9e9c5") or getText("IGUI_ALifeRU_7401fa2cc9e9c5")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_daf7f271275f15") or getText("IGUI_ALifeRU_daf7f271275f15")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ad3582d8dfebb5") or getText("IGUI_ALifeRU_ad3582d8dfebb5")) }, next = "s2" },
        s2 = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_342867e91b09e8") or getText("IGUI_ALifeRU_342867e91b09e8")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_39191da880ff68") or getText("IGUI_ALifeRU_39191da880ff68")), go = "really" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a4b6be3fcf7e86") or getText("IGUI_ALifeRU_a4b6be3fcf7e86")), go = "back" } } },
        really = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_362f0d96ce0946") or getText("IGUI_ALifeRU_362f0d96ce0946")) }, finish = { afterMs = 3000, mood = "cold" } },
        back = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_857d4d59ce7846") or getText("IGUI_ALifeRU_857d4d59ce7846")) }, emote = "laugh", finish = { afterMs = 3000 } },
      },
    },
    {
      id = "military_d30_deserter_bold", who = { factions = { "alife_deserters" } }, days = { 30, 9999 },
      stance = { "hostile", "careful" }, tab = "ask", weight = 2, once = false, cooldownHours = 6,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_1bff7a76c1aae5") or getText("IGUI_ALifeRU_1bff7a76c1aae5")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_16621d6c7f1039") or getText("IGUI_ALifeRU_16621d6c7f1039")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_2beb6a3c0b5d5e") or getText("IGUI_ALifeRU_2beb6a3c0b5d5e")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c08fbb154a4a52") or getText("IGUI_ALifeRU_c08fbb154a4a52")), go = "once" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b09eeca7a35c84") or getText("IGUI_ALifeRU_b09eeca7a35c84")), go = "threat", need = { armed = true } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b64d6add8a5162") or getText("IGUI_ALifeRU_b64d6add8a5162")), go = "food", need = { item = "Base.TinnedBeans", count = 2 } } } },
        once = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_941784d63793b5") or getText("IGUI_ALifeRU_941784d63793b5")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a7e59e0977f3fa") or getText("IGUI_ALifeRU_a7e59e0977f3fa")), go = "food", need = { item = "Base.TinnedBeans", count = 2 } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_0d64d9c954cd68") or getText("IGUI_ALifeRU_0d64d9c954cd68")), go = "refuse" } } },
        threat = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_708945a8ea682b") or getText("IGUI_ALifeRU_708945a8ea682b")) }, emote = "scared", effect = { rep = -2 }, finish = { afterMs = 2500, mood = "scared" } },
        food = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_7426c4f940eee2") or getText("IGUI_ALifeRU_7426c4f940eee2")) }, effect = { take = { item = "Base.TinnedBeans", count = 2 } }, finish = { afterMs = 2500, mood = "cold" } },
        refuse = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f23f4fa863f40a") or getText("IGUI_ALifeRU_f23f4fa863f40a")) }, effect = { hostile = true, rep = -10 }, finish = { afterMs = 1500, mood = "hostile" } },
      },
    },
    {
      id = "military_d30_rotors_hope", who = { blocs = { "military" } }, days = { 30, 9999 },
      stance = { "friendly", "neutral" }, tab = "ask", weight = 2, once = false, cooldownHours = 24,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_6be7478903560f") or getText("IGUI_ALifeRU_6be7478903560f")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c0dc5d9a92a763") or getText("IGUI_ALifeRU_c0dc5d9a92a763")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_2d308b1df5bf88") or getText("IGUI_ALifeRU_2d308b1df5bf88")) }, next = "s2" },
        s2 = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_12c163e0d7c0af") or getText("IGUI_ALifeRU_12c163e0d7c0af")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f1b152fb11e84d") or getText("IGUI_ALifeRU_f1b152fb11e84d")), go = "came" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_1bb49e60a2bc76") or getText("IGUI_ALifeRU_1bb49e60a2bc76")), go = "stop" } } },
        came = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_d9ea1354b1cd55") or getText("IGUI_ALifeRU_d9ea1354b1cd55")) }, finish = { afterMs = 3500 } },
        stop = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_38bd2c1bffdda7") or getText("IGUI_ALifeRU_38bd2c1bffdda7")) }, emote = "look_away", finish = { afterMs = 3000 } },
      },
    },
    {
      id = "military_d30_miss", who = { blocs = { "military" } }, days = { 30, 9999 },
      stance = { "friendly" }, tab = "ask", weight = 2, once = false, cooldownHours = 48,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_730a5b65451159") or getText("IGUI_ALifeRU_730a5b65451159")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_59e8c7db5c8390") or getText("IGUI_ALifeRU_59e8c7db5c8390")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_51d8524656067d") or getText("IGUI_ALifeRU_51d8524656067d")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_95b57dfff230ff") or getText("IGUI_ALifeRU_95b57dfff230ff")), go = "dog" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_7e00a29901543c") or getText("IGUI_ALifeRU_7e00a29901543c")), go = "beer" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_5b1a453592bb50") or getText("IGUI_ALifeRU_5b1a453592bb50")), go = "bored" } } },
        dog = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_5783f83cb1c37b") or getText("IGUI_ALifeRU_5783f83cb1c37b")) }, emote = "smile", effect = { rep = 2 }, finish = { afterMs = 3000, mood = "warm" } },
        beer = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_36608bb635fd4e") or getText("IGUI_ALifeRU_36608bb635fd4e")) }, emote = "laugh", effect = { rep = 1 }, finish = { afterMs = 3000 } },
        bored = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_eeb6e2920265d0") or getText("IGUI_ALifeRU_eeb6e2920265d0")) }, emote = "laugh", effect = { rep = 1 }, finish = { afterMs = 3000, mood = "warm" } },
      },
    },
    {
      id = "military_d30_gate_check", who = { blocs = { "military" } }, days = { 30, 9999 },
      stance = { "careful" }, tab = "ask", weight = 3, once = false, cooldownHours = 4,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4ddb54a855b994") or getText("IGUI_ALifeRU_4ddb54a855b994")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_784b8ee6cf9596") or getText("IGUI_ALifeRU_784b8ee6cf9596")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_d0cfd43ce59aa5") or getText("IGUI_ALifeRU_d0cfd43ce59aa5")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_3c18947c3a7645") or getText("IGUI_ALifeRU_3c18947c3a7645")), go = "clean", need = { unarmed = true } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_1431f8a153d0b4") or getText("IGUI_ALifeRU_1431f8a153d0b4")), go = "slung", need = { armed = true } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_91aa9ddb701eee") or getText("IGUI_ALifeRU_91aa9ddb701eee")), go = "before", need = { flag = "military_vet_known" } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_7fd0f316147856") or getText("IGUI_ALifeRU_7fd0f316147856")), go = "why" } } },
        clean = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_d912ae540807ae") or getText("IGUI_ALifeRU_d912ae540807ae")) }, next = "clean2" },
        clean2 = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_32a2e43ebe2d60") or getText("IGUI_ALifeRU_32a2e43ebe2d60")) }, effect = { rep = 2 }, finish = { afterMs = 3000 } },
        slung = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_1222f7e909a759") or getText("IGUI_ALifeRU_1222f7e909a759")) }, effect = { rep = 1 }, finish = { afterMs = 3000 } },
        before = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_5fa1bc1a5bc153") or getText("IGUI_ALifeRU_5fa1bc1a5bc153")) }, effect = { rep = 1 }, finish = { afterMs = 3000, mood = "warm" } },
        why = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_eaa6bb7fab541c") or getText("IGUI_ALifeRU_eaa6bb7fab541c")) }, finish = { afterMs = 3500, mood = "cold" } },
      },
    },
    {
      id = "military_d30_order_drop", who = { factions = { "alife_guard_remnants" } }, days = { 30, 9999 },
      stance = { "careful", "hostile" }, tab = "order", weight = 2, once = false, cooldownHours = 4,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_1dbb5dc5a26448") or getText("IGUI_ALifeRU_1dbb5dc5a26448")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_6a51f4e197dd67") or getText("IGUI_ALifeRU_6a51f4e197dd67")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_cbdb707a3ef0ee") or getText("IGUI_ALifeRU_cbdb707a3ef0ee")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_32e4e1836be83b") or getText("IGUI_ALifeRU_32e4e1836be83b")), go = "press", need = { armed = true } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_827d7b82a4b0b5") or getText("IGUI_ALifeRU_827d7b82a4b0b5")), go = "back" } } },
        press = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_530ad5ef3ea252") or getText("IGUI_ALifeRU_530ad5ef3ea252")) }, emote = "angry", next = "press2" },
        press2 = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b46d828099b4db") or getText("IGUI_ALifeRU_b46d828099b4db")) }, effect = { surrender = true, rep = -6, factionRep = -4 }, finish = { afterMs = 3000, mood = "cold" } },
        back = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_d7eae3ef2cfdbb") or getText("IGUI_ALifeRU_d7eae3ef2cfdbb")) }, effect = { rep = -2 }, finish = { afterMs = 3000, mood = "cold" } },
      },
    },
    {
      id = "military_d30_task_meds_infirmary", who = { blocs = { "military" }, professions = { "medic", "corpsman", "orderly", "medical officer" } }, days = { 30, 9999 },
      stance = { "friendly", "neutral" }, tab = "task", weight = 2, once = false, cooldownHours = 48,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_9f74577dea4ec0") or getText("IGUI_ALifeRU_9f74577dea4ec0")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ccb899d20bce16") or getText("IGUI_ALifeRU_ccb899d20bce16")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_adbeb944db1c9e") or getText("IGUI_ALifeRU_adbeb944db1c9e")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_8727142ad61329") or getText("IGUI_ALifeRU_8727142ad61329")), go = "done", need = { taskDone = "medicine" } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_88ca9a52e8dc83") or getText("IGUI_ALifeRU_88ca9a52e8dc83")), go = "yes", effect = { task = { id = "medicine", reward = "ammo_small" } } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_60b9466270779c") or getText("IGUI_ALifeRU_60b9466270779c")), go = "no" } } },
        yes = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_9209a5ea85186f") or getText("IGUI_ALifeRU_9209a5ea85186f")) }, finish = { afterMs = 2500 } },
        done = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_899893960f2ddc") or getText("IGUI_ALifeRU_899893960f2ddc")) }, emote = "smile", choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_817d82d6657066") or getText("IGUI_ALifeRU_817d82d6657066")), go = "paid", effect = { reward = "ammo_small", rep = 5 } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4f0795e55c869f") or getText("IGUI_ALifeRU_4f0795e55c869f")), effect = { negotiate = { skill = "charm", dc = 4, win = "win", lose = "lose" } } } } },
        paid = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_6fca7449f4d56f") or getText("IGUI_ALifeRU_6fca7449f4d56f")) }, effect = { memory = "military_medic_friend" }, finish = { afterMs = 3000, mood = "warm" } },
        win = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_433629ec5f5fa6") or getText("IGUI_ALifeRU_433629ec5f5fa6")) }, effect = { reward = "meds", rep = 3, memory = "military_medic_friend" }, finish = { afterMs = 3000 } },
        lose = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_18e70c60a0aa50") or getText("IGUI_ALifeRU_18e70c60a0aa50")) }, effect = { reward = "ammo_small" }, finish = { afterMs = 3000 } },
        no = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_1216a76afc2a9d") or getText("IGUI_ALifeRU_1216a76afc2a9d")) }, finish = { afterMs = 2000 } },
      },
    },
    {
      id = "military_d30_vet_rank", who = { blocs = { "military" } }, days = { 30, 9999 },
      stance = { "friendly", "neutral" }, tab = "ask", weight = 2, once = false, cooldownHours = 72,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_58e705304fa2cd") or getText("IGUI_ALifeRU_58e705304fa2cd")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_66870c12064fdf") or getText("IGUI_ALifeRU_66870c12064fdf")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_9d5cf0ac44ed9f") or getText("IGUI_ALifeRU_9d5cf0ac44ed9f")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f86b103d79664a") or getText("IGUI_ALifeRU_f86b103d79664a")), go = "real", need = { profession = "veteran" } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_81bbce4d2051ef") or getText("IGUI_ALifeRU_81bbce4d2051ef")), go = "word" } } },
        real = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_10ae735f75b4fa") or getText("IGUI_ALifeRU_10ae735f75b4fa")) }, emote = "angry", next = "real2" },
        real2 = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a370645cad92b0") or getText("IGUI_ALifeRU_a370645cad92b0")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_85325d86a97d96") or getText("IGUI_ALifeRU_85325d86a97d96")), go = "alone" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_8f1c671d5f4e3a") or getText("IGUI_ALifeRU_8f1c671d5f4e3a")), go = "maybe" } } },
        alone = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_73eefb0cdbeb86") or getText("IGUI_ALifeRU_73eefb0cdbeb86")) }, effect = { rep = 5, factionRep = 2, memory = "military_vet_known" }, finish = { afterMs = 3000, mood = "warm" } },
        maybe = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_7fb04f15794af5") or getText("IGUI_ALifeRU_7fb04f15794af5")) }, effect = { rep = 4, factionRep = 1, memory = "military_vet_known" }, finish = { afterMs = 3000, mood = "warm" } },
        word = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4415afc8612cd5") or getText("IGUI_ALifeRU_4415afc8612cd5")) }, finish = { afterMs = 2500 } },
      },
    },
    {
      id = "military_d30_outpost_contact", who = { blocs = { "military" } }, days = { 30, 9999 },
      stance = { "friendly", "neutral" }, tab = "ask", weight = 2, once = false, cooldownHours = 48, minRep = 10,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_d046567ba3b922") or getText("IGUI_ALifeRU_d046567ba3b922")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_d48b3e51ff89fd") or getText("IGUI_ALifeRU_d48b3e51ff89fd")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_251e9f77d50586") or getText("IGUI_ALifeRU_251e9f77d50586")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_17140694925e7d") or getText("IGUI_ALifeRU_17140694925e7d")), go = "mark" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_93e17e466c9c18") or getText("IGUI_ALifeRU_93e17e466c9c18")), go = "home", need = { rep = 25 } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_2d5cff023aaf41") or getText("IGUI_ALifeRU_2d5cff023aaf41")), go = "bye" } } },
        mark = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_8b1f8c207c6e65") or getText("IGUI_ALifeRU_8b1f8c207c6e65")) }, effect = { contact = "outpost", rep = 1 }, finish = { afterMs = 3000, mood = "warm" } },
        home = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_9e5e2aee0d8ba2") or getText("IGUI_ALifeRU_9e5e2aee0d8ba2")) }, effect = { contact = "home" }, finish = { afterMs = 3000, mood = "warm" } },
        bye = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_0a9e9060931454") or getText("IGUI_ALifeRU_0a9e9060931454")) }, finish = { afterMs = 2000 } },
      },
    },
    {
      id = "military_d30_trade_food", who = { factions = { "alife_guard_remnants", "alife_road_militia" } }, days = { 30, 9999 },
      stance = { "friendly", "neutral" }, tab = "trade", weight = 2, once = false, cooldownHours = 24,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_7e2bf818e13fa1") or getText("IGUI_ALifeRU_7e2bf818e13fa1")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_2f2aa962a9c63e") or getText("IGUI_ALifeRU_2f2aa962a9c63e")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_bf3a3d5256b05b") or getText("IGUI_ALifeRU_bf3a3d5256b05b")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_7d921296e16083") or getText("IGUI_ALifeRU_7d921296e16083")), go = "ammo", need = { item = "Base.TinnedBeans", count = 4 } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_2c670f59877828") or getText("IGUI_ALifeRU_2c670f59877828")), go = "meds", need = { item = "Base.TinnedBeans", count = 4 } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_539ac2b9212bfa") or getText("IGUI_ALifeRU_539ac2b9212bfa")), go = "no" } } },
        ammo = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_9f6f4a580cd0c0") or getText("IGUI_ALifeRU_9f6f4a580cd0c0")) }, effect = { take = { item = "Base.TinnedBeans", count = 4 }, give = { item = "Base.Bullets9mmBox", count = 1 } }, finish = { afterMs = 2500 } },
        meds = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_95e82b2f13304f") or getText("IGUI_ALifeRU_95e82b2f13304f")) }, effect = { take = { item = "Base.TinnedBeans", count = 4 }, give = { item = "Base.Bandage", count = 3 } }, finish = { afterMs = 2500 } },
        no = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f24e28a80b2d84") or getText("IGUI_ALifeRU_f24e28a80b2d84")) }, finish = { afterMs = 2000 } },
      },
    },
    {
      id = "military_d30_sf_mission", who = { factions = { "alife_sf_detachment", "alife_delta_detachment" } }, days = { 30, 9999 },
      stance = { "careful", "neutral" }, tab = "ask", weight = 2, once = false, cooldownHours = 48,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_7248f59950f021") or getText("IGUI_ALifeRU_7248f59950f021")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_761f9533a72b07") or getText("IGUI_ALifeRU_761f9533a72b07")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_d7aac8642221bd") or getText("IGUI_ALifeRU_d7aac8642221bd")) }, next = "s2" },
        s2 = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f4766dfed69449") or getText("IGUI_ALifeRU_f4766dfed69449")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_5de8bff95120bc") or getText("IGUI_ALifeRU_5de8bff95120bc")), go = "find" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_1d5459f6e759e4") or getText("IGUI_ALifeRU_1d5459f6e759e4")), go = "now" } } },
        find = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c61973c0439b1a") or getText("IGUI_ALifeRU_c61973c0439b1a")) }, emote = "look_away", finish = { afterMs = 3000 } },
        now = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4d89ee61d36459") or getText("IGUI_ALifeRU_4d89ee61d36459")) }, finish = { afterMs = 3000 } },
      },
    },
    {
      id = "military_d30_militia_battalion", who = { factions = { "alife_road_militia" } }, days = { 30, 9999 },
      stance = { "friendly", "neutral" }, tab = "ask", weight = 2, once = false, cooldownHours = 24,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ded4c02d2aaa4e") or getText("IGUI_ALifeRU_ded4c02d2aaa4e")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_147e4224d3f290") or getText("IGUI_ALifeRU_147e4224d3f290")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4bbc9ce7ec28a9") or getText("IGUI_ALifeRU_4bbc9ce7ec28a9")) }, next = "s2" },
        s2 = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_bc9c820f6f1bd4") or getText("IGUI_ALifeRU_bc9c820f6f1bd4")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c60beb64304580") or getText("IGUI_ALifeRU_c60beb64304580")), go = "fair" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_afac064607e1c7") or getText("IGUI_ALifeRU_afac064607e1c7")), go = "tax" } } },
        fair = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4577e80ceeeb5d") or getText("IGUI_ALifeRU_4577e80ceeeb5d")) }, finish = { afterMs = 3000 } },
        tax = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f29c0962b869cd") or getText("IGUI_ALifeRU_f29c0962b869cd")) }, emote = "laugh", finish = { afterMs = 3000 } },
      },
    },
    {
      id = "military_d30_order_release", who = { factions = { "alife_guard_remnants" } }, days = { 30, 9999 },
      stance = { "neutral", "careful" }, tab = "order", weight = 1, once = false, cooldownHours = 48,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_d899122891782c") or getText("IGUI_ALifeRU_d899122891782c")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_2eb010b3cacd1a") or getText("IGUI_ALifeRU_2eb010b3cacd1a")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_0d6c7548a27cfb") or getText("IGUI_ALifeRU_0d6c7548a27cfb")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c4f435982421c5") or getText("IGUI_ALifeRU_c4f435982421c5")), go = "long" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_752e0612d4a544") or getText("IGUI_ALifeRU_752e0612d4a544")), go = "slave" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_6f64855c332296") or getText("IGUI_ALifeRU_6f64855c332296")), go = "pay", need = { item = "Base.TinnedBeans", count = 6 } } } },
        long = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_9a0c0da9f27070") or getText("IGUI_ALifeRU_9a0c0da9f27070")) }, finish = { afterMs = 3000 } },
        slave = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_d762d8e7f8519c") or getText("IGUI_ALifeRU_d762d8e7f8519c")) }, emote = "angry", effect = { rep = -2 }, finish = { afterMs = 3000, mood = "cold" } },
        pay = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_e7548d6b652173") or getText("IGUI_ALifeRU_e7548d6b652173")) }, effect = { take = { item = "Base.TinnedBeans", count = 6 }, rep = 4 }, finish = { afterMs = 3500, mood = "warm" } },
      },
    },
    {
      id = "military_d30_task_horde_edge", who = { blocs = { "military" } }, days = { 30, 9999 },
      stance = { "friendly", "neutral" }, tab = "task", weight = 2, once = false, cooldownHours = 24,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_1f2f887fa0195e") or getText("IGUI_ALifeRU_1f2f887fa0195e")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ed750090076690") or getText("IGUI_ALifeRU_ed750090076690")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_64b2c7781a647a") or getText("IGUI_ALifeRU_64b2c7781a647a")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_3de00ff3701d66") or getText("IGUI_ALifeRU_3de00ff3701d66")), go = "done", need = { taskDone = "kill_zeds" } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ffb1f0026a1640") or getText("IGUI_ALifeRU_ffb1f0026a1640")), go = "yes", effect = { task = { id = "kill_zeds", count = 20, reward = "ammo_small" } } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_e537e0ec90c0de") or getText("IGUI_ALifeRU_e537e0ec90c0de")), go = "no" } } },
        yes = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_356ac79f74921c") or getText("IGUI_ALifeRU_356ac79f74921c")) }, finish = { afterMs = 2500 } },
        done = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_964a235c63c317") or getText("IGUI_ALifeRU_964a235c63c317")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_e9a932c007f001") or getText("IGUI_ALifeRU_e9a932c007f001")), go = "paid", effect = { reward = "ammo_small", rep = 3 } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f4640a9db3341d") or getText("IGUI_ALifeRU_f4640a9db3341d")), effect = { negotiate = { skill = "charm", dc = 5, win = "win", lose = "lose" } } } } },
        paid = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_9e44c2d68f0485") or getText("IGUI_ALifeRU_9e44c2d68f0485")) }, finish = { afterMs = 2500 } },
        win = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_982a9db3065ad7") or getText("IGUI_ALifeRU_982a9db3065ad7")) }, effect = { reward = "pistol_m9", rep = 2 }, finish = { afterMs = 3000 } },
        lose = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_2534fbf971c583") or getText("IGUI_ALifeRU_2534fbf971c583")) }, effect = { reward = "ammo_small" }, finish = { afterMs = 2500 } },
        no = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_066d002ad1cc66") or getText("IGUI_ALifeRU_066d002ad1cc66")) }, finish = { afterMs = 2000 } },
      },
    },
    {
      id = "military_d30_info_horde", who = { blocs = { "military" } }, days = { 30, 9999 },
      stance = { "friendly", "neutral", "careful" }, tab = "info", weight = 2, once = false, cooldownHours = 12,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c5a39f0ab58669") or getText("IGUI_ALifeRU_c5a39f0ab58669")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_d81c4c47b95cbe") or getText("IGUI_ALifeRU_d81c4c47b95cbe")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_57e5191c26a9c1") or getText("IGUI_ALifeRU_57e5191c26a9c1")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_299429fc45d81c") or getText("IGUI_ALifeRU_299429fc45d81c")), go = "huge" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_5c6e1c818cdb48") or getText("IGUI_ALifeRU_5c6e1c818cdb48")), go = "away" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4ae8feb8653fe2") or getText("IGUI_ALifeRU_4ae8feb8653fe2")), go = "know" } } },
        huge = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_67333351a3ddb6") or getText("IGUI_ALifeRU_67333351a3ddb6")) }, emote = "scared", effect = { rep = 3, factionRep = 2 }, finish = { afterMs = 3000 } },
        away = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_2ead59b77922be") or getText("IGUI_ALifeRU_2ead59b77922be")) }, effect = { rep = 2, factionRep = 1 }, finish = { afterMs = 3000 } },
        know = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_791ab9c9a78798") or getText("IGUI_ALifeRU_791ab9c9a78798")) }, effect = { rep = 2 }, finish = { afterMs = 2500, mood = "warm" } },
      },
    },
    {
      id = "military_d30_raid_heard", who = { blocs = { "military" } }, days = { 30, 9999 },
      stance = { "friendly", "neutral" }, tab = "ask", weight = 2, once = false, cooldownHours = 24,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_cfa29ad388f82c") or getText("IGUI_ALifeRU_cfa29ad388f82c")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_92c0e8b34b9e51") or getText("IGUI_ALifeRU_92c0e8b34b9e51")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4929d4a96a3fa4") or getText("IGUI_ALifeRU_4929d4a96a3fa4")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_3c9f96e596d31d") or getText("IGUI_ALifeRU_3c9f96e596d31d")), go = "settle" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_3fdeb307cc83da") or getText("IGUI_ALifeRU_3fdeb307cc83da")), go = "answer" } } },
        settle = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_9b844203e8a5c8") or getText("IGUI_ALifeRU_9b844203e8a5c8")) }, emote = "sigh", finish = { afterMs = 3000 } },
        answer = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_6af33de6b96921") or getText("IGUI_ALifeRU_6af33de6b96921")) }, finish = { afterMs = 3000 } },
      },
    },
    {
      id = "military_d60_warlord_toll", who = { blocs = { "military" } }, days = { 60, 9999 },
      stance = { "careful", "hostile" }, tab = "order", weight = 2, once = false, cooldownHours = 4,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_dbe440531bc8ad") or getText("IGUI_ALifeRU_dbe440531bc8ad")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4e50cac94b21c6") or getText("IGUI_ALifeRU_4e50cac94b21c6")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_0d9b8ec984ed44") or getText("IGUI_ALifeRU_0d9b8ec984ed44")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_5534fae029589c") or getText("IGUI_ALifeRU_5534fae029589c")), go = "pay", need = { item = "Base.TinnedBeans", count = 3 } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_9d28df6dfe745c") or getText("IGUI_ALifeRU_9d28df6dfe745c")), go = "kneel" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_dbf474c6452072") or getText("IGUI_ALifeRU_dbf474c6452072")), go = "who" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_01efb5e432b05b") or getText("IGUI_ALifeRU_01efb5e432b05b")), go = "back" } } },
        pay = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ff1a392d844bca") or getText("IGUI_ALifeRU_ff1a392d844bca")) }, effect = { take = { item = "Base.TinnedBeans", count = 3 } }, finish = { afterMs = 2500, mood = "cold" } },
        kneel = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_2fd2e70462ab89") or getText("IGUI_ALifeRU_2fd2e70462ab89")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_689971da34af2e") or getText("IGUI_ALifeRU_689971da34af2e")), go = "pay", need = { item = "Base.TinnedBeans", count = 3 } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_aa66bcdef19160") or getText("IGUI_ALifeRU_aa66bcdef19160")), go = "back" } } },
        who = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_2aa0d97760abc7") or getText("IGUI_ALifeRU_2aa0d97760abc7")) }, finish = { afterMs = 3000 } },
        back = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_9a31cc4d3d45d6") or getText("IGUI_ALifeRU_9a31cc4d3d45d6")) }, finish = { afterMs = 2500, mood = "cold" } },
      },
    },
    {
      id = "military_d60_colonel", who = { blocs = { "military" } }, days = { 60, 9999 },
      stance = { "neutral", "careful" }, tab = "ask", weight = 2, once = false, cooldownHours = 24,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_e105a8bce223fd") or getText("IGUI_ALifeRU_e105a8bce223fd")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_54148f64dc25db") or getText("IGUI_ALifeRU_54148f64dc25db")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_dccc2b9ee7ff2c") or getText("IGUI_ALifeRU_dccc2b9ee7ff2c")) }, next = "s2" },
        s2 = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_98337d8caaf977") or getText("IGUI_ALifeRU_98337d8caaf977")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_992d47c28ad990") or getText("IGUI_ALifeRU_992d47c28ad990")), go = "fan" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_1bc653e57e4217") or getText("IGUI_ALifeRU_1bc653e57e4217")), go = "good" } } },
        fan = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_33804bb41588f6") or getText("IGUI_ALifeRU_33804bb41588f6")) }, emote = "look_away", finish = { afterMs = 3000 } },
        good = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_6cfcab9219808e") or getText("IGUI_ALifeRU_6cfcab9219808e")) }, finish = { afterMs = 3000, mood = "cold" } },
      },
    },
    {
      id = "military_d60_ghost", who = { blocs = { "military" } }, days = { 60, 9999 },
      stance = { "friendly", "neutral" }, tab = "ask", weight = 3, once = false, cooldownHours = 24,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_685a7f18c0df2b") or getText("IGUI_ALifeRU_685a7f18c0df2b")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_0d0bc1923a12f5") or getText("IGUI_ALifeRU_0d0bc1923a12f5")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_745babbd5ff9ef") or getText("IGUI_ALifeRU_745babbd5ff9ef")) }, next = "s2" },
        s2 = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_331b34000fcb50") or getText("IGUI_ALifeRU_331b34000fcb50")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_114a00e48615b4") or getText("IGUI_ALifeRU_114a00e48615b4")), go = "keep" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_5e6586687483b7") or getText("IGUI_ALifeRU_5e6586687483b7")), go = "part" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_fd21130dffa6d8") or getText("IGUI_ALifeRU_fd21130dffa6d8")), go = "enough" } } },
        keep = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f50c9564386758") or getText("IGUI_ALifeRU_f50c9564386758")) }, emote = "sigh", finish = { afterMs = 3500 } },
        part = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_722949438f5cf0") or getText("IGUI_ALifeRU_722949438f5cf0")) }, finish = { afterMs = 3000 } },
        enough = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_5f407aa6f7a466") or getText("IGUI_ALifeRU_5f407aa6f7a466")) }, emote = "smile", effect = { rep = 2 }, finish = { afterMs = 3000, mood = "warm" } },
      },
    },
    {
      id = "military_d60_hermit", who = { factions = { "alife_deserters", "alife_guard_remnants" } }, days = { 60, 9999 },
      stance = { "neutral", "careful" }, tab = "ask", weight = 2, once = false, cooldownHours = 48,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_cb87aa7e8649a9") or getText("IGUI_ALifeRU_cb87aa7e8649a9")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4d13d6747b69f2") or getText("IGUI_ALifeRU_4d13d6747b69f2")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_913a0e474c85ed") or getText("IGUI_ALifeRU_913a0e474c85ed")) }, next = "s2" },
        s2 = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_d90b730e614c0e") or getText("IGUI_ALifeRU_d90b730e614c0e")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_0f61bf8aae04e9") or getText("IGUI_ALifeRU_0f61bf8aae04e9")), go = "sorry" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f9426a51e599e1") or getText("IGUI_ALifeRU_f9426a51e599e1")), go = "company" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_683d0461e20d76") or getText("IGUI_ALifeRU_683d0461e20d76")), go = "leave" } } },
        sorry = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4dba39b2e903dc") or getText("IGUI_ALifeRU_4dba39b2e903dc")) }, finish = { afterMs = 3000 } },
        company = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_1b716c6b437de0") or getText("IGUI_ALifeRU_1b716c6b437de0")) }, emote = "smile", effect = { rep = 2 }, finish = { afterMs = 3000, mood = "warm" } },
        leave = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c9a7ec1b06b4df") or getText("IGUI_ALifeRU_c9a7ec1b06b4df")) }, finish = { afterMs = 2500 } },
      },
    },
    {
      id = "military_d60_task_tribute", who = { blocs = { "military" } }, days = { 60, 9999 },
      stance = { "neutral", "careful" }, tab = "task", weight = 2, once = false, cooldownHours = 72,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_62e42ae0b129ef") or getText("IGUI_ALifeRU_62e42ae0b129ef")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_dad46df9ebb979") or getText("IGUI_ALifeRU_dad46df9ebb979")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_0d35092db72313") or getText("IGUI_ALifeRU_0d35092db72313")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b37686d91c1ee3") or getText("IGUI_ALifeRU_b37686d91c1ee3")), go = "done", need = { taskDone = "fetch_item" } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_7c849f60039f5f") or getText("IGUI_ALifeRU_7c849f60039f5f")), go = "ask" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_5f9b7b140f69ba") or getText("IGUI_ALifeRU_5f9b7b140f69ba")), go = "no" } } },
        ask = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_e4d6f89e41477b") or getText("IGUI_ALifeRU_e4d6f89e41477b")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b6beb431109aae") or getText("IGUI_ALifeRU_b6beb431109aae")), go = "yes", effect = { task = { id = "fetch_item", item = "Base.TinnedBeans", count = 10, reward = "ammo_small" } } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_711020310d7087") or getText("IGUI_ALifeRU_711020310d7087")), go = "no" } } },
        yes = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_5c7d08c4923c8d") or getText("IGUI_ALifeRU_5c7d08c4923c8d")) }, finish = { afterMs = 2500 } },
        done = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_1e65463878d4fd") or getText("IGUI_ALifeRU_1e65463878d4fd")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ba2a6af9633275") or getText("IGUI_ALifeRU_ba2a6af9633275")), go = "paid", effect = { reward = "ammo_small", rep = 3, factionRep = 2 } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_736980b69bcc19") or getText("IGUI_ALifeRU_736980b69bcc19")), effect = { negotiate = { skill = "charm", dc = 6, win = "win", lose = "lose" } } } } },
        paid = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_672e229c6b499e") or getText("IGUI_ALifeRU_672e229c6b499e")) }, finish = { afterMs = 3000 } },
        win = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_cb878db5c3a46d") or getText("IGUI_ALifeRU_cb878db5c3a46d")) }, effect = { reward = "pistol_1911", rep = 2 }, finish = { afterMs = 3000 } },
        lose = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_d43bfe93f4ea35") or getText("IGUI_ALifeRU_d43bfe93f4ea35")) }, effect = { reward = "ammo_small" }, finish = { afterMs = 3000, mood = "cold" } },
        no = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_e4873e3a992d1e") or getText("IGUI_ALifeRU_e4873e3a992d1e")) }, finish = { afterMs = 2500, mood = "cold" } },
      },
    },
    {
      id = "military_d60_task_hunt", who = { blocs = { "military" } }, days = { 60, 9999 },
      stance = { "friendly", "neutral" }, tab = "task", weight = 2, once = false, cooldownHours = 24,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_42dbc64fa57499") or getText("IGUI_ALifeRU_42dbc64fa57499")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_65e160574ef694") or getText("IGUI_ALifeRU_65e160574ef694")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_55524f4dd5601f") or getText("IGUI_ALifeRU_55524f4dd5601f")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_785a89855e3c30") or getText("IGUI_ALifeRU_785a89855e3c30")), go = "done", need = { taskDone = "kill_zeds" } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a636e85c9a6565") or getText("IGUI_ALifeRU_a636e85c9a6565")), go = "yes", effect = { task = { id = "kill_zeds", count = 20, reward = "ammo_small" } } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_3c0a0e5b7fcd88") or getText("IGUI_ALifeRU_3c0a0e5b7fcd88")), go = "no" } } },
        yes = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_08a4590a5bf1a7") or getText("IGUI_ALifeRU_08a4590a5bf1a7")) }, finish = { afterMs = 2500 } },
        done = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_002f405328b66a") or getText("IGUI_ALifeRU_002f405328b66a")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a60695a136d6e4") or getText("IGUI_ALifeRU_a60695a136d6e4")), go = "paid", effect = { reward = "ammo_small", rep = 3 } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_d25f5648605ca7") or getText("IGUI_ALifeRU_d25f5648605ca7")), effect = { negotiate = { skill = "charm", dc = 5, win = "win", lose = "lose" } } } } },
        paid = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_1d501b80b0ab89") or getText("IGUI_ALifeRU_1d501b80b0ab89")) }, finish = { afterMs = 2500 } },
        win = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_5480e6ed8f98de") or getText("IGUI_ALifeRU_5480e6ed8f98de")) }, effect = { reward = "pistol_m9", rep = 2 }, finish = { afterMs = 3000 } },
        lose = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b513e1b2ee7e54") or getText("IGUI_ALifeRU_b513e1b2ee7e54")) }, effect = { reward = "ammo_small" }, finish = { afterMs = 2500 } },
        no = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a010b1ceeb5ae9") or getText("IGUI_ALifeRU_a010b1ceeb5ae9")) }, finish = { afterMs = 2000 } },
      },
    },
    {
      id = "military_d60_task_brother", who = { blocs = { "military" } }, days = { 60, 9999 },
      stance = { "friendly" }, tab = "task", weight = 2, once = false, cooldownHours = 72,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_47ae4d3a76a747") or getText("IGUI_ALifeRU_47ae4d3a76a747")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a8d9252f5d90ba") or getText("IGUI_ALifeRU_a8d9252f5d90ba")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_e9fe2d1ccc1664") or getText("IGUI_ALifeRU_e9fe2d1ccc1664")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_1d7adfac51c6f3") or getText("IGUI_ALifeRU_1d7adfac51c6f3")), go = "done", need = { taskDone = "find_person" } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b3b3e89aa71440") or getText("IGUI_ALifeRU_b3b3e89aa71440")), go = "ask" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_3bc5a8be06da70") or getText("IGUI_ALifeRU_3bc5a8be06da70")), go = "harsh" } } },
        harsh = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c79b80769c0229") or getText("IGUI_ALifeRU_c79b80769c0229")) }, emote = "angry", choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ded8cc58bfce6f") or getText("IGUI_ALifeRU_ded8cc58bfce6f")), go = "ask" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_54c4d474468400") or getText("IGUI_ALifeRU_54c4d474468400")), go = "no" } } },
        ask = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_6cab3f2d291e21") or getText("IGUI_ALifeRU_6cab3f2d291e21")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_97cf2ce8baf54a") or getText("IGUI_ALifeRU_97cf2ce8baf54a")), go = "yes", effect = { task = { id = "find_person", reward = "ammo_small" } } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_433feac94264dd") or getText("IGUI_ALifeRU_433feac94264dd")), go = "no" } } },
        yes = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_00fa33248346fa") or getText("IGUI_ALifeRU_00fa33248346fa")) }, finish = { afterMs = 3000, mood = "warm" } },
        done = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_05e986f7191b0a") or getText("IGUI_ALifeRU_05e986f7191b0a")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_26386d54d68576") or getText("IGUI_ALifeRU_26386d54d68576")) }, emote = "cry", next = "done2" },
        done2 = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4f03c9a5d85aa9") or getText("IGUI_ALifeRU_4f03c9a5d85aa9")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_816ae9182cfc2c") or getText("IGUI_ALifeRU_816ae9182cfc2c")), go = "paid", effect = { reward = "ammo_small", rep = 6 } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_15e2f7a9943b19") or getText("IGUI_ALifeRU_15e2f7a9943b19")), effect = { negotiate = { skill = "charm", dc = 6, win = "win", lose = "lose" } } } } },
        paid = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ef6278e8f916eb") or getText("IGUI_ALifeRU_ef6278e8f916eb")) }, finish = { afterMs = 3500, mood = "warm" } },
        win = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_d38a1eb54e47a2") or getText("IGUI_ALifeRU_d38a1eb54e47a2")) }, effect = { reward = "pistol_1911", rep = 2 }, finish = { afterMs = 3500 } },
        lose = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_cde68dd04a035e") or getText("IGUI_ALifeRU_cde68dd04a035e")) }, effect = { reward = "ammo_small" }, finish = { afterMs = 3000, mood = "cold" } },
        no = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_88dbefaed32c16") or getText("IGUI_ALifeRU_88dbefaed32c16")) }, emote = "look_away", finish = { afterMs = 2000 } },
      },
    },
    {
      id = "military_d60_trade_guns", who = { blocs = { "military" } }, days = { 60, 9999 },
      stance = { "neutral", "friendly" }, tab = "trade", weight = 2, once = false, cooldownHours = 24,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a154d3d3165b1a") or getText("IGUI_ALifeRU_a154d3d3165b1a")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_e06c11f28feb52") or getText("IGUI_ALifeRU_e06c11f28feb52")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_04467bafe36de5") or getText("IGUI_ALifeRU_04467bafe36de5")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f6c9409ee1da67") or getText("IGUI_ALifeRU_f6c9409ee1da67")), go = "rifle", need = { item = "Base.Antibiotics", count = 1 } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_095f66dadc4142") or getText("IGUI_ALifeRU_095f66dadc4142")), go = "pistol", need = { item = "Base.TinnedBeans", count = 10 } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b900db7a0550b6") or getText("IGUI_ALifeRU_b900db7a0550b6")), go = "no" } } },
        rifle = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_dc5d41dfb31b29") or getText("IGUI_ALifeRU_dc5d41dfb31b29")) }, effect = { take = { item = "Base.Antibiotics", count = 1 }, give = { item = "Base.556Box", count = 2 } }, finish = { afterMs = 2500 } },
        pistol = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_caf231231ac470") or getText("IGUI_ALifeRU_caf231231ac470")) }, effect = { take = { item = "Base.TinnedBeans", count = 10 }, give = { item = "Base.Pistol2", count = 1 } }, finish = { afterMs = 3000 } },
        no = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b3da41685fd1a8") or getText("IGUI_ALifeRU_b3da41685fd1a8")) }, finish = { afterMs = 2000 } },
      },
    },
    {
      id = "military_d60_order_stand_down", who = { blocs = { "military" } }, days = { 60, 9999 },
      stance = { "careful", "hostile" }, tab = "order", weight = 1, once = false, cooldownHours = 12,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b2f9c2ebc7d826") or getText("IGUI_ALifeRU_b2f9c2ebc7d826")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_2262af6b221739") or getText("IGUI_ALifeRU_2262af6b221739")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_14d18b66145c1f") or getText("IGUI_ALifeRU_14d18b66145c1f")) }, emote = "angry", choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_386e6e6fddba8f") or getText("IGUI_ALifeRU_386e6e6fddba8f")), go = "rob" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_0a20d39f5970a7") or getText("IGUI_ALifeRU_0a20d39f5970a7")), go = "surv" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_40d2d8a8c1c98b") or getText("IGUI_ALifeRU_40d2d8a8c1c98b")), go = "forget" } } },
        rob = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_1c0cf11f092559") or getText("IGUI_ALifeRU_1c0cf11f092559")) }, effect = { rep = -3 }, finish = { afterMs = 3000, mood = "cold" } },
        surv = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_81ea4921714037") or getText("IGUI_ALifeRU_81ea4921714037")) }, effect = { rep = 3 }, finish = { afterMs = 3000 } },
        forget = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_fa92f569921e70") or getText("IGUI_ALifeRU_fa92f569921e70")) }, finish = { afterMs = 2000 } },
      },
    },
    {
      id = "military_d60_cordon_rust", who = { blocs = { "military" } }, days = { 60, 9999 },
      stance = { "friendly", "neutral" }, tab = "info", weight = 2, once = false, cooldownHours = 24,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_af2958b38dcae3") or getText("IGUI_ALifeRU_af2958b38dcae3")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_573a1db30a21a8") or getText("IGUI_ALifeRU_573a1db30a21a8")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ecd05b30a41a99") or getText("IGUI_ALifeRU_ecd05b30a41a99")) }, next = "s2" },
        s2 = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_770993f66d64c4") or getText("IGUI_ALifeRU_770993f66d64c4")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a9ec45f2c6a5e2") or getText("IGUI_ALifeRU_a9ec45f2c6a5e2")), go = "miss" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b85e0953425a9c") or getText("IGUI_ALifeRU_b85e0953425a9c")), go = "job" } } },
        miss = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_fb056ff99aeb9a") or getText("IGUI_ALifeRU_fb056ff99aeb9a")) }, emote = "look_away", finish = { afterMs = 3000 } },
        job = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_98ce3fcf88cb51") or getText("IGUI_ALifeRU_98ce3fcf88cb51")) }, finish = { afterMs = 3000 } },
      },
    },
    {
      id = "military_d60_how_it_ended", who = { blocs = { "military" } }, days = { 60, 9999 },
      stance = { "friendly" }, tab = "ask", weight = 2, once = false, cooldownHours = 48, minRep = 10,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_e31ab2bf3fa78b") or getText("IGUI_ALifeRU_e31ab2bf3fa78b")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_7e7fbb5a61b440") or getText("IGUI_ALifeRU_7e7fbb5a61b440")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_0997c8419fb22f") or getText("IGUI_ALifeRU_0997c8419fb22f")) }, next = "s2" },
        s2 = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c2a52a3e2902e5") or getText("IGUI_ALifeRU_c2a52a3e2902e5")) }, next = "s3" },
        s3 = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a1124b39ef195c") or getText("IGUI_ALifeRU_a1124b39ef195c")) }, emote = "sigh", choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_d631cf976d31c0") or getText("IGUI_ALifeRU_d631cf976d31c0")), go = "could" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_5036c90360103a") or getText("IGUI_ALifeRU_5036c90360103a")), go = "where" } } },
        could = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_28397543917261") or getText("IGUI_ALifeRU_28397543917261")) }, effect = { rep = 2 }, finish = { afterMs = 3000, mood = "warm" } },
        where = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_894bcaf07af7e0") or getText("IGUI_ALifeRU_894bcaf07af7e0")) }, finish = { afterMs = 2500 } },
      },
    },
    {
      id = "military_d60_rotors", who = { blocs = { "military" } }, days = { 60, 9999 },
      stance = { "friendly", "neutral" }, tab = "ask", weight = 2, once = false, cooldownHours = 24,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_5759c2aeae6061") or getText("IGUI_ALifeRU_5759c2aeae6061")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_87f0016aa4aca5") or getText("IGUI_ALifeRU_87f0016aa4aca5")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c00027551a6f2e") or getText("IGUI_ALifeRU_c00027551a6f2e")) }, next = "s2" },
        s2 = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_8d0c4682dc7e94") or getText("IGUI_ALifeRU_8d0c4682dc7e94")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_6d630b6a4cf941") or getText("IGUI_ALifeRU_6d630b6a4cf941")), go = "hope" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_0883ce00abdfc8") or getText("IGUI_ALifeRU_0883ce00abdfc8")), go = "loot" } } },
        hope = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_7ffef4fdd9bf5a") or getText("IGUI_ALifeRU_7ffef4fdd9bf5a")) }, finish = { afterMs = 3000 } },
        loot = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_6bc77f34be67a0") or getText("IGUI_ALifeRU_6bc77f34be67a0")) }, finish = { afterMs = 2500 } },
      },
    },
    {
      id = "military_d60_outpost", who = { blocs = { "military" } }, days = { 60, 9999 },
      stance = { "friendly", "neutral" }, tab = "ask", weight = 2, once = false, cooldownHours = 48,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4cdfeeb444789b") or getText("IGUI_ALifeRU_4cdfeeb444789b")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_e89486d7b2dafd") or getText("IGUI_ALifeRU_e89486d7b2dafd")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_22c897ce74ada2") or getText("IGUI_ALifeRU_22c897ce74ada2")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_042271c0cd3327") or getText("IGUI_ALifeRU_042271c0cd3327")), go = "mark" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_5827a0e385d4f1") or getText("IGUI_ALifeRU_5827a0e385d4f1")), go = "why" } } },
        mark = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_0c77dd33acb1ea") or getText("IGUI_ALifeRU_0c77dd33acb1ea")) }, effect = { contact = "outpost", rep = 1 }, finish = { afterMs = 3000, mood = "warm" } },
        why = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_e4bf7244a5ace0") or getText("IGUI_ALifeRU_e4bf7244a5ace0")) }, finish = { afterMs = 2500 } },
      },
    },
    {
      id = "military_d60_vet_old", who = { blocs = { "military" } }, days = { 60, 9999 },
      stance = { "friendly", "neutral", "careful" }, tab = "ask", weight = 2, once = false, cooldownHours = 72,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_dd75c3d8435c7a") or getText("IGUI_ALifeRU_dd75c3d8435c7a")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_3c962c36db6fed") or getText("IGUI_ALifeRU_3c962c36db6fed")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_11c38a670d12e0") or getText("IGUI_ALifeRU_11c38a670d12e0")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_23614a73b250c2") or getText("IGUI_ALifeRU_23614a73b250c2")), go = "real", need = { profession = "veteran" } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_8f6408593e54ec") or getText("IGUI_ALifeRU_8f6408593e54ec")), go = "counts" } } },
        real = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_163a907018c166") or getText("IGUI_ALifeRU_163a907018c166")) }, next = "real2" },
        real2 = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_66b5cba6c200db") or getText("IGUI_ALifeRU_66b5cba6c200db")) }, effect = { rep = 4, memory = "military_vet_known" }, finish = { afterMs = 3000, mood = "warm" } },
        counts = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c1aceeed98a310") or getText("IGUI_ALifeRU_c1aceeed98a310")) }, finish = { afterMs = 2500 } },
      },
    },
    {
      id = "military_d60_surrender", who = { blocs = { "military" } }, days = { 60, 9999 },
      stance = { "hostile", "careful" }, tab = "order", weight = 2, once = false, cooldownHours = 4,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_feda2cc8f168ad") or getText("IGUI_ALifeRU_feda2cc8f168ad")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4f0462a970f50f") or getText("IGUI_ALifeRU_4f0462a970f50f")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_639e3abce8073e") or getText("IGUI_ALifeRU_639e3abce8073e")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_85607a046aa1d7") or getText("IGUI_ALifeRU_85607a046aa1d7")), go = "soft", need = { armed = true } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_90be1fcaa45397") or getText("IGUI_ALifeRU_90be1fcaa45397")), go = "hard", need = { armed = true } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a49872801a2add") or getText("IGUI_ALifeRU_a49872801a2add")), go = "back" } } },
        soft = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f35d1dc7f2e8f4") or getText("IGUI_ALifeRU_f35d1dc7f2e8f4")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f2c657d7cf8cc6") or getText("IGUI_ALifeRU_f2c657d7cf8cc6")), go = "tired" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c5ef417b49af0a") or getText("IGUI_ALifeRU_c5ef417b49af0a")), go = "hard" } } },
        tired = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_6da0d6b8f68cde") or getText("IGUI_ALifeRU_6da0d6b8f68cde")) }, emote = "cry", effect = { surrender = true, rep = 2 }, finish = { afterMs = 3500 } },
        hard = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_897a844b87a730") or getText("IGUI_ALifeRU_897a844b87a730")) }, effect = { surrender = true, rep = -3 }, finish = { afterMs = 3000, mood = "cold" } },
        back = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_efc8cc0f68f3db") or getText("IGUI_ALifeRU_efc8cc0f68f3db")) }, finish = { afterMs = 2000 } },
      },
    },
    {
      id = "military_d60_task_medicine", who = { blocs = { "military" } }, days = { 60, 9999 },
      stance = { "friendly", "neutral" }, tab = "task", weight = 2, once = false, cooldownHours = 72,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f49d086c65c492") or getText("IGUI_ALifeRU_f49d086c65c492")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_fd4c0ec456b0e8") or getText("IGUI_ALifeRU_fd4c0ec456b0e8")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ae445449590afa") or getText("IGUI_ALifeRU_ae445449590afa")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f903e5c1bb7f23") or getText("IGUI_ALifeRU_f903e5c1bb7f23")), go = "done", need = { taskDone = "medicine" } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_575984d9c5c103") or getText("IGUI_ALifeRU_575984d9c5c103")), go = "yes", effect = { task = { id = "medicine", reward = "ammo_small" } } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_cd935b31a69404") or getText("IGUI_ALifeRU_cd935b31a69404")), go = "see" } } },
        see = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_5afa96c6961923") or getText("IGUI_ALifeRU_5afa96c6961923")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_75247a2b267b1d") or getText("IGUI_ALifeRU_75247a2b267b1d")), go = "yes", effect = { task = { id = "medicine", reward = "ammo_small" } } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_e5012b60f12743") or getText("IGUI_ALifeRU_e5012b60f12743")), go = "no" } } },
        yes = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_3c5f84e47f7ecd") or getText("IGUI_ALifeRU_3c5f84e47f7ecd")) }, finish = { afterMs = 3000 } },
        done = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a175adff33369d") or getText("IGUI_ALifeRU_a175adff33369d")) }, emote = "smile", choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_10ce2677377d2c") or getText("IGUI_ALifeRU_10ce2677377d2c")), go = "paid", effect = { reward = "ammo_small", rep = 6 } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b66de79eb1d0a9") or getText("IGUI_ALifeRU_b66de79eb1d0a9")), effect = { negotiate = { skill = "charm", dc = 5, win = "win", lose = "lose" } } } } },
        paid = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_12910bdb9bbff5") or getText("IGUI_ALifeRU_12910bdb9bbff5")) }, finish = { afterMs = 3000, mood = "warm" } },
        win = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_5c26d5670be26c") or getText("IGUI_ALifeRU_5c26d5670be26c")) }, effect = { reward = "pistol_m9", rep = 3 }, finish = { afterMs = 3000 } },
        lose = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_63d20131678db1") or getText("IGUI_ALifeRU_63d20131678db1")) }, effect = { reward = "ammo_small" }, finish = { afterMs = 3000 } },
        no = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b5781457448628") or getText("IGUI_ALifeRU_b5781457448628")) }, emote = "sigh", finish = { afterMs = 2000 } },
      },
    },
    {
      id = "military_d60_flag_patch", who = { blocs = { "military" } }, days = { 60, 9999 },
      stance = { "friendly", "neutral" }, tab = "ask", weight = 1, once = false, cooldownHours = 48,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_13edbf21cf5132") or getText("IGUI_ALifeRU_13edbf21cf5132")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_9eb17c47c21dd7") or getText("IGUI_ALifeRU_9eb17c47c21dd7")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_e8bac5be0c44a5") or getText("IGUI_ALifeRU_e8bac5be0c44a5")) }, next = "s2" },
        s2 = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a47ed6ce61dd03") or getText("IGUI_ALifeRU_a47ed6ce61dd03")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_add4da54fda0ac") or getText("IGUI_ALifeRU_add4da54fda0ac")), go = "swear" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_0447e5e10d8ae5") or getText("IGUI_ALifeRU_0447e5e10d8ae5")), go = "nothing" } } },
        swear = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4077e687f85651") or getText("IGUI_ALifeRU_4077e687f85651")) }, effect = { rep = 2 }, finish = { afterMs = 3000, mood = "warm" } },
        nothing = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f43e5ba620077a") or getText("IGUI_ALifeRU_f43e5ba620077a")) }, finish = { afterMs = 3000 } },
      },
    },
    {
      id = "military_d60_real_name", who = { blocs = { "military" } }, days = { 60, 9999 },
      stance = { "friendly" }, tab = "ask", weight = 1, once = false, cooldownHours = 72, minRep = 15,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_cdf571112e9610") or getText("IGUI_ALifeRU_cdf571112e9610")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_677673c542e94e") or getText("IGUI_ALifeRU_677673c542e94e")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b0efcc6663dcdd") or getText("IGUI_ALifeRU_b0efcc6663dcdd")) }, next = "s2" },
        s2 = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_90331c9c58ad73") or getText("IGUI_ALifeRU_90331c9c58ad73")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4ed2a0d7742068") or getText("IGUI_ALifeRU_4ed2a0d7742068")), go = "nice" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_9610f4d3f8e601") or getText("IGUI_ALifeRU_9610f4d3f8e601")), go = "call" } } },
        nice = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_590b05eb25153a") or getText("IGUI_ALifeRU_590b05eb25153a")) }, emote = "smile", effect = { rep = 3 }, finish = { afterMs = 3000, mood = "warm" } },
        call = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a3af8b9613c16f") or getText("IGUI_ALifeRU_a3af8b9613c16f")) }, emote = "look_away", finish = { afterMs = 3000 } },
      },
    },
    {
      id = "military_d60_sf_ghosts", who = { factions = { "alife_sf_detachment", "alife_delta_detachment" } }, days = { 60, 9999 },
      stance = { "careful", "neutral" }, tab = "ask", weight = 2, once = false, cooldownHours = 48,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_fbf9834339480c") or getText("IGUI_ALifeRU_fbf9834339480c")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_923c5575129185") or getText("IGUI_ALifeRU_923c5575129185")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4c18b0fce16ca2") or getText("IGUI_ALifeRU_4c18b0fce16ca2")) }, next = "s2" },
        s2 = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ae31dba15fa1fe") or getText("IGUI_ALifeRU_ae31dba15fa1fe")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_0a3fa39fcb32f4") or getText("IGUI_ALifeRU_0a3fa39fcb32f4")), go = "scared" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_badf77fa61e902") or getText("IGUI_ALifeRU_badf77fa61e902")), go = "act" } } },
        scared = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_76af71ff618d4e") or getText("IGUI_ALifeRU_76af71ff618d4e")) }, emote = "look_away", finish = { afterMs = 3000 } },
        act = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_3bd4520e1fff9b") or getText("IGUI_ALifeRU_3bd4520e1fff9b")) }, finish = { afterMs = 2500 } },
      },
    },
    {
      id = "military_d60_militia_lords", who = { factions = { "alife_road_militia" } }, days = { 60, 9999 },
      stance = { "neutral", "careful" }, tab = "ask", weight = 2, once = false, cooldownHours = 24,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b7d164264b1597") or getText("IGUI_ALifeRU_b7d164264b1597")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_51f336bb7dc5ae") or getText("IGUI_ALifeRU_51f336bb7dc5ae")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_2c3bb5e9eb6ff9") or getText("IGUI_ALifeRU_2c3bb5e9eb6ff9")) }, next = "s2" },
        s2 = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_6492b6861a547f") or getText("IGUI_ALifeRU_6492b6861a547f")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_7f108b0b885d70") or getText("IGUI_ALifeRU_7f108b0b885d70")), go = "no" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_cbfa42b38ad76f") or getText("IGUI_ALifeRU_cbfa42b38ad76f")), go = "works" } } },
        no = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_451496d3813078") or getText("IGUI_ALifeRU_451496d3813078")) }, finish = { afterMs = 3000, mood = "cold" } },
        works = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_dbbd5f383b91aa") or getText("IGUI_ALifeRU_dbbd5f383b91aa")) }, finish = { afterMs = 2500 } },
      },
    },
    {
      id = "military_d60_raid_report", who = { blocs = { "military" } }, days = { 60, 9999 },
      stance = { "friendly", "neutral" }, tab = "info", weight = 2, once = false, cooldownHours = 24,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_61dd4aea2d4493") or getText("IGUI_ALifeRU_61dd4aea2d4493")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_595f350158e091") or getText("IGUI_ALifeRU_595f350158e091")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_6877b32e675d17") or getText("IGUI_ALifeRU_6877b32e675d17")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_7c47018b18dca6") or getText("IGUI_ALifeRU_7c47018b18dca6")), go = "trucks" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_2d1f323c4cffec") or getText("IGUI_ALifeRU_2d1f323c4cffec")), go = "dunno" } } },
        trucks = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_034334abe7183e") or getText("IGUI_ALifeRU_034334abe7183e")) }, effect = { rep = 3, factionRep = 1 }, finish = { afterMs = 3000 } },
        dunno = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_5ea3ce5bde511f") or getText("IGUI_ALifeRU_5ea3ce5bde511f")) }, effect = { rep = 1 }, finish = { afterMs = 2500 } },
      },
    },
    {
      id = "military_d60_deliver", who = { blocs = { "military" } }, days = { 60, 9999 },
      stance = { "friendly", "neutral" }, tab = "task", weight = 2, once = false, cooldownHours = 72,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_3d959cdf09ed03") or getText("IGUI_ALifeRU_3d959cdf09ed03")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_47e34ccb2c1318") or getText("IGUI_ALifeRU_47e34ccb2c1318")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_1fd5d73255832b") or getText("IGUI_ALifeRU_1fd5d73255832b")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f389117f0698d9") or getText("IGUI_ALifeRU_f389117f0698d9")), go = "done", need = { taskDone = "deliver" } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_8922cc1fe558cf") or getText("IGUI_ALifeRU_8922cc1fe558cf")), go = "yes", effect = { task = { id = "deliver", reward = "food_small" }, contact = "outpost" } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_40f64f68c8a119") or getText("IGUI_ALifeRU_40f64f68c8a119")), go = "why" } } },
        why = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b5007b73a7141d") or getText("IGUI_ALifeRU_b5007b73a7141d")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f79b4a16d81728") or getText("IGUI_ALifeRU_f79b4a16d81728")), go = "yes", effect = { task = { id = "deliver", reward = "food_small" }, contact = "outpost" } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b0a2cae2b116a2") or getText("IGUI_ALifeRU_b0a2cae2b116a2")), go = "no" } } },
        yes = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_dfee855b6958a5") or getText("IGUI_ALifeRU_dfee855b6958a5")) }, finish = { afterMs = 2500 } },
        done = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_906e382cb17e33") or getText("IGUI_ALifeRU_906e382cb17e33")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_e977366f4c566f") or getText("IGUI_ALifeRU_e977366f4c566f")), go = "paid", effect = { reward = "food_small", rep = 4 } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b52f0ee754c8a6") or getText("IGUI_ALifeRU_b52f0ee754c8a6")), effect = { negotiate = { skill = "charm", dc = 4, win = "win", lose = "lose" } } } } },
        paid = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a4405cd70be50a") or getText("IGUI_ALifeRU_a4405cd70be50a")) }, finish = { afterMs = 2500, mood = "warm" } },
        win = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_384a1e59498903") or getText("IGUI_ALifeRU_384a1e59498903")) }, effect = { reward = "ammo_small", rep = 2 }, finish = { afterMs = 2500 } },
        lose = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f886a098a6ab9a") or getText("IGUI_ALifeRU_f886a098a6ab9a")) }, effect = { reward = "food_small" }, finish = { afterMs = 2500 } },
        no = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_3f27ca8e31b412") or getText("IGUI_ALifeRU_3f27ca8e31b412")) }, finish = { afterMs = 2000 } },
      },
    },
    {
      id = "military_any_checkpoint_hands", who = { blocs = { "military" } }, days = nil,
      stance = { "careful" }, tab = "ask", weight = 4, once = false, cooldownHours = 2,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_2b883f5ef454a7") or getText("IGUI_ALifeRU_2b883f5ef454a7")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_5e98d8beca5005") or getText("IGUI_ALifeRU_5e98d8beca5005")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_297e429039411c") or getText("IGUI_ALifeRU_297e429039411c")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_7833344e6d284d") or getText("IGUI_ALifeRU_7833344e6d284d")), go = "empty", need = { unarmed = true } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_d56298266b272f") or getText("IGUI_ALifeRU_d56298266b272f")), go = "sling", need = { armed = true } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f7b5566fd8f40e") or getText("IGUI_ALifeRU_f7b5566fd8f40e")), go = "alone" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_190f48be43eaae") or getText("IGUI_ALifeRU_190f48be43eaae")), go = "you" } } },
        empty = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_cfb958044df4a0") or getText("IGUI_ALifeRU_cfb958044df4a0")) }, next = "test" },
        sling = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b35ed7554e48d7") or getText("IGUI_ALifeRU_b35ed7554e48d7")) }, next = "test" },
        alone = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_3064e4ab44c917") or getText("IGUI_ALifeRU_3064e4ab44c917")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_e2e2f3c5696669") or getText("IGUI_ALifeRU_e2e2f3c5696669")) }, next = "test" },
        test = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_aeedab8006ce68") or getText("IGUI_ALifeRU_aeedab8006ce68")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_e949aad5d77a03") or getText("IGUI_ALifeRU_e949aad5d77a03")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_abc81d2cb96441") or getText("IGUI_ALifeRU_abc81d2cb96441")), go = "pass" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_bda029c728e4f3") or getText("IGUI_ALifeRU_bda029c728e4f3")), go = "pass" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_6a4d5615a00a8a") or getText("IGUI_ALifeRU_6a4d5615a00a8a")), go = "matter" } } },
        pass = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_7c789da8608424") or getText("IGUI_ALifeRU_7c789da8608424")) }, effect = { rep = 2 }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f0210d88b18d4b") or getText("IGUI_ALifeRU_f0210d88b18d4b")), go = "closer" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_68d76742ef8c84") or getText("IGUI_ALifeRU_68d76742ef8c84")), go = "bye" } } },
        matter = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_57facd1e9d316f") or getText("IGUI_ALifeRU_57facd1e9d316f")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b191fc55ee48c9") or getText("IGUI_ALifeRU_b191fc55ee48c9")), go = "pass" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_02a3e3eeaff43d") or getText("IGUI_ALifeRU_02a3e3eeaff43d")), go = "bye" } } },
        closer = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a7eaceec1b43b4") or getText("IGUI_ALifeRU_a7eaceec1b43b4")) }, finish = { afterMs = 3000 } },
        you = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_99a4965e2f999a") or getText("IGUI_ALifeRU_99a4965e2f999a")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_2f1c8aa96306e7") or getText("IGUI_ALifeRU_2f1c8aa96306e7")), go = "empty", need = { unarmed = true } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_529001d408a060") or getText("IGUI_ALifeRU_529001d408a060")), go = "sling", need = { armed = true } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_0f32ae5f5f845e") or getText("IGUI_ALifeRU_0f32ae5f5f845e")), go = "bye" } } },
        bye = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_559f78645ed450") or getText("IGUI_ALifeRU_559f78645ed450")) }, finish = { afterMs = 3000, mood = "cold" } },
      },
    },
    {
      id = "military_any_checkpoint_armed", who = { blocs = { "military" } }, days = nil,
      stance = { "careful", "hostile" }, tab = "order", weight = 3, once = false, cooldownHours = 2,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_9fe1a74ac7a354") or getText("IGUI_ALifeRU_9fe1a74ac7a354")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_0ab7223c24b30a") or getText("IGUI_ALifeRU_0ab7223c24b30a")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_e024aa221cea46") or getText("IGUI_ALifeRU_e024aa221cea46")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_73785f00988ccb") or getText("IGUI_ALifeRU_73785f00988ccb")), go = "ground", need = { armed = true } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_45ceaa63dade66") or getText("IGUI_ALifeRU_45ceaa63dade66")), go = "first" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_070f7df50ed652") or getText("IGUI_ALifeRU_070f7df50ed652")), go = "down" } } },
        ground = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_297a4b098051fc") or getText("IGUI_ALifeRU_297a4b098051fc")) }, effect = { rep = 1 }, finish = { afterMs = 3000 } },
        first = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_8ff6fc0b5ad4ec") or getText("IGUI_ALifeRU_8ff6fc0b5ad4ec")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_eb48ad374799de") or getText("IGUI_ALifeRU_eb48ad374799de")), go = "ground", need = { armed = true } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_50ed19d919afc9") or getText("IGUI_ALifeRU_50ed19d919afc9")), go = "out" } } },
        down = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_11d387f72b874b") or getText("IGUI_ALifeRU_11d387f72b874b")) }, effect = { rep = 2 }, finish = { afterMs = 3000, mood = "warm" } },
        out = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4fd15c7a3c16fe") or getText("IGUI_ALifeRU_4fd15c7a3c16fe")) }, finish = { afterMs = 2500, mood = "cold" } },
      },
    },
    {
      id = "military_any_player_surrender", who = { blocs = { "military" } }, days = nil,
      stance = { "hostile", "careful" }, tab = "ask", weight = 3, once = false, cooldownHours = 2,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_22150705ca9a16") or getText("IGUI_ALifeRU_22150705ca9a16")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_09d9a68110caf1") or getText("IGUI_ALifeRU_09d9a68110caf1")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_2517ff1519aafa") or getText("IGUI_ALifeRU_2517ff1519aafa")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_3255baf1d43e48") or getText("IGUI_ALifeRU_3255baf1d43e48")), go = "down" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_6029cd6bd320ac") or getText("IGUI_ALifeRU_6029cd6bd320ac")), go = "nothing" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_bdfe6af410b2c2") or getText("IGUI_ALifeRU_bdfe6af410b2c2")), go = "no" } } },
        down = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b346455cd97726") or getText("IGUI_ALifeRU_b346455cd97726")) }, next = "down2" },
        down2 = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_129fa681351d7f") or getText("IGUI_ALifeRU_129fa681351d7f")) }, finish = { afterMs = 3000, mood = "cold" } },
        nothing = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ada05831b5bbc8") or getText("IGUI_ALifeRU_ada05831b5bbc8")) }, finish = { afterMs = 3000, mood = "cold" } },
        no = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_824667746fc143") or getText("IGUI_ALifeRU_824667746fc143")) }, effect = { rep = -2 }, finish = { afterMs = 3000, mood = "cold" } },
      },
    },
    {
      id = "military_any_sf_no_surrender", who = { factions = { "alife_sf_detachment", "alife_delta_detachment" } }, days = nil,
      stance = { "careful", "hostile" }, tab = "order", weight = 2, once = false, cooldownHours = 4,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_07e5a4227289f4") or getText("IGUI_ALifeRU_07e5a4227289f4")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_591d75dbf5b101") or getText("IGUI_ALifeRU_591d75dbf5b101")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_7131ec32081084") or getText("IGUI_ALifeRU_7131ec32081084")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f5168522d8220d") or getText("IGUI_ALifeRU_f5168522d8220d")), go = "mean", need = { armed = true } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c3929aba6fb980") or getText("IGUI_ALifeRU_c3929aba6fb980")), go = "walk" } } },
        mean = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_2874ab7917cc51") or getText("IGUI_ALifeRU_2874ab7917cc51")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_22d7598a8e6342") or getText("IGUI_ALifeRU_22d7598a8e6342")), go = "walk" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_25136fdf7833e4") or getText("IGUI_ALifeRU_25136fdf7833e4")), go = "fight" } } },
        walk = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ddf71e2dea7f01") or getText("IGUI_ALifeRU_ddf71e2dea7f01")) }, effect = { rep = -1 }, finish = { afterMs = 2500, mood = "cold" } },
        fight = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a73de96cf298c9") or getText("IGUI_ALifeRU_a73de96cf298c9")) }, effect = { hostile = true, rep = -10 }, finish = { afterMs = 1500, mood = "hostile" } },
      },
    },
    {
      id = "military_any_raid_aftermath", who = { blocs = { "military" } }, days = { 7, 9999 },
      stance = { "friendly", "neutral" }, tab = "ask", weight = 2, once = false, cooldownHours = 24,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_69f70f02a2492c") or getText("IGUI_ALifeRU_69f70f02a2492c")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ea0aa3bc9d79da") or getText("IGUI_ALifeRU_ea0aa3bc9d79da")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_46920e653edd03") or getText("IGUI_ALifeRU_46920e653edd03")) }, next = "s2" },
        s2 = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_2b16a07f6d4fc0") or getText("IGUI_ALifeRU_2b16a07f6d4fc0")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_323e70d797f4d8") or getText("IGUI_ALifeRU_323e70d797f4d8")), go = "hurt" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a2257652462fe7") or getText("IGUI_ALifeRU_a2257652462fe7")), go = "help" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_8214138dbf2a51") or getText("IGUI_ALifeRU_8214138dbf2a51")), go = "who" } } },
        hurt = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_5eb38c3329cfe9") or getText("IGUI_ALifeRU_5eb38c3329cfe9")) }, emote = "look_away", finish = { afterMs = 3500 } },
        help = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b09d0ea64a9741") or getText("IGUI_ALifeRU_b09d0ea64a9741")) }, effect = { rep = 2 }, finish = { afterMs = 3000, mood = "warm" } },
        who = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_60254f2cb4b2f8") or getText("IGUI_ALifeRU_60254f2cb4b2f8")) }, emote = "angry", finish = { afterMs = 3000 } },
      },
    },
    {
      id = "military_any_raid_warning", who = { blocs = { "military" } }, days = { 7, 9999 },
      stance = { "friendly", "neutral", "careful" }, tab = "info", weight = 2, once = false, cooldownHours = 12,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_05b86d4a0228ae") or getText("IGUI_ALifeRU_05b86d4a0228ae")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_7bf4113f8153d7") or getText("IGUI_ALifeRU_7bf4113f8153d7")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c2614830574381") or getText("IGUI_ALifeRU_c2614830574381")) }, emote = "scared", choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_428ffb0e5dafe0") or getText("IGUI_ALifeRU_428ffb0e5dafe0")), go = "tonight" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_2a288ecaac1f2b") or getText("IGUI_ALifeRU_2a288ecaac1f2b")), go = "watch" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b9362d649906b6") or getText("IGUI_ALifeRU_b9362d649906b6")), go = "feeling" } } },
        tonight = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b1eedf6c962a92") or getText("IGUI_ALifeRU_b1eedf6c962a92")) }, effect = { rep = 4, factionRep = 2, memory = "military_warned_raid" }, finish = { afterMs = 3000 } },
        watch = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_e1ee85639ba762") or getText("IGUI_ALifeRU_e1ee85639ba762")) }, effect = { rep = 3, factionRep = 1 }, finish = { afterMs = 3000 } },
        feeling = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_8a61cdb6e6d809") or getText("IGUI_ALifeRU_8a61cdb6e6d809")) }, finish = { afterMs = 2500 } },
      },
    },
    {
      id = "military_any_heli_blackhawk", who = { blocs = { "military" } }, days = { 7, 9999 },
      stance = { "friendly", "neutral", "careful" }, tab = "ask", weight = 2, once = false, cooldownHours = 24,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_0c3666e370d430") or getText("IGUI_ALifeRU_0c3666e370d430")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_08567924192bac") or getText("IGUI_ALifeRU_08567924192bac")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f70245921f8923") or getText("IGUI_ALifeRU_f70245921f8923")) }, next = "s2" },
        s2 = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_21e1b4d593a18a") or getText("IGUI_ALifeRU_21e1b4d593a18a")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_18c9ac195a6e56") or getText("IGUI_ALifeRU_18c9ac195a6e56")), go = "signal" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_3e8c62ece05eea") or getText("IGUI_ALifeRU_3e8c62ece05eea")), go = "rescue" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_e84d8dae21eeb8") or getText("IGUI_ALifeRU_e84d8dae21eeb8")), go = "hostile" } } },
        signal = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_26b312d6edc497") or getText("IGUI_ALifeRU_26b312d6edc497")) }, finish = { afterMs = 3000 } },
        rescue = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_3e256a66b5d922") or getText("IGUI_ALifeRU_3e256a66b5d922")) }, emote = "sigh", finish = { afterMs = 3000 } },
        hostile = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_80209e9b728f35") or getText("IGUI_ALifeRU_80209e9b728f35")) }, finish = { afterMs = 3000 } },
      },
    },
    {
      id = "military_any_heli_signal", who = { blocs = { "military" } }, days = nil,
      stance = { "friendly", "neutral" }, tab = "ask", weight = 2, once = false, cooldownHours = 24,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_d2b67e888d779d") or getText("IGUI_ALifeRU_d2b67e888d779d")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ad3bbb7d1390f3") or getText("IGUI_ALifeRU_ad3bbb7d1390f3")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_62620637811b70") or getText("IGUI_ALifeRU_62620637811b70")) }, next = "s2" },
        s2 = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_6348793fa634fd") or getText("IGUI_ALifeRU_6348793fa634fd")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_8f7ae705f626e7") or getText("IGUI_ALifeRU_8f7ae705f626e7")), go = "bad" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_6a5a095b061996") or getText("IGUI_ALifeRU_6a5a095b061996")), go = "risk" } } },
        bad = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_79f90c5b981e96") or getText("IGUI_ALifeRU_79f90c5b981e96")) }, finish = { afterMs = 3000 } },
        risk = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a15f3a332e6bad") or getText("IGUI_ALifeRU_a15f3a332e6bad")) }, effect = { rep = 1 }, finish = { afterMs = 3000 } },
      },
    },
    {
      id = "military_any_open_channel", who = { blocs = { "military" } }, days = { 14, 9999 },
      stance = { "friendly", "neutral" }, tab = "ask", weight = 1, once = false, cooldownHours = 48, minRep = 10,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_81d2ed02b2c11d") or getText("IGUI_ALifeRU_81d2ed02b2c11d")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_e322e7a543d81c") or getText("IGUI_ALifeRU_e322e7a543d81c")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_e7287d924f78a2") or getText("IGUI_ALifeRU_e7287d924f78a2")) }, next = "s2" },
        s2 = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_0412336a39ded9") or getText("IGUI_ALifeRU_0412336a39ded9")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_7332b7b842b179") or getText("IGUI_ALifeRU_7332b7b842b179")), go = "you" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_57495693d634f7") or getText("IGUI_ALifeRU_57495693d634f7")), go = "fake" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_333f77fe5232d8") or getText("IGUI_ALifeRU_333f77fe5232d8")), go = "name" } } },
        you = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_07b5fc471f2dfb") or getText("IGUI_ALifeRU_07b5fc471f2dfb")) }, finish = { afterMs = 3500 } },
        fake = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_84eb2d3ec14a03") or getText("IGUI_ALifeRU_84eb2d3ec14a03")) }, finish = { afterMs = 3000 } },
        name = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_7ae45c3bc134a8") or getText("IGUI_ALifeRU_7ae45c3bc134a8")) }, finish = { afterMs = 3500 } },
      },
    },
    {
      id = "military_any_juggernaut_seen", who = { blocs = { "military" } }, days = { 7, 9999 },
      stance = { "friendly", "neutral", "careful" }, tab = "info", weight = 2, once = false, cooldownHours = 24,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_26666219299a6b") or getText("IGUI_ALifeRU_26666219299a6b")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_eca0bba9a6cf55") or getText("IGUI_ALifeRU_eca0bba9a6cf55")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_2a210382dbb4db") or getText("IGUI_ALifeRU_2a210382dbb4db")) }, emote = "scared", next = "s2" },
        s2 = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_66151a994d5795") or getText("IGUI_ALifeRU_66151a994d5795")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_49e454573f3f7d") or getText("IGUI_ALifeRU_49e454573f3f7d")), go = "stop" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_70554d2b0c84f3") or getText("IGUI_ALifeRU_70554d2b0c84f3")), go = "who" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_0cf052e508f2d0") or getText("IGUI_ALifeRU_0cf052e508f2d0")), go = "way" } } },
        stop = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_21c58866511aea") or getText("IGUI_ALifeRU_21c58866511aea")) }, finish = { afterMs = 3500 } },
        who = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_58708b0ea09c0d") or getText("IGUI_ALifeRU_58708b0ea09c0d")) }, finish = { afterMs = 2500 } },
        way = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_edf67039c2cd6b") or getText("IGUI_ALifeRU_edf67039c2cd6b")) }, effect = { rep = 3, factionRep = 1 }, finish = { afterMs = 3000, mood = "scared" } },
      },
    },
    {
      id = "military_any_juggernaut_ask", who = { blocs = { "military" } }, days = { 7, 9999 },
      stance = { "friendly", "neutral" }, tab = "ask", weight = 1, once = false, cooldownHours = 48,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f70fed077de49f") or getText("IGUI_ALifeRU_f70fed077de49f")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_bf207e3dcd93b6") or getText("IGUI_ALifeRU_bf207e3dcd93b6")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_e9dc6b129a526b") or getText("IGUI_ALifeRU_e9dc6b129a526b")) }, next = "s2" },
        s2 = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_6629e5c2e5d1e1") or getText("IGUI_ALifeRU_6629e5c2e5d1e1")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_60b36da3e4e586") or getText("IGUI_ALifeRU_60b36da3e4e586")), go = "survive" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_6358800a8b99d1") or getText("IGUI_ALifeRU_6358800a8b99d1")), go = "trick" } } },
        survive = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b793281f8f407a") or getText("IGUI_ALifeRU_b793281f8f407a")) }, finish = { afterMs = 2500 } },
        trick = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_3a2fd9cb491d68") or getText("IGUI_ALifeRU_3a2fd9cb491d68")) }, effect = { rep = 1 }, finish = { afterMs = 3000 } },
      },
    },
    {
      id = "military_any_vet_salute", who = { blocs = { "military" } }, days = nil,
      stance = { "friendly", "neutral" }, tab = "ask", weight = 2, once = false, cooldownHours = 24,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_e23c8338a41658") or getText("IGUI_ALifeRU_e23c8338a41658")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_5103510cde1ff0") or getText("IGUI_ALifeRU_5103510cde1ff0")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b9318bc387e168") or getText("IGUI_ALifeRU_b9318bc387e168")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a8631a77570cdf") or getText("IGUI_ALifeRU_a8631a77570cdf")), go = "line", need = { flag = "military_vet_known" } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_e9f90454c71073") or getText("IGUI_ALifeRU_e9f90454c71073")), go = "civ" } } },
        line = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_2d2b639a396d87") or getText("IGUI_ALifeRU_2d2b639a396d87")) }, effect = { rep = 1 }, finish = { afterMs = 3000, mood = "warm" } },
        civ = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ff60d987984ba1") or getText("IGUI_ALifeRU_ff60d987984ba1")) }, emote = "smile", finish = { afterMs = 2500 } },
      },
    },
    {
      id = "military_any_mos_test", who = { blocs = { "military" } }, days = nil,
      stance = { "neutral", "careful" }, tab = "ask", weight = 2, once = false, cooldownHours = 48,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_31580378c6c01a") or getText("IGUI_ALifeRU_31580378c6c01a")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_7b6010366dbcdc") or getText("IGUI_ALifeRU_7b6010366dbcdc")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ae8a596ab194cf") or getText("IGUI_ALifeRU_ae8a596ab194cf")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a9f741982aa586") or getText("IGUI_ALifeRU_a9f741982aa586")), go = "right", need = { profession = "veteran" } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_503b24e904ce68") or getText("IGUI_ALifeRU_503b24e904ce68")), go = "wrong" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_7d280b389fa717") or getText("IGUI_ALifeRU_7d280b389fa717")), go = "quiz" } } },
        right = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_1877547c7075df") or getText("IGUI_ALifeRU_1877547c7075df")) }, effect = { rep = 4, memory = "military_vet_known" }, finish = { afterMs = 3000, mood = "warm" } },
        wrong = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ef7e432d53f7cd") or getText("IGUI_ALifeRU_ef7e432d53f7cd")) }, emote = "laugh", effect = { rep = -1 }, finish = { afterMs = 2500 } },
        quiz = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_34ecba2a3d2d79") or getText("IGUI_ALifeRU_34ecba2a3d2d79")) }, finish = { afterMs = 2500, mood = "cold" } },
      },
    },
    {
      id = "military_any_firefighter_player", who = { blocs = { "military" } }, days = nil,
      stance = { "friendly", "neutral", "careful" }, tab = "ask", weight = 1, once = false, cooldownHours = 72,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_384e2006c13930") or getText("IGUI_ALifeRU_384e2006c13930")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c83cd22d998620") or getText("IGUI_ALifeRU_c83cd22d998620")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_1c71d111fe58ce") or getText("IGUI_ALifeRU_1c71d111fe58ce")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_5d138f07da6a53") or getText("IGUI_ALifeRU_5d138f07da6a53")), go = "real", need = { profession = "firefighter" } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_2813d6a752363e") or getText("IGUI_ALifeRU_2813d6a752363e")), go = "close" } } },
        real = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_7eb54ad0805f95") or getText("IGUI_ALifeRU_7eb54ad0805f95")) }, next = "real2" },
        real2 = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_0c901e36a27b4b") or getText("IGUI_ALifeRU_0c901e36a27b4b")) }, emote = "smile", effect = { rep = 4 }, finish = { afterMs = 3000, mood = "warm" } },
        close = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f24ab895287484") or getText("IGUI_ALifeRU_f24ab895287484")) }, finish = { afterMs = 2500 } },
      },
    },
    {
      id = "military_any_water", who = { blocs = { "military" } }, days = nil,
      stance = { "friendly", "neutral" }, tab = "ask", weight = 2, once = false, cooldownHours = 12,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_6ae4efcd5e3c1d") or getText("IGUI_ALifeRU_6ae4efcd5e3c1d")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_034f21bf46fed0") or getText("IGUI_ALifeRU_034f21bf46fed0")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_7888ea1d65cb71") or getText("IGUI_ALifeRU_7888ea1d65cb71")) }, next = "s2" },
        s2 = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_22ba2a2b1f9df4") or getText("IGUI_ALifeRU_22ba2a2b1f9df4")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_cfd11c85b99f8c") or getText("IGUI_ALifeRU_cfd11c85b99f8c")), go = "thanks" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_fcbc75fae69445") or getText("IGUI_ALifeRU_fcbc75fae69445")), go = "where" } } },
        thanks = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_df74ece9edba87") or getText("IGUI_ALifeRU_df74ece9edba87")) }, emote = "smile", effect = { rep = 1 }, finish = { afterMs = 2500, mood = "warm" } },
        where = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_fdbf976e8c87ef") or getText("IGUI_ALifeRU_fdbf976e8c87ef")) }, finish = { afterMs = 3000 } },
      },
    },
    {
      id = "military_any_bandage", who = { blocs = { "military" } }, days = nil,
      stance = { "friendly", "neutral" }, tab = "ask", weight = 2, once = false, cooldownHours = 24,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_95f0ee21e63310") or getText("IGUI_ALifeRU_95f0ee21e63310")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4bd929585dea94") or getText("IGUI_ALifeRU_4bd929585dea94")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b4a9335c7eacb1") or getText("IGUI_ALifeRU_b4a9335c7eacb1")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_195f23e3d8d44c") or getText("IGUI_ALifeRU_195f23e3d8d44c")), go = "glass" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4e8458e737fc8d") or getText("IGUI_ALifeRU_4e8458e737fc8d")), go = "dunno" } } },
        glass = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_335cf568fb3792") or getText("IGUI_ALifeRU_335cf568fb3792")) }, effect = { give = { item = "Base.Bandage", count = 2 }, rep = 1 }, finish = { afterMs = 3000, mood = "warm" } },
        dunno = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b809a7e032d6b3") or getText("IGUI_ALifeRU_b809a7e032d6b3")) }, emote = "scared", effect = { give = { item = "Base.Bandage", count = 1 } }, finish = { afterMs = 3000, mood = "scared" } },
      },
    },
    {
      id = "military_any_food_kid", who = { blocs = { "military" } }, days = nil,
      stance = { "friendly", "neutral" }, tab = "ask", weight = 2, once = false, cooldownHours = 48,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c74d296e05307e") or getText("IGUI_ALifeRU_c74d296e05307e")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_770f11f436f598") or getText("IGUI_ALifeRU_770f11f436f598")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_04317410753dde") or getText("IGUI_ALifeRU_04317410753dde")) }, next = "s2" },
        s2 = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_df7950433f2e2d") or getText("IGUI_ALifeRU_df7950433f2e2d")) }, effect = { give = { item = "Base.TinnedBeans", count = 2 } }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_872eef2bf77988") or getText("IGUI_ALifeRU_872eef2bf77988")), go = "promise" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4a1d4167ec6267") or getText("IGUI_ALifeRU_4a1d4167ec6267")), go = "kids" } } },
        promise = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_776f3ffa7486d4") or getText("IGUI_ALifeRU_776f3ffa7486d4")) }, effect = { rep = 1 }, finish = { afterMs = 3000, mood = "warm" } },
        kids = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_967e47574cb208") or getText("IGUI_ALifeRU_967e47574cb208")) }, emote = "look_away", finish = { afterMs = 3000 } },
      },
    },
    {
      id = "military_any_contact_self", who = { blocs = { "military" } }, days = nil,
      stance = { "friendly", "neutral" }, tab = "ask", weight = 2, once = false, cooldownHours = 48, minRep = 5,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_9fdad4dede2aaa") or getText("IGUI_ALifeRU_9fdad4dede2aaa")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_8a8f93118dc56e") or getText("IGUI_ALifeRU_8a8f93118dc56e")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_da44cc3bdd56b3") or getText("IGUI_ALifeRU_da44cc3bdd56b3")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f216f047a24ac3") or getText("IGUI_ALifeRU_f216f047a24ac3")), go = "yes" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_fc34ae588f286f") or getText("IGUI_ALifeRU_fc34ae588f286f")), go = "help" } } },
        yes = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_9a3bee76ce7e5d") or getText("IGUI_ALifeRU_9a3bee76ce7e5d")) }, emote = "smile", effect = { contact = "self", rep = 1 }, finish = { afterMs = 3000, mood = "warm" } },
        help = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_8788b44d5255bf") or getText("IGUI_ALifeRU_8788b44d5255bf")) }, effect = { contact = "self" }, finish = { afterMs = 3000 } },
      },
    },
    {
      id = "military_any_camp", who = { blocs = { "military" } }, days = { 7, 9999 },
      stance = { "friendly" }, tab = "ask", weight = 2, once = false, cooldownHours = 72, minRep = 20,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_78118bec76fc83") or getText("IGUI_ALifeRU_78118bec76fc83")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b1e0ec9a8c31f6") or getText("IGUI_ALifeRU_b1e0ec9a8c31f6")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_e27658610244c2") or getText("IGUI_ALifeRU_e27658610244c2")) }, next = "s2" },
        s2 = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_20b7b4f1b4b95d") or getText("IGUI_ALifeRU_20b7b4f1b4b95d")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_492b3e6173f556") or getText("IGUI_ALifeRU_492b3e6173f556")), go = "mark" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f6e5dfa8163ea8") or getText("IGUI_ALifeRU_f6e5dfa8163ea8")), go = "keep" } } },
        mark = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_963ee10885785f") or getText("IGUI_ALifeRU_963ee10885785f")) }, effect = { contact = "home", rep = 2 }, finish = { afterMs = 3500, mood = "warm" } },
        keep = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_6d4790427cdfa2") or getText("IGUI_ALifeRU_6d4790427cdfa2")) }, effect = { rep = 3 }, finish = { afterMs = 3000, mood = "warm" } },
      },
    },
    {
      id = "military_any_order_follow", who = { blocs = { "military" } }, days = nil,
      stance = { "friendly", "neutral" }, tab = "order", weight = 1, once = false, cooldownHours = 48,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f5a2d078486c06") or getText("IGUI_ALifeRU_f5a2d078486c06")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_eeb71ca1e726e1") or getText("IGUI_ALifeRU_eeb71ca1e726e1")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_cd509dc7be0fad") or getText("IGUI_ALifeRU_cd509dc7be0fad")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c30613c0da9cf5") or getText("IGUI_ALifeRU_c30613c0da9cf5")), go = "dead" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_1a2b318e4596fe") or getText("IGUI_ALifeRU_1a2b318e4596fe")), go = "fair" } } },
        dead = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_73ecd09113e272") or getText("IGUI_ALifeRU_73ecd09113e272")) }, emote = "angry", finish = { afterMs = 3000 } },
        fair = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_7307272e01e6fa") or getText("IGUI_ALifeRU_7307272e01e6fa")) }, effect = { rep = 1 }, finish = { afterMs = 3000 } },
      },
    },
    {
      id = "military_any_order_leave_base", who = { blocs = { "military" } }, days = nil,
      stance = { "neutral", "careful", "friendly" }, tab = "order", weight = 1, once = false, cooldownHours = 6,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_e811371cda4bdf") or getText("IGUI_ALifeRU_e811371cda4bdf")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_dacbd05e448cb1") or getText("IGUI_ALifeRU_dacbd05e448cb1")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_5441c3e8f38526") or getText("IGUI_ALifeRU_5441c3e8f38526")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_be2cbce0b31d45") or getText("IGUI_ALifeRU_be2cbce0b31d45")), go = "out" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_5f600b4efcf265") or getText("IGUI_ALifeRU_5f600b4efcf265")), go = "trade" } } },
        out = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_120c4e6832ff21") or getText("IGUI_ALifeRU_120c4e6832ff21")) }, effect = { rep = -1 }, finish = { afterMs = 2500 } },
        trade = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ed2cd581a39b9e") or getText("IGUI_ALifeRU_ed2cd581a39b9e")) }, finish = { afterMs = 2500 } },
      },
    },
    {
      id = "military_any_info_pack", who = { blocs = { "military" } }, days = nil,
      stance = { "friendly", "neutral", "careful" }, tab = "info", weight = 2, once = false, cooldownHours = 12,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_370ad8988e334e") or getText("IGUI_ALifeRU_370ad8988e334e")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_79436c8196a3c5") or getText("IGUI_ALifeRU_79436c8196a3c5")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_8966b5255097ac") or getText("IGUI_ALifeRU_8966b5255097ac")) }, emote = "scared", choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_d9524cdbf713c4") or getText("IGUI_ALifeRU_d9524cdbf713c4")), go = "ten" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_6b4a10be859c2a") or getText("IGUI_ALifeRU_6b4a10be859c2a")), go = "joke" } } },
        ten = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_2fd4d3be48bc3c") or getText("IGUI_ALifeRU_2fd4d3be48bc3c")) }, effect = { rep = 2 }, finish = { afterMs = 2500, mood = "scared" } },
        joke = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_91e88e38d66cc7") or getText("IGUI_ALifeRU_91e88e38d66cc7")) }, emote = "angry", effect = { rep = -3 }, finish = { afterMs = 2500, mood = "cold" } },
      },
    },
    {
      id = "military_any_trade_generic", who = { blocs = { "military" } }, days = nil,
      stance = { "friendly", "neutral" }, tab = "trade", weight = 2, once = false, cooldownHours = 12,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_90e2e4fe2784e6") or getText("IGUI_ALifeRU_90e2e4fe2784e6")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_e21e0bf8e6efda") or getText("IGUI_ALifeRU_e21e0bf8e6efda")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_3467accb1d255e") or getText("IGUI_ALifeRU_3467accb1d255e")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_808a90a412394e") or getText("IGUI_ALifeRU_808a90a412394e")), go = "matches", need = { item = "Base.Matches", count = 2 } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_e6ea43f0ec5d6d") or getText("IGUI_ALifeRU_e6ea43f0ec5d6d")), go = "tape", need = { item = "Base.DuctTape", count = 1 } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_5694c0c6d451c4") or getText("IGUI_ALifeRU_5694c0c6d451c4")), go = "no" } } },
        matches = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b690d063dd60c9") or getText("IGUI_ALifeRU_b690d063dd60c9")) }, effect = { take = { item = "Base.Matches", count = 2 }, give = { item = "Base.TinnedBeans", count = 1 } }, finish = { afterMs = 2500 } },
        tape = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_69e0ddaf8976c4") or getText("IGUI_ALifeRU_69e0ddaf8976c4")) }, effect = { take = { item = "Base.DuctTape", count = 1 }, give = { item = "Base.ShotgunShellsBox", count = 1 } }, finish = { afterMs = 2500 } },
        no = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_72009c5825e31e") or getText("IGUI_ALifeRU_72009c5825e31e")) }, finish = { afterMs = 2000 } },
      },
    },
    {
      id = "military_any_remember_me", who = { blocs = { "military" } }, days = nil,
      stance = { "friendly", "neutral" }, tab = "ask", weight = 2, once = false, cooldownHours = 48,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_69257b7284f8ed") or getText("IGUI_ALifeRU_69257b7284f8ed")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4deb66112c44de") or getText("IGUI_ALifeRU_4deb66112c44de")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_695d31e9bc5cdf") or getText("IGUI_ALifeRU_695d31e9bc5cdf")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_9c0219ddbdec49") or getText("IGUI_ALifeRU_9c0219ddbdec49")), go = "team", need = { flag = "military_lost_team" } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_05b1e60e02631c") or getText("IGUI_ALifeRU_05b1e60e02631c")), go = "raid", need = { flag = "military_warned_raid" } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b8591da56529e6") or getText("IGUI_ALifeRU_b8591da56529e6")), go = "food", need = { flag = "military_fed_squad" } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_8788adbf9aad1f") or getText("IGUI_ALifeRU_8788adbf9aad1f")), go = "no" } } },
        team = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_64af911b90a7ca") or getText("IGUI_ALifeRU_64af911b90a7ca")) }, emote = "sigh", effect = { rep = 2 }, finish = { afterMs = 3000, mood = "warm" } },
        raid = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_bb25e3ebe3b538") or getText("IGUI_ALifeRU_bb25e3ebe3b538")) }, emote = "smile", effect = { rep = 2 }, finish = { afterMs = 3000, mood = "warm" } },
        food = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_d2ee408e6be30c") or getText("IGUI_ALifeRU_d2ee408e6be30c")) }, emote = "laugh", effect = { rep = 2 }, finish = { afterMs = 3000, mood = "warm" } },
        no = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_70158995e7e013") or getText("IGUI_ALifeRU_70158995e7e013")) }, finish = { afterMs = 2000 } },
      },
    },
    {
      id = "military_any_task_crash_tags", who = { blocs = { "military" } }, days = { 7, 9999 },
      stance = { "friendly", "neutral" }, tab = "task", weight = 2, once = false, cooldownHours = 72,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_5089b375ffcaf1") or getText("IGUI_ALifeRU_5089b375ffcaf1")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_aa97085ab736d6") or getText("IGUI_ALifeRU_aa97085ab736d6")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_fd2ec40566a5cc") or getText("IGUI_ALifeRU_fd2ec40566a5cc")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b52b2fe99cd88d") or getText("IGUI_ALifeRU_b52b2fe99cd88d")), go = "done", need = { taskDone = "find_person" } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b5a78eba85ae82") or getText("IGUI_ALifeRU_b5a78eba85ae82")), go = "yes", effect = { task = { id = "find_person", reward = "ammo_small" } } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_57ced22d19dd0c") or getText("IGUI_ALifeRU_57ced22d19dd0c")), go = "dead" } } },
        dead = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_14c905ab3529dc") or getText("IGUI_ALifeRU_14c905ab3529dc")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_bcdbde596ec2c7") or getText("IGUI_ALifeRU_bcdbde596ec2c7")), go = "yes", effect = { task = { id = "find_person", reward = "ammo_small" } } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_40af931be8be07") or getText("IGUI_ALifeRU_40af931be8be07")), go = "no" } } },
        yes = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_06ec9a7bbe03e9") or getText("IGUI_ALifeRU_06ec9a7bbe03e9")) }, finish = { afterMs = 3000 } },
        done = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4570d3f07a4e41") or getText("IGUI_ALifeRU_4570d3f07a4e41")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_0810433a927c4b") or getText("IGUI_ALifeRU_0810433a927c4b")) }, emote = "sigh", next = "done2" },
        done2 = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_3f0d80b57dc412") or getText("IGUI_ALifeRU_3f0d80b57dc412")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_e44867536a27a7") or getText("IGUI_ALifeRU_e44867536a27a7")), go = "paid", effect = { reward = "ammo_small", rep = 5 } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_9c43ffa9e0dde1") or getText("IGUI_ALifeRU_9c43ffa9e0dde1")), effect = { negotiate = { skill = "charm", dc = 5, win = "win", lose = "lose" } } } } },
        paid = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_7660fd88af7672") or getText("IGUI_ALifeRU_7660fd88af7672")) }, finish = { afterMs = 3000, mood = "warm" } },
        win = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_1f5f7ef4228130") or getText("IGUI_ALifeRU_1f5f7ef4228130")) }, effect = { reward = "pistol_m9", rep = 2 }, finish = { afterMs = 3000 } },
        lose = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_e2184382422695") or getText("IGUI_ALifeRU_e2184382422695")) }, effect = { reward = "ammo_small" }, finish = { afterMs = 2500, mood = "cold" } },
        no = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_958ec25b3820cd") or getText("IGUI_ALifeRU_958ec25b3820cd")) }, finish = { afterMs = 2000 } },
      },
    },
    {
      id = "military_any_where_from", who = { blocs = { "military" } }, days = nil,
      stance = { "friendly", "neutral" }, tab = "ask", weight = 2, once = false, cooldownHours = 48,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a9482f7499426a") or getText("IGUI_ALifeRU_a9482f7499426a")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4b5a26577c87d5") or getText("IGUI_ALifeRU_4b5a26577c87d5")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_274beb4f9c243f") or getText("IGUI_ALifeRU_274beb4f9c243f")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_25588e40f0ddf5") or getText("IGUI_ALifeRU_25588e40f0ddf5")), go = "back" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_5acbfec5d965b7") or getText("IGUI_ALifeRU_5acbfec5d965b7")), go = "like" } } },
        back = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4577b2900ab267") or getText("IGUI_ALifeRU_4577b2900ab267")) }, emote = "look_away", finish = { afterMs = 3000 } },
        like = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_44d4e16b5a62c1") or getText("IGUI_ALifeRU_44d4e16b5a62c1")) }, emote = "smile", effect = { rep = 1 }, finish = { afterMs = 2500, mood = "warm" } },
      },
    },
    {
      id = "military_any_why_not_shoot", who = { blocs = { "military" } }, days = nil,
      stance = { "careful", "neutral" }, tab = "ask", weight = 2, once = false, cooldownHours = 24,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_015a87995a38ce") or getText("IGUI_ALifeRU_015a87995a38ce")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_0e24239ff8ea75") or getText("IGUI_ALifeRU_0e24239ff8ea75")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a5b73de2629a15") or getText("IGUI_ALifeRU_a5b73de2629a15")) }, next = "s2" },
        s2 = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_da6440ecd8d976") or getText("IGUI_ALifeRU_da6440ecd8d976")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c63baf3f7b17d4") or getText("IGUI_ALifeRU_c63baf3f7b17d4")), go = "thanks" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_dba34b4eca07e9") or getText("IGUI_ALifeRU_dba34b4eca07e9")), go = "most" } } },
        thanks = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_76e1e7b5df47a8") or getText("IGUI_ALifeRU_76e1e7b5df47a8")) }, effect = { rep = 2 }, finish = { afterMs = 3000 } },
        most = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_02a87fbb5977dc") or getText("IGUI_ALifeRU_02a87fbb5977dc")) }, finish = { afterMs = 3000 } },
      },
    },
    {
      id = "military_any_bitten_confess", who = { blocs = { "military" } }, days = nil,
      stance = { "friendly" }, tab = "ask", weight = 1, once = false, cooldownHours = 72, minRep = 10,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_1dd90403e23fad") or getText("IGUI_ALifeRU_1dd90403e23fad")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_0e0fc7ce16e026") or getText("IGUI_ALifeRU_0e0fc7ce16e026")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_67dd7ec24ec9c0") or getText("IGUI_ALifeRU_67dd7ec24ec9c0")) }, emote = "scared", next = "s2" },
        s2 = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_2dbe98fbd8f92c") or getText("IGUI_ALifeRU_2dbe98fbd8f92c")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_d09eb53579abf0") or getText("IGUI_ALifeRU_d09eb53579abf0")), go = "do_what" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c4df2080a09da6") or getText("IGUI_ALifeRU_c4df2080a09da6")), go = "mercy" } } },
        do_what = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_2841d30600e141") or getText("IGUI_ALifeRU_2841d30600e141")) }, finish = { afterMs = 3500, mood = "scared" } },
        mercy = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_1bc79d21eedc0d") or getText("IGUI_ALifeRU_1bc79d21eedc0d")) }, emote = "cry", effect = { rep = 3 }, finish = { afterMs = 4000, mood = "scared" } },
      },
    },
    {
      id = "military_any_funny", who = { blocs = { "military" } }, days = nil,
      stance = { "friendly" }, tab = "ask", weight = 2, once = false, cooldownHours = 24,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_04ab283d137af0") or getText("IGUI_ALifeRU_04ab283d137af0")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_cc604a95923f38") or getText("IGUI_ALifeRU_cc604a95923f38")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4181b44549b790") or getText("IGUI_ALifeRU_4181b44549b790")) }, next = "s2" },
        s2 = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_56eae4b7d92cac") or getText("IGUI_ALifeRU_56eae4b7d92cac")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c64835e39f2e8f") or getText("IGUI_ALifeRU_c64835e39f2e8f")) }, emote = "laugh", choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_73fe7c89c0b8fc") or getText("IGUI_ALifeRU_73fe7c89c0b8fc")), go = "terrible" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_898db2794e24d5") or getText("IGUI_ALifeRU_898db2794e24d5")), go = "comply" } } },
        terrible = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_9ad1e604be488d") or getText("IGUI_ALifeRU_9ad1e604be488d")) }, emote = "smile", effect = { rep = 2 }, finish = { afterMs = 3000, mood = "warm" } },
        comply = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_cd21a8d0dd04cb") or getText("IGUI_ALifeRU_cd21a8d0dd04cb")) }, emote = "laugh", effect = { rep = 2 }, finish = { afterMs = 2500, mood = "warm" } },
      },
    },
    {
      id = "military_any_info_dead_convoy", who = { blocs = { "military" } }, days = { 7, 9999 },
      stance = { "friendly", "neutral" }, tab = "info", weight = 2, once = false, cooldownHours = 24,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ec0f4cf17442ae") or getText("IGUI_ALifeRU_ec0f4cf17442ae")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_0ed2702fe7068d") or getText("IGUI_ALifeRU_0ed2702fe7068d")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_afc51e98457455") or getText("IGUI_ALifeRU_afc51e98457455")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_9eff91ea244321") or getText("IGUI_ALifeRU_9eff91ea244321")), go = "shot" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b94aff2c0be0d1") or getText("IGUI_ALifeRU_b94aff2c0be0d1")), go = "turned" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_759340f33a4e30") or getText("IGUI_ALifeRU_759340f33a4e30")), go = "close" } } },
        shot = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_7ad743b99a9ca4") or getText("IGUI_ALifeRU_7ad743b99a9ca4")) }, emote = "angry", effect = { rep = 2, factionRep = 1 }, finish = { afterMs = 3000 } },
        turned = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_916079333dfdae") or getText("IGUI_ALifeRU_916079333dfdae")) }, emote = "sigh", effect = { rep = 1 }, finish = { afterMs = 3000 } },
        close = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_440c88f6afa98c") or getText("IGUI_ALifeRU_440c88f6afa98c")) }, finish = { afterMs = 2500 } },
      },
    },
    {
      id = "military_any_order_quiet", who = { blocs = { "military" } }, days = nil,
      stance = { "friendly", "neutral" }, tab = "order", weight = 1, once = false, cooldownHours = 6,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_2ffd58d12653b9") or getText("IGUI_ALifeRU_2ffd58d12653b9")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_258f5d1a5af781") or getText("IGUI_ALifeRU_258f5d1a5af781")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_2435be1db505e5") or getText("IGUI_ALifeRU_2435be1db505e5")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_96e0a4b5cec64e") or getText("IGUI_ALifeRU_96e0a4b5cec64e")), go = "lead" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_915e99bc852cc4") or getText("IGUI_ALifeRU_915e99bc852cc4")), go = "fine" } } },
        lead = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_db53dc10627fee") or getText("IGUI_ALifeRU_db53dc10627fee")) }, effect = { rep = 1 }, finish = { afterMs = 2500 } },
        fine = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_9e422dd85b056d") or getText("IGUI_ALifeRU_9e422dd85b056d")) }, finish = { afterMs = 2000 } },
      },
    },
    {
      id = "military_any_how_many", who = { blocs = { "military" } }, days = nil,
      stance = { "careful", "neutral" }, tab = "ask", weight = 2, once = false, cooldownHours = 12,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ea4c387a476d60") or getText("IGUI_ALifeRU_ea4c387a476d60")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_71564251c946c5") or getText("IGUI_ALifeRU_71564251c946c5")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_198baa375eedaa") or getText("IGUI_ALifeRU_198baa375eedaa")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_2c42426af8eb9d") or getText("IGUI_ALifeRU_2c42426af8eb9d")), go = "press" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_d096c73c7cdd2c") or getText("IGUI_ALifeRU_d096c73c7cdd2c")), go = "trust", need = { rep = 25 } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_3236eb52aed93e") or getText("IGUI_ALifeRU_3236eb52aed93e")), go = "fair" } } },
        press = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4a83bf957e9d3b") or getText("IGUI_ALifeRU_4a83bf957e9d3b")) }, next = "press2" },
        press2 = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4676faafb645b9") or getText("IGUI_ALifeRU_4676faafb645b9")) }, finish = { afterMs = 2500, mood = "cold" } },
        trust = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_6aeac9995e24c9") or getText("IGUI_ALifeRU_6aeac9995e24c9")) }, emote = "sigh", effect = { rep = 2, memory = "military_told_numbers" }, finish = { afterMs = 3500 } },
        fair = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_9183d7da3a4d5b") or getText("IGUI_ALifeRU_9183d7da3a4d5b")) }, effect = { rep = 1 }, finish = { afterMs = 2500 } },
      },
    },
  },
}
