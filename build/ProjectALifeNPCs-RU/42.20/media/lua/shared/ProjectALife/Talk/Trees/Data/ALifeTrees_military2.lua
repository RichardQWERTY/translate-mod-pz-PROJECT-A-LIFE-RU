return {
  bloc = "military",
  lines = {},
  trees = {
    {
      id = "military_d7_command_silent", who = { blocs = { "military" } }, days = { 7, 14 },
      stance = { "friendly", "neutral", "careful" }, tab = "ask", weight = 3, once = false, cooldownHours = 12,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_1d89635fdf50f4") or getText("IGUI_ALifeRU_1d89635fdf50f4")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c458c6b44abc55") or getText("IGUI_ALifeRU_c458c6b44abc55")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_0175cfb61860cb") or getText("IGUI_ALifeRU_0175cfb61860cb")) }, next = "s2" },
        s2 = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ad56d0acf2bbc2") or getText("IGUI_ALifeRU_ad56d0acf2bbc2")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a4c4cbefffab43") or getText("IGUI_ALifeRU_a4c4cbefffab43")), go = "down" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f917bf5879c6d0") or getText("IGUI_ALifeRU_f917bf5879c6d0")), go = "gone" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_62ac973265b9fa") or getText("IGUI_ALifeRU_62ac973265b9fa")), go = "plan_do" } } },
        down = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4404f1cf8956d2") or getText("IGUI_ALifeRU_4404f1cf8956d2")) }, finish = { afterMs = 3000 } },
        gone = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_914a86f9aae9a1") or getText("IGUI_ALifeRU_914a86f9aae9a1")) }, emote = "angry", finish = { afterMs = 3500, mood = "cold" } },
        plan_do = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_3bb850d1af8aa0") or getText("IGUI_ALifeRU_3bb850d1af8aa0")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_775d77e4832926") or getText("IGUI_ALifeRU_775d77e4832926")), go = "cant" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ab9a1358a97a93") or getText("IGUI_ALifeRU_ab9a1358a97a93")), go = "bye" } } },
        cant = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_994afeba24380b") or getText("IGUI_ALifeRU_994afeba24380b")) }, emote = "look_away", finish = { afterMs = 3500 } },
        bye = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_1e7a8b078a5f5c") or getText("IGUI_ALifeRU_1e7a8b078a5f5c")) }, finish = { afterMs = 2000 } },
      },
    },
    {
      id = "military_d7_lt_left", who = { blocs = { "military" } }, days = { 7, 14 },
      stance = { "friendly", "neutral" }, tab = "ask", weight = 2, once = false, cooldownHours = 24,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_cf1e3b1292360f") or getText("IGUI_ALifeRU_cf1e3b1292360f")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ed00a08cd00914") or getText("IGUI_ALifeRU_ed00a08cd00914")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4999bcf2f86069") or getText("IGUI_ALifeRU_4999bcf2f86069")) }, next = "s2" },
        s2 = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_dcb634c2a44c45") or getText("IGUI_ALifeRU_dcb634c2a44c45")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c9f80668473665") or getText("IGUI_ALifeRU_c9f80668473665")), go = "back" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_618aa639bc98c5") or getText("IGUI_ALifeRU_618aa639bc98c5")), go = "ran" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ee19ca7c2cda79") or getText("IGUI_ALifeRU_ee19ca7c2cda79")), go = "who" } } },
        back = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ddf252cf0cd37f") or getText("IGUI_ALifeRU_ddf252cf0cd37f")) }, emote = "laugh", finish = { afterMs = 3000 } },
        ran = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b8f9d6cf876c33") or getText("IGUI_ALifeRU_b8f9d6cf876c33")) }, emote = "angry", finish = { afterMs = 3000, mood = "cold" } },
        who = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_e6edb41a5f9f25") or getText("IGUI_ALifeRU_e6edb41a5f9f25")) }, finish = { afterMs = 3000 } },
      },
    },
    {
      id = "military_d7_why_still_here", who = { blocs = { "military" } }, days = { 7, 14 },
      stance = { "friendly", "neutral", "careful" }, tab = "ask", weight = 2, once = false, cooldownHours = 24,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_09daed3209bc3f") or getText("IGUI_ALifeRU_09daed3209bc3f")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_fc1264630d8e9e") or getText("IGUI_ALifeRU_fc1264630d8e9e")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_316c32369d6cb1") or getText("IGUI_ALifeRU_316c32369d6cb1")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_51a604897d97db") or getText("IGUI_ALifeRU_51a604897d97db")), go = "home" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f845909ddf8da7") or getText("IGUI_ALifeRU_f845909ddf8da7")), go = "loyal" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_3d2b7b47066142") or getText("IGUI_ALifeRU_3d2b7b47066142")), go = "come" } } },
        home = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_7379ff85996ccd") or getText("IGUI_ALifeRU_7379ff85996ccd")) }, emote = "sigh", finish = { afterMs = 3500 } },
        loyal = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_e43b093ead89b7") or getText("IGUI_ALifeRU_e43b093ead89b7")) }, finish = { afterMs = 3000 } },
        come = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_05468307fbea74") or getText("IGUI_ALifeRU_05468307fbea74")) }, emote = "look_away", effect = { rep = 2 }, finish = { afterMs = 3000 } },
      },
    },
    {
      id = "military_d7_rations", who = { blocs = { "military" } }, days = { 7, 14 },
      stance = { "friendly", "neutral" }, tab = "ask", weight = 2, once = false, cooldownHours = 24,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_6ddc0ed7e952ab") or getText("IGUI_ALifeRU_6ddc0ed7e952ab")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4caf98f3f2a3d7") or getText("IGUI_ALifeRU_4caf98f3f2a3d7")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4fcfe9c70f3c67") or getText("IGUI_ALifeRU_4fcfe9c70f3c67")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_8ab11f780ef368") or getText("IGUI_ALifeRU_8ab11f780ef368")), go = "give", need = { item = "Base.TinnedBeans", count = 2 } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c31bf1b031d816") or getText("IGUI_ALifeRU_c31bf1b031d816")), go = "loot" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_22c9aeb25e6806") or getText("IGUI_ALifeRU_22c9aeb25e6806")), go = "rough" } } },
        give = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a1bf62ef5546e9") or getText("IGUI_ALifeRU_a1bf62ef5546e9")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_36084b98c3095d") or getText("IGUI_ALifeRU_36084b98c3095d")) }, emote = "smile", effect = { take = { item = "Base.TinnedBeans", count = 2 }, rep = 5, factionRep = 1, memory = "military_fed_squad" }, next = "give2" },
        give2 = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_58f0f88fdaff55") or getText("IGUI_ALifeRU_58f0f88fdaff55")) }, finish = { afterMs = 3000, mood = "warm" } },
        loot = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_fe1fb48851e2e5") or getText("IGUI_ALifeRU_fe1fb48851e2e5")) }, finish = { afterMs = 3000 } },
        rough = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_667ade5b49624b") or getText("IGUI_ALifeRU_667ade5b49624b")) }, finish = { afterMs = 2000 } },
      },
    },
    {
      id = "military_d7_desert_whisper", who = { blocs = { "military" } }, days = { 7, 14 },
      stance = { "friendly" }, tab = "ask", weight = 2, once = false, cooldownHours = 24, minRep = 10,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c867f1d5ec2d38") or getText("IGUI_ALifeRU_c867f1d5ec2d38")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_5dcbb9f78db42c") or getText("IGUI_ALifeRU_5dcbb9f78db42c")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ef93634540ddf7") or getText("IGUI_ALifeRU_ef93634540ddf7")) }, emote = "scared", next = "s2" },
        s2 = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_90ec0d3b44a27e") or getText("IGUI_ALifeRU_90ec0d3b44a27e")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_3ea54577e46d0d") or getText("IGUI_ALifeRU_3ea54577e46d0d")), go = "where" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c3d8398a4f296e") or getText("IGUI_ALifeRU_c3d8398a4f296e")), go = "me" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_600c9314b11ec5") or getText("IGUI_ALifeRU_600c9314b11ec5")), go = "stay" } } },
        where = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_753c58c2ad02c5") or getText("IGUI_ALifeRU_753c58c2ad02c5")) }, finish = { afterMs = 3000 } },
        me = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_2ecb5ca42e6d89") or getText("IGUI_ALifeRU_2ecb5ca42e6d89")) }, effect = { rep = 2 }, finish = { afterMs = 3500, mood = "warm" } },
        stay = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a4d05e5f97d3b2") or getText("IGUI_ALifeRU_a4d05e5f97d3b2")) }, effect = { rep = 1 }, finish = { afterMs = 3000 } },
      },
    },
    {
      id = "military_d7_trade_batteries", who = { blocs = { "military" } }, days = { 7, 30 },
      stance = { "friendly", "neutral" }, tab = "trade", weight = 2, once = false, cooldownHours = 12,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_99332c92dd0fbc") or getText("IGUI_ALifeRU_99332c92dd0fbc")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_5a7ae9043daec4") or getText("IGUI_ALifeRU_5a7ae9043daec4")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_55db3ec2855f70") or getText("IGUI_ALifeRU_55db3ec2855f70")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_5fdbf58b6fdc86") or getText("IGUI_ALifeRU_5fdbf58b6fdc86")), go = "deal", need = { item = "Base.Battery", count = 4 } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_2b641843549968") or getText("IGUI_ALifeRU_2b641843549968")), go = "band", need = { item = "Base.Bandage", count = 4 } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_7aac1173dae209") or getText("IGUI_ALifeRU_7aac1173dae209")), go = "none" } } },
        deal = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_d82327fe81b5e3") or getText("IGUI_ALifeRU_d82327fe81b5e3")) }, emote = "smile", effect = { take = { item = "Base.Battery", count = 4 }, give = { item = "Base.Bullets9mmBox", count = 1 }, rep = 2 }, finish = { afterMs = 3000, mood = "warm" } },
        band = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4436947eb97e3a") or getText("IGUI_ALifeRU_4436947eb97e3a")) }, effect = { take = { item = "Base.Bandage", count = 4 }, give = { item = "Base.ShotgunShellsBox", count = 1 }, rep = 2 }, finish = { afterMs = 3000 } },
        none = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_e2a87df96b40f0") or getText("IGUI_ALifeRU_e2a87df96b40f0")) }, finish = { afterMs = 2000 } },
      },
    },
    {
      id = "military_d7_task_batteries", who = { blocs = { "military" } }, days = { 7, 14 },
      stance = { "friendly", "neutral" }, tab = "task", weight = 2, once = false, cooldownHours = 24,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_0a67b191ce7760") or getText("IGUI_ALifeRU_0a67b191ce7760")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_14fe9607d90163") or getText("IGUI_ALifeRU_14fe9607d90163")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4c2eabb0cf654e") or getText("IGUI_ALifeRU_4c2eabb0cf654e")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_68af30a83e8a90") or getText("IGUI_ALifeRU_68af30a83e8a90")), go = "done", need = { taskDone = "fetch_item" } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_6dc02ac5fb6b4a") or getText("IGUI_ALifeRU_6dc02ac5fb6b4a")), go = "ask" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_8f9b588453c74a") or getText("IGUI_ALifeRU_8f9b588453c74a")), go = "harsh" } } },
        ask = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_5c698cf3db8785") or getText("IGUI_ALifeRU_5c698cf3db8785")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_af5edaa6f9bbb1") or getText("IGUI_ALifeRU_af5edaa6f9bbb1")), go = "yes", effect = { task = { id = "fetch_item", item = "Base.Battery", count = 6, reward = "ammo_small" } } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c86510de84003b") or getText("IGUI_ALifeRU_c86510de84003b")), go = "bye" } } },
        harsh = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_cd6fece0a7a5e9") or getText("IGUI_ALifeRU_cd6fece0a7a5e9")) }, emote = "angry", finish = { afterMs = 3000, mood = "cold" } },
        yes = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_8790814104a8e8") or getText("IGUI_ALifeRU_8790814104a8e8")) }, finish = { afterMs = 2500 } },
        done = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_63a46524062bf6") or getText("IGUI_ALifeRU_63a46524062bf6")) }, emote = "smile", next = "done2" },
        done2 = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_64a798bee3e920") or getText("IGUI_ALifeRU_64a798bee3e920")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_668e816c453e2d") or getText("IGUI_ALifeRU_668e816c453e2d")), go = "paid", effect = { reward = "ammo_small", rep = 3 } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_fea6f2db7a2ae2") or getText("IGUI_ALifeRU_fea6f2db7a2ae2")), effect = { negotiate = { skill = "charm", dc = 4, win = "win", lose = "lose" } } } } },
        paid = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a0243551781b7b") or getText("IGUI_ALifeRU_a0243551781b7b")) }, effect = { memory = "military_radio_friend" }, finish = { afterMs = 3000, mood = "warm" } },
        win = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b2eea02d5f423b") or getText("IGUI_ALifeRU_b2eea02d5f423b")) }, effect = { reward = "pistol_m9", rep = 2 }, finish = { afterMs = 3000 } },
        lose = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_01485c74f1da5d") or getText("IGUI_ALifeRU_01485c74f1da5d")) }, effect = { reward = "ammo_small" }, finish = { afterMs = 2500 } },
        bye = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_54dba7bb417b7b") or getText("IGUI_ALifeRU_54dba7bb417b7b")) }, finish = { afterMs = 2000 } },
      },
    },
    {
      id = "military_d7_task_scout", who = { blocs = { "military" } }, days = { 7, 30 },
      stance = { "friendly", "neutral" }, tab = "task", weight = 2, once = false, cooldownHours = 24,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_862f8dc6ad5467") or getText("IGUI_ALifeRU_862f8dc6ad5467")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_8c8a3be34ef4e4") or getText("IGUI_ALifeRU_8c8a3be34ef4e4")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f3eefcf9720a8b") or getText("IGUI_ALifeRU_f3eefcf9720a8b")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_38c4e792a34c26") or getText("IGUI_ALifeRU_38c4e792a34c26")), go = "done", need = { taskDone = "scout_outpost" } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_97d67a9798a5b1") or getText("IGUI_ALifeRU_97d67a9798a5b1")), go = "yes", effect = { task = { id = "scout_outpost", reward = "ammo_small" } } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_3e77813a63f2b9") or getText("IGUI_ALifeRU_3e77813a63f2b9")), go = "own" } } },
        own = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c87f8d5f6334e2") or getText("IGUI_ALifeRU_c87f8d5f6334e2")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_7b1c694a6e1581") or getText("IGUI_ALifeRU_7b1c694a6e1581")), go = "yes", effect = { task = { id = "scout_outpost", reward = "ammo_small" } } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_1a0e10a308db73") or getText("IGUI_ALifeRU_1a0e10a308db73")), go = "bye" } } },
        yes = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b83510aecbd085") or getText("IGUI_ALifeRU_b83510aecbd085")) }, finish = { afterMs = 3000 } },
        done = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_30abf4a27f452d") or getText("IGUI_ALifeRU_30abf4a27f452d")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_417dbc1b87092e") or getText("IGUI_ALifeRU_417dbc1b87092e")), go = "paid", effect = { reward = "ammo_small", rep = 3, factionRep = 1 } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_e3e7ddd710b42d") or getText("IGUI_ALifeRU_e3e7ddd710b42d")), effect = { negotiate = { skill = "charm", dc = 4, win = "win", lose = "lose" } } } } },
        paid = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4b1fd3dcdda034") or getText("IGUI_ALifeRU_4b1fd3dcdda034")) }, finish = { afterMs = 2500, mood = "warm" } },
        win = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ca869b9759dd69") or getText("IGUI_ALifeRU_ca869b9759dd69")) }, effect = { reward = "ammo_small", give = { item = "Base.Bullets9mmBox", count = 1 }, rep = 2 }, finish = { afterMs = 3000 } },
        lose = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_2469cd5e2eb199") or getText("IGUI_ALifeRU_2469cd5e2eb199")) }, effect = { reward = "ammo_small" }, finish = { afterMs = 2500 } },
        bye = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_80433b5aa03440") or getText("IGUI_ALifeRU_80433b5aa03440")) }, finish = { afterMs = 2000 } },
      },
    },
    {
      id = "military_d7_info_command_gone", who = { blocs = { "military" } }, days = { 7, 30 },
      stance = { "friendly", "neutral", "careful" }, tab = "info", weight = 2, once = false, cooldownHours = 24,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4b4bdc10c4aad8") or getText("IGUI_ALifeRU_4b4bdc10c4aad8")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_e251d2e982fd95") or getText("IGUI_ALifeRU_e251d2e982fd95")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_9cf2daf08db8f6") or getText("IGUI_ALifeRU_9cf2daf08db8f6")) }, emote = "angry", choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_d484aa28d0fc13") or getText("IGUI_ALifeRU_d484aa28d0fc13")), go = "convoy" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_3261a357a7b806") or getText("IGUI_ALifeRU_3261a357a7b806")), go = "nobody" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_2d0c17a9ce767b") or getText("IGUI_ALifeRU_2d0c17a9ce767b")), go = "forget" } } },
        convoy = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_bf2ae4624e2cfe") or getText("IGUI_ALifeRU_bf2ae4624e2cfe")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_8893431c92e131") or getText("IGUI_ALifeRU_8893431c92e131")) }, next = "convoy2" },
        convoy2 = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_2a5cbe12e89924") or getText("IGUI_ALifeRU_2a5cbe12e89924")) }, emote = "look_away", effect = { rep = 2, memory = "military_told_convoy" }, finish = { afterMs = 3500 } },
        nobody = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4f1d01bea3ee8e") or getText("IGUI_ALifeRU_4f1d01bea3ee8e")) }, emote = "sigh", finish = { afterMs = 3500 } },
        forget = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_caf8c9ca614e73") or getText("IGUI_ALifeRU_caf8c9ca614e73")) }, finish = { afterMs = 2000, mood = "cold" } },
      },
    },
    {
      id = "military_d7_info_heli_down", who = { blocs = { "military" } }, days = { 7, 60 },
      stance = { "friendly", "neutral", "careful" }, tab = "info", weight = 2, once = false, cooldownHours = 24,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_aa976ef780b481") or getText("IGUI_ALifeRU_aa976ef780b481")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_d1888390975175") or getText("IGUI_ALifeRU_d1888390975175")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_8db956c840a583") or getText("IGUI_ALifeRU_8db956c840a583")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a9c4c2ae3f4eb8") or getText("IGUI_ALifeRU_a9c4c2ae3f4eb8")), go = "near" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4a76c8a1a06f32") or getText("IGUI_ALifeRU_4a76c8a1a06f32")), go = "fall" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_758895724d4191") or getText("IGUI_ALifeRU_758895724d4191")), go = "gone" } } },
        near = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_d0ba1b96d28803") or getText("IGUI_ALifeRU_d0ba1b96d28803")) }, next = "near2" },
        near2 = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_fcbedcaa5bfb80") or getText("IGUI_ALifeRU_fcbedcaa5bfb80")) }, effect = { rep = 2 }, finish = { afterMs = 3500 } },
        fall = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_8b46d88ca4382c") or getText("IGUI_ALifeRU_8b46d88ca4382c")) }, emote = "sigh", finish = { afterMs = 3500 } },
        gone = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_bd954045c644c2") or getText("IGUI_ALifeRU_bd954045c644c2")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_82235146023a0a") or getText("IGUI_ALifeRU_82235146023a0a")) }, finish = { afterMs = 3000, mood = "cold" } },
      },
    },
    {
      id = "military_d7_order_stand_down", who = { blocs = { "military" } }, days = { 7, 30 },
      stance = { "neutral", "careful" }, tab = "order", weight = 1, once = false, cooldownHours = 24,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c3912b76aea727") or getText("IGUI_ALifeRU_c3912b76aea727")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_9941d09302486c") or getText("IGUI_ALifeRU_9941d09302486c")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_381cd8ce1f99be") or getText("IGUI_ALifeRU_381cd8ce1f99be")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_fa048c849f539d") or getText("IGUI_ALifeRU_fa048c849f539d")), go = "cmd" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b4d698fe871027") or getText("IGUI_ALifeRU_b4d698fe871027")), go = "vet", need = { profession = "veteran" } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_6d71dc0a6ca18e") or getText("IGUI_ALifeRU_6d71dc0a6ca18e")), go = "fine" } } },
        cmd = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_63da4aced5c26c") or getText("IGUI_ALifeRU_63da4aced5c26c")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_d397290761fd36") or getText("IGUI_ALifeRU_d397290761fd36")) }, finish = { afterMs = 3000, mood = "cold" } },
        vet = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_42195e339588a8") or getText("IGUI_ALifeRU_42195e339588a8")) }, emote = "cry", next = "vet2" },
        vet2 = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_3659914e554ac3") or getText("IGUI_ALifeRU_3659914e554ac3")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f721de33441c6b") or getText("IGUI_ALifeRU_f721de33441c6b")), go = "alive" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_023bbc86354130") or getText("IGUI_ALifeRU_023bbc86354130")), go = "fine" } } },
        alive = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4586a37730a75e") or getText("IGUI_ALifeRU_4586a37730a75e")) }, effect = { rep = 5, memory = "military_vet_known" }, finish = { afterMs = 3500, mood = "warm" } },
        fine = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f3acf6932d7f41") or getText("IGUI_ALifeRU_f3acf6932d7f41")) }, finish = { afterMs = 2000 } },
      },
    },
    {
      id = "military_d7_checkpoint_test", who = { blocs = { "military" } }, days = { 7, 30 },
      stance = { "careful" }, tab = "ask", weight = 3, once = false, cooldownHours = 4,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_2006ac2ca8c353") or getText("IGUI_ALifeRU_2006ac2ca8c353")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_3fa75671cc243a") or getText("IGUI_ALifeRU_3fa75671cc243a")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_baa07c01ecff06") or getText("IGUI_ALifeRU_baa07c01ecff06")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_0569e3024f0ed3") or getText("IGUI_ALifeRU_0569e3024f0ed3")), go = "turn", need = { unarmed = true } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_262dbd75147c72") or getText("IGUI_ALifeRU_262dbd75147c72")), go = "slung", need = { armed = true } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_21fd1fc31fa764") or getText("IGUI_ALifeRU_21fd1fc31fa764")), go = "jumpy" } } },
        turn = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_26a66e8acc284c") or getText("IGUI_ALifeRU_26a66e8acc284c")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f1aa332b5883d6") or getText("IGUI_ALifeRU_f1aa332b5883d6")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_95034982c26678") or getText("IGUI_ALifeRU_95034982c26678")), go = "truth" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_eedd8207925e6d") or getText("IGUI_ALifeRU_eedd8207925e6d")), go = "friend" } } },
        truth = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4f99c05f47871b") or getText("IGUI_ALifeRU_4f99c05f47871b")) }, effect = { rep = 2 }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_66ebb895741467") or getText("IGUI_ALifeRU_66ebb895741467")), go = "work" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_1eecf20270f522") or getText("IGUI_ALifeRU_1eecf20270f522")), go = "road" } } },
        friend = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_221b4d9f5ee91e") or getText("IGUI_ALifeRU_221b4d9f5ee91e")) }, effect = { rep = 3 }, finish = { afterMs = 3000 } },
        work = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_61d85219577e8d") or getText("IGUI_ALifeRU_61d85219577e8d")) }, finish = { afterMs = 3000 } },
        road = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_69c8b9c5d76623") or getText("IGUI_ALifeRU_69c8b9c5d76623")) }, finish = { afterMs = 2500 } },
        slung = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_5379728b82670a") or getText("IGUI_ALifeRU_5379728b82670a")) }, finish = { afterMs = 3000 } },
        jumpy = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_81192bd7449435") or getText("IGUI_ALifeRU_81192bd7449435")) }, finish = { afterMs = 3000, mood = "cold" } },
      },
    },
    {
      id = "military_d7_task_letter", who = { blocs = { "military" } }, days = { 7, 30 },
      stance = { "friendly" }, tab = "task", weight = 2, once = false, cooldownHours = 48,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_9bff67f38197e3") or getText("IGUI_ALifeRU_9bff67f38197e3")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b7b2867f84fe3d") or getText("IGUI_ALifeRU_b7b2867f84fe3d")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_6108b6da5dc50e") or getText("IGUI_ALifeRU_6108b6da5dc50e")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f532b45dc394a7") or getText("IGUI_ALifeRU_f532b45dc394a7")), go = "done", need = { taskDone = "deliver" } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_38e5ad03ca8a1b") or getText("IGUI_ALifeRU_38e5ad03ca8a1b")), go = "who" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_9337bd20fb4937") or getText("IGUI_ALifeRU_9337bd20fb4937")), go = "no" } } },
        who = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_1e583aaf18a882") or getText("IGUI_ALifeRU_1e583aaf18a882")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_48689076a23489") or getText("IGUI_ALifeRU_48689076a23489")), go = "yes", effect = { task = { id = "deliver", reward = "food_small" } } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_bcc44beac322f6") or getText("IGUI_ALifeRU_bcc44beac322f6")), go = "no" } } },
        yes = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_5a33514b51b567") or getText("IGUI_ALifeRU_5a33514b51b567")) }, finish = { afterMs = 3500, mood = "warm" } },
        done = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f344f07476be07") or getText("IGUI_ALifeRU_f344f07476be07")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_d90ad58e7aa394") or getText("IGUI_ALifeRU_d90ad58e7aa394")), go = "quiet", effect = { reward = "food_small", rep = 5 } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_2516ae67e12ffb") or getText("IGUI_ALifeRU_2516ae67e12ffb")), effect = { negotiate = { skill = "charm", dc = 5, win = "win", lose = "lose" } } } } },
        quiet = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_900eb6eebdb782") or getText("IGUI_ALifeRU_900eb6eebdb782")) }, emote = "cry", finish = { afterMs = 3500, mood = "warm" } },
        win = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_7a5817bb5e2323") or getText("IGUI_ALifeRU_7a5817bb5e2323")) }, effect = { reward = "ammo_small", rep = 3 }, finish = { afterMs = 3000 } },
        lose = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b74853b4c869ed") or getText("IGUI_ALifeRU_b74853b4c869ed")) }, effect = { reward = "food_small" }, finish = { afterMs = 3000, mood = "cold" } },
        no = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_27506e79c72af3") or getText("IGUI_ALifeRU_27506e79c72af3")) }, emote = "look_away", finish = { afterMs = 2000 } },
      },
    },
    {
      id = "military_d7_cordon_paper", who = { factions = { "alife_cordon" } }, days = { 7, 30 },
      stance = { "careful", "neutral" }, tab = "ask", weight = 3, once = false, cooldownHours = 12,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_fce337c833f3d2") or getText("IGUI_ALifeRU_fce337c833f3d2")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a5878f8a97a357") or getText("IGUI_ALifeRU_a5878f8a97a357")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_29d539f64ab1ae") or getText("IGUI_ALifeRU_29d539f64ab1ae")) }, next = "s2" },
        s2 = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4e4cc2a299cf22") or getText("IGUI_ALifeRU_4e4cc2a299cf22")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b884bf2705c90b") or getText("IGUI_ALifeRU_b884bf2705c90b")), go = "breaking" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_742517b5eac248") or getText("IGUI_ALifeRU_742517b5eac248")), go = "other" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_95678ce09f304d") or getText("IGUI_ALifeRU_95678ce09f304d")), go = "why" } } },
        breaking = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_d1b42aa90f9976") or getText("IGUI_ALifeRU_d1b42aa90f9976")) }, finish = { afterMs = 3000 } },
        other = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b94046a77da00f") or getText("IGUI_ALifeRU_b94046a77da00f")) }, emote = "look_away", finish = { afterMs = 3500 } },
        why = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f24abc90cab411") or getText("IGUI_ALifeRU_f24abc90cab411")) }, emote = "sigh", effect = { rep = 2 }, finish = { afterMs = 3000 } },
      },
    },
    {
      id = "military_d7_crossers", who = { blocs = { "military" } }, days = { 7, 30 },
      stance = { "neutral", "careful" }, tab = "ask", weight = 1, once = false, cooldownHours = 48,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_675a3a8820abe7") or getText("IGUI_ALifeRU_675a3a8820abe7")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_5859f015cf1716") or getText("IGUI_ALifeRU_5859f015cf1716")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_337d80e0ff10db") or getText("IGUI_ALifeRU_337d80e0ff10db")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_46885bb87aeec5") or getText("IGUI_ALifeRU_46885bb87aeec5")), go = "everyone" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b159f700b82bc3") or getText("IGUI_ALifeRU_b159f700b82bc3")), go = "is_true" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_394335d331f713") or getText("IGUI_ALifeRU_394335d331f713")), go = "forget" } } },
        everyone = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_3bc8b66620a136") or getText("IGUI_ALifeRU_3bc8b66620a136")) }, finish = { afterMs = 2500, mood = "cold" } },
        is_true = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_fef7b8e7570803") or getText("IGUI_ALifeRU_fef7b8e7570803")) }, emote = "look_away", next = "true2" },
        true2 = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_1a2c3eb77abf86") or getText("IGUI_ALifeRU_1a2c3eb77abf86")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_e0fc44e630e817") or getText("IGUI_ALifeRU_e0fc44e630e817")), go = "orders" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c886b138ab0716") or getText("IGUI_ALifeRU_c886b138ab0716")), go = "right" } } },
        orders = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_9f592bcc80c0f8") or getText("IGUI_ALifeRU_9f592bcc80c0f8")) }, effect = { rep = 2 }, finish = { afterMs = 3500 } },
        right = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_62677f861ab969") or getText("IGUI_ALifeRU_62677f861ab969")) }, finish = { afterMs = 2500, mood = "cold" } },
        forget = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_077f07e54b5e6e") or getText("IGUI_ALifeRU_077f07e54b5e6e")) }, finish = { afterMs = 2000 } },
      },
    },
    {
      id = "military_d7_task_antibiotics", who = { blocs = { "military" }, professions = { "medic", "corpsman", "orderly", "medical officer" } }, days = { 7, 30 },
      stance = { "friendly", "neutral" }, tab = "task", weight = 2, once = false, cooldownHours = 24,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_2b7fb9c47c6a83") or getText("IGUI_ALifeRU_2b7fb9c47c6a83")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_8473ebe8e2e6d4") or getText("IGUI_ALifeRU_8473ebe8e2e6d4")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_0e9f5da7442f08") or getText("IGUI_ALifeRU_0e9f5da7442f08")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f94f6ada18943f") or getText("IGUI_ALifeRU_f94f6ada18943f")), go = "done", need = { taskDone = "medicine" } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_bf2e00693ffa41") or getText("IGUI_ALifeRU_bf2e00693ffa41")), go = "yes", effect = { task = { id = "medicine", reward = "ammo_small" } } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f7c049b9ef4ef4") or getText("IGUI_ALifeRU_f7c049b9ef4ef4")), go = "bite" } } },
        bite = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_06e3c38d001ffd") or getText("IGUI_ALifeRU_06e3c38d001ffd")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_6f414db68cd805") or getText("IGUI_ALifeRU_6f414db68cd805")), go = "yes", effect = { task = { id = "medicine", reward = "ammo_small" } } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_bd30c000b0b10d") or getText("IGUI_ALifeRU_bd30c000b0b10d")), go = "no" } } },
        yes = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b152826e2a50ad") or getText("IGUI_ALifeRU_b152826e2a50ad")) }, finish = { afterMs = 3000 } },
        done = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_5e112aaabc2948") or getText("IGUI_ALifeRU_5e112aaabc2948")) }, emote = "smile", choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_68e49ed6c3ab8e") or getText("IGUI_ALifeRU_68e49ed6c3ab8e")), go = "paid", effect = { reward = "ammo_small", rep = 5 } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f53db59a6dd0f1") or getText("IGUI_ALifeRU_f53db59a6dd0f1")), effect = { negotiate = { skill = "charm", dc = 4, win = "win", lose = "lose" } } } } },
        paid = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_11e363c9de3e6a") or getText("IGUI_ALifeRU_11e363c9de3e6a")) }, emote = "laugh", finish = { afterMs = 3000, mood = "warm" } },
        win = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ccd0787d497323") or getText("IGUI_ALifeRU_ccd0787d497323")) }, effect = { reward = "pistol_1911", rep = 3 }, finish = { afterMs = 3000, mood = "warm" } },
        lose = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_9ce3cb743cb515") or getText("IGUI_ALifeRU_9ce3cb743cb515")) }, effect = { reward = "ammo_small" }, finish = { afterMs = 3000 } },
        no = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ab9cf50837dae5") or getText("IGUI_ALifeRU_ab9cf50837dae5")) }, emote = "sigh", finish = { afterMs = 2000 } },
      },
    },
    {
      id = "military_d7_sf_waiting", who = { factions = { "alife_sf_detachment", "alife_delta_detachment" } }, days = { 7, 30 },
      stance = { "careful", "neutral" }, tab = "ask", weight = 2, once = false, cooldownHours = 24,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b4a45b88530300") or getText("IGUI_ALifeRU_b4a45b88530300")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_9695ac9d630efa") or getText("IGUI_ALifeRU_9695ac9d630efa")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_94dccd6bf4522a") or getText("IGUI_ALifeRU_94dccd6bf4522a")) }, next = "s2" },
        s2 = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_aaa768e8dfd119") or getText("IGUI_ALifeRU_aaa768e8dfd119")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_adb26b055fe6ec") or getText("IGUI_ALifeRU_adb26b055fe6ec")), go = "take" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_dd12d739bf64b8") or getText("IGUI_ALifeRU_dd12d739bf64b8")), go = "never" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_2e57f88d755533") or getText("IGUI_ALifeRU_2e57f88d755533")), go = "bye" } } },
        take = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_459e343923120b") or getText("IGUI_ALifeRU_459e343923120b")) }, finish = { afterMs = 3000 } },
        never = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a03afc5e3a5881") or getText("IGUI_ALifeRU_a03afc5e3a5881")) }, finish = { afterMs = 3000 } },
        bye = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_edae52eb0cdd57") or getText("IGUI_ALifeRU_edae52eb0cdd57")) }, finish = { afterMs = 2000 } },
      },
    },
    {
      id = "military_d7_militia_in_charge", who = { factions = { "alife_road_militia" } }, days = { 7, 30 },
      stance = { "friendly", "neutral", "careful" }, tab = "ask", weight = 2, once = false, cooldownHours = 24,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_1d678c1cef800c") or getText("IGUI_ALifeRU_1d678c1cef800c")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_30a6de19d259fd") or getText("IGUI_ALifeRU_30a6de19d259fd")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4f489dc015c27b") or getText("IGUI_ALifeRU_4f489dc015c27b")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_3358eed489503e") or getText("IGUI_ALifeRU_3358eed489503e")), go = "big" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_e3446a54824b19") or getText("IGUI_ALifeRU_e3446a54824b19")), go = "guard" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_573e4d22cf84b8") or getText("IGUI_ALifeRU_573e4d22cf84b8")), go = "rules" } } },
        big = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ac58aad812cff9") or getText("IGUI_ALifeRU_ac58aad812cff9")) }, finish = { afterMs = 3000 } },
        guard = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f703b3d085aa3e") or getText("IGUI_ALifeRU_f703b3d085aa3e")) }, finish = { afterMs = 3500 } },
        rules = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_3ba3e9a4aefb65") or getText("IGUI_ALifeRU_3ba3e9a4aefb65")) }, effect = { rep = 1 }, finish = { afterMs = 3500 } },
      },
    },
    {
      id = "military_d7_task_wire", who = { blocs = { "military" } }, days = { 7, 30 },
      stance = { "friendly", "neutral" }, tab = "task", weight = 2, once = false, cooldownHours = 24,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_27a1c5e6c6f9d6") or getText("IGUI_ALifeRU_27a1c5e6c6f9d6")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_d16d6c16435409") or getText("IGUI_ALifeRU_d16d6c16435409")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_bd530438562c63") or getText("IGUI_ALifeRU_bd530438562c63")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_41714c1f39fc31") or getText("IGUI_ALifeRU_41714c1f39fc31")), go = "done", need = { taskDone = "kill_zeds" } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_3cb3930f350482") or getText("IGUI_ALifeRU_3cb3930f350482")), go = "yes", effect = { task = { id = "kill_zeds", count = 15, reward = "ammo_small" } } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c5cdd49eb29da5") or getText("IGUI_ALifeRU_c5cdd49eb29da5")), go = "bayo" } } },
        bayo = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4b85d36ef4c377") or getText("IGUI_ALifeRU_4b85d36ef4c377")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_3dd4dec8a9f46f") or getText("IGUI_ALifeRU_3dd4dec8a9f46f")), go = "yes", effect = { task = { id = "kill_zeds", count = 15, reward = "ammo_small" } } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_881a917bd6324f") or getText("IGUI_ALifeRU_881a917bd6324f")), go = "no" } } },
        yes = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a978affb8b5e99") or getText("IGUI_ALifeRU_a978affb8b5e99")) }, finish = { afterMs = 3000 } },
        done = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c07014c1bbb523") or getText("IGUI_ALifeRU_c07014c1bbb523")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_7dab05a0f0a5ac") or getText("IGUI_ALifeRU_7dab05a0f0a5ac")), go = "paid", effect = { reward = "ammo_small", rep = 3 } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_d2c937d085d4fe") or getText("IGUI_ALifeRU_d2c937d085d4fe")), effect = { negotiate = { skill = "charm", dc = 4, win = "win", lose = "lose" } } } } },
        paid = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_8e8f6e30d94ac7") or getText("IGUI_ALifeRU_8e8f6e30d94ac7")) }, finish = { afterMs = 3000, mood = "warm" } },
        win = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f6defb8cb02d36") or getText("IGUI_ALifeRU_f6defb8cb02d36")) }, effect = { reward = "ammo_small", give = { item = "Base.Bullets9mmBox", count = 1 }, rep = 2 }, finish = { afterMs = 3000 } },
        lose = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_8787a288432688") or getText("IGUI_ALifeRU_8787a288432688")) }, effect = { reward = "ammo_small" }, finish = { afterMs = 2500 } },
        no = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_1f7080dde2295a") or getText("IGUI_ALifeRU_1f7080dde2295a")) }, finish = { afterMs = 2000 } },
      },
    },
    {
      id = "military_d7_join_up", who = { blocs = { "military" } }, days = { 7, 30 },
      stance = { "friendly", "neutral" }, tab = "ask", weight = 1, once = false, cooldownHours = 48,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_2932ee8ba416ec") or getText("IGUI_ALifeRU_2932ee8ba416ec")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_1f13af95c1aac0") or getText("IGUI_ALifeRU_1f13af95c1aac0")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c7e3781adbe484") or getText("IGUI_ALifeRU_c7e3781adbe484")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_e3dea308ca42e8") or getText("IGUI_ALifeRU_e3dea308ca42e8")), go = "shoot" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ed478b2c61d3c9") or getText("IGUI_ALifeRU_ed478b2c61d3c9")), go = "vet", need = { profession = "veteran" } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_038529f658c802") or getText("IGUI_ALifeRU_038529f658c802")), go = "alone" } } },
        shoot = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_fd33f82e94b3f2") or getText("IGUI_ALifeRU_fd33f82e94b3f2")) }, finish = { afterMs = 3000 } },
        vet = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_993edc9ccb7a6e") or getText("IGUI_ALifeRU_993edc9ccb7a6e")) }, effect = { rep = 3, memory = "military_vet_known" }, finish = { afterMs = 3500, mood = "warm" } },
        alone = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_5c925063cb9664") or getText("IGUI_ALifeRU_5c925063cb9664")) }, effect = { rep = 2 }, finish = { afterMs = 3000, mood = "warm" } },
      },
    },
    {
      id = "military_d7_rotors_east", who = { blocs = { "military" } }, days = { 7, 30 },
      stance = { "friendly", "neutral" }, tab = "info", weight = 2, once = false, cooldownHours = 12,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_70463819ff3316") or getText("IGUI_ALifeRU_70463819ff3316")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4b52a27799ba7d") or getText("IGUI_ALifeRU_4b52a27799ba7d")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c4d9d7336a32ef") or getText("IGUI_ALifeRU_c4d9d7336a32ef")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_498ae62594efb5") or getText("IGUI_ALifeRU_498ae62594efb5")), go = "low" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_d21b426c17ad61") or getText("IGUI_ALifeRU_d21b426c17ad61")), go = "faint" } } },
        low = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_d34e022c28c2ee") or getText("IGUI_ALifeRU_d34e022c28c2ee")) }, next = "low2" },
        low2 = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4b2b4056843ad9") or getText("IGUI_ALifeRU_4b2b4056843ad9")) }, effect = { rep = 1 }, finish = { afterMs = 3000 } },
        faint = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f0d02f984fd7c9") or getText("IGUI_ALifeRU_f0d02f984fd7c9")) }, emote = "sigh", finish = { afterMs = 2500 } },
      },
    },
    {
      id = "military_d7_no_sleep", who = { blocs = { "military" } }, days = { 7, 30 },
      stance = { "friendly", "neutral" }, tab = "ask", weight = 2, once = false, cooldownHours = 24,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_801d86e31d0f8f") or getText("IGUI_ALifeRU_801d86e31d0f8f")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a22072c29f6805") or getText("IGUI_ALifeRU_a22072c29f6805")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_197bc1944cebf6") or getText("IGUI_ALifeRU_197bc1944cebf6")) }, next = "s2" },
        s2 = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b9b54877ffb0eb") or getText("IGUI_ALifeRU_b9b54877ffb0eb")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b044f28c4bbaa3") or getText("IGUI_ALifeRU_b044f28c4bbaa3")), go = "watch" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a1647e806e2167") or getText("IGUI_ALifeRU_a1647e806e2167")), go = "killed" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_979a311a4b7582") or getText("IGUI_ALifeRU_979a311a4b7582")), go = "bye" } } },
        watch = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_1cbd4d54102b62") or getText("IGUI_ALifeRU_1cbd4d54102b62")) }, emote = "smile", effect = { rep = 4 }, finish = { afterMs = 3500, mood = "warm" } },
        killed = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f8d2d7ce65ea75") or getText("IGUI_ALifeRU_f8d2d7ce65ea75")) }, finish = { afterMs = 3000 } },
        bye = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_cf10e43bf35fdb") or getText("IGUI_ALifeRU_cf10e43bf35fdb")) }, finish = { afterMs = 2500 } },
      },
    },
    {
      id = "military_d7_other_soldiers", who = { blocs = { "military" } }, days = { 7, 60 },
      stance = { "friendly", "neutral" }, tab = "ask", weight = 2, once = false, cooldownHours = 24, minRep = 5,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_47e4770340d929") or getText("IGUI_ALifeRU_47e4770340d929")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_da2f4ba2f4076b") or getText("IGUI_ALifeRU_da2f4ba2f4076b")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c67a77ab507e38") or getText("IGUI_ALifeRU_c67a77ab507e38")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_57e0767fad7f25") or getText("IGUI_ALifeRU_57e0767fad7f25")), go = "mark" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_0331250ab29588") or getText("IGUI_ALifeRU_0331250ab29588")), go = "friendly" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_19997ec74d94b3") or getText("IGUI_ALifeRU_19997ec74d94b3")), go = "bye" } } },
        mark = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f827a81a33d617") or getText("IGUI_ALifeRU_f827a81a33d617")) }, effect = { contact = "outpost", rep = 1 }, finish = { afterMs = 3000 } },
        friendly = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_e92c8943ed3d65") or getText("IGUI_ALifeRU_e92c8943ed3d65")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_91094a6c34de2d") or getText("IGUI_ALifeRU_91094a6c34de2d")), go = "mark" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c8c30230d86e78") or getText("IGUI_ALifeRU_c8c30230d86e78")), go = "bye" } } },
        bye = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_21c1de389750c0") or getText("IGUI_ALifeRU_21c1de389750c0")) }, finish = { afterMs = 2000 } },
      },
    },
    {
      id = "military_d7_order_share", who = { blocs = { "military" } }, days = { 7, 30 },
      stance = { "friendly", "neutral" }, tab = "order", weight = 1, once = false, cooldownHours = 48,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_d4aa7a0d6813dc") or getText("IGUI_ALifeRU_d4aa7a0d6813dc")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_2a5cbeebdb64a4") or getText("IGUI_ALifeRU_2a5cbeebdb64a4")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_df4218f63a1845") or getText("IGUI_ALifeRU_df4218f63a1845")) }, emote = "angry", choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_559175ae662ebd") or getText("IGUI_ALifeRU_559175ae662ebd")), go = "oath" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_7d4ea4e6cef632") or getText("IGUI_ALifeRU_7d4ea4e6cef632")), go = "kids" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f9cfac46a44f7e") or getText("IGUI_ALifeRU_f9cfac46a44f7e")), go = "bye" } } },
        oath = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_82ebf75e23a9b6") or getText("IGUI_ALifeRU_82ebf75e23a9b6")) }, finish = { afterMs = 3000, mood = "cold" } },
        kids = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_7da6212aef2f95") or getText("IGUI_ALifeRU_7da6212aef2f95")) }, emote = "sigh", effect = { give = { item = "Base.TinnedBeans", count = 2 }, rep = 2 }, finish = { afterMs = 3500 } },
        bye = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_322bb814946ccd") or getText("IGUI_ALifeRU_322bb814946ccd")) }, finish = { afterMs = 2000 } },
      },
    },
    {
      id = "military_d7_broadcast", who = { blocs = { "military" } }, days = { 7, 14 },
      stance = { "friendly", "neutral", "careful" }, tab = "ask", weight = 2, once = false, cooldownHours = 12,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c12f04374bb085") or getText("IGUI_ALifeRU_c12f04374bb085")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_5c63fb22442668") or getText("IGUI_ALifeRU_5c63fb22442668")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_fe196193a08a05") or getText("IGUI_ALifeRU_fe196193a08a05")) }, next = "s2" },
        s2 = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_8b3a388de0f5e8") or getText("IGUI_ALifeRU_8b3a388de0f5e8")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_7f1de48164dec5") or getText("IGUI_ALifeRU_7f1de48164dec5")), go = "worse" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c3cfb891b40022") or getText("IGUI_ALifeRU_c3cfb891b40022")), go = "reroute" } } },
        worse = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_5c481d5a2248aa") or getText("IGUI_ALifeRU_5c481d5a2248aa")) }, emote = "sigh", finish = { afterMs = 2500 } },
        reroute = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_20b8c42c391fb2") or getText("IGUI_ALifeRU_20b8c42c391fb2")) }, emote = "smile", effect = { rep = 1 }, finish = { afterMs = 3000 } },
      },
    },
    {
      id = "military_d7_sarge_holding", who = { blocs = { "military" }, professions = { "sergeant", "team leader", "leader" } }, days = { 7, 30 },
      stance = { "friendly", "neutral" }, tab = "ask", weight = 2, once = false, cooldownHours = 24,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_dfcf6df3b6927a") or getText("IGUI_ALifeRU_dfcf6df3b6927a")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_acba34bf5aee42") or getText("IGUI_ALifeRU_acba34bf5aee42")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_9e994b808c69b5") or getText("IGUI_ALifeRU_9e994b808c69b5")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4bebceda9ca50c") or getText("IGUI_ALifeRU_4bebceda9ca50c")), go = "truth" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_db5e4dbbd0b3d3") or getText("IGUI_ALifeRU_db5e4dbbd0b3d3")), go = "report" } } },
        truth = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_dacb6724557b45") or getText("IGUI_ALifeRU_dacb6724557b45")) }, next = "truth2" },
        truth2 = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ce0c44ec5ce13e") or getText("IGUI_ALifeRU_ce0c44ec5ce13e")) }, emote = "sigh", choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_2bceda100416ca") or getText("IGUI_ALifeRU_2bceda100416ca")), go = "alive" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_d0a2aeb7e8d667") or getText("IGUI_ALifeRU_d0a2aeb7e8d667")), go = "lied" } } },
        alive = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_92dda9d5e30699") or getText("IGUI_ALifeRU_92dda9d5e30699")) }, effect = { rep = 3 }, finish = { afterMs = 3500, mood = "warm" } },
        lied = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a48e382f13f842") or getText("IGUI_ALifeRU_a48e382f13f842")) }, finish = { afterMs = 3000 } },
        report = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c019c272f875b6") or getText("IGUI_ALifeRU_c019c272f875b6")) }, finish = { afterMs = 3500 } },
      },
    },
    {
      id = "military_d7_info_survivors", who = { blocs = { "military" } }, days = { 7, 30 },
      stance = { "friendly", "neutral" }, tab = "info", weight = 2, once = false, cooldownHours = 24,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_7f178c35218030") or getText("IGUI_ALifeRU_7f178c35218030")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_7c46e987d8afb8") or getText("IGUI_ALifeRU_7c46e987d8afb8")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_dc93e6178e1990") or getText("IGUI_ALifeRU_dc93e6178e1990")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a5450b90fbfab2") or getText("IGUI_ALifeRU_a5450b90fbfab2")), go = "family" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ad771bce435f1e") or getText("IGUI_ALifeRU_ad771bce435f1e")), go = "few" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_de96a3942e8a5b") or getText("IGUI_ALifeRU_de96a3942e8a5b")), go = "help" } } },
        family = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_dba6de0c844829") or getText("IGUI_ALifeRU_dba6de0c844829")) }, next = "family2" },
        family2 = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a6bfe1b23118a1") or getText("IGUI_ALifeRU_a6bfe1b23118a1")) }, effect = { rep = 1 }, finish = { afterMs = 3500 } },
        few = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_1a2cd4e167baf9") or getText("IGUI_ALifeRU_1a2cd4e167baf9")) }, finish = { afterMs = 3000 } },
        help = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_bbde7bc544ba4a") or getText("IGUI_ALifeRU_bbde7bc544ba4a")) }, emote = "angry", finish = { afterMs = 3000, mood = "cold" } },
      },
    },
    {
      id = "military_d14_deserter_was", who = { factions = { "alife_deserters" } }, days = { 14, 60 },
      stance = { "neutral", "careful" }, tab = "ask", weight = 3, once = false, cooldownHours = 12,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_d27a0b06f5fca3") or getText("IGUI_ALifeRU_d27a0b06f5fca3")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_0623b77c08ec43") or getText("IGUI_ALifeRU_0623b77c08ec43")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a0e533817ae2ac") or getText("IGUI_ALifeRU_a0e533817ae2ac")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_d24ff0756a5ede") or getText("IGUI_ALifeRU_d24ff0756a5ede")), go = "what" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_7b918800cbcf1c") or getText("IGUI_ALifeRU_7b918800cbcf1c")), go = "deserted" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_72dedb69c6c73c") or getText("IGUI_ALifeRU_72dedb69c6c73c")), go = "matter" } } },
        what = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_6cfea29734dca1") or getText("IGUI_ALifeRU_6cfea29734dca1")) }, finish = { afterMs = 3500 } },
        deserted = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_62ba6b5d02675d") or getText("IGUI_ALifeRU_62ba6b5d02675d")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_6620d9c6cf172c") or getText("IGUI_ALifeRU_6620d9c6cf172c")) }, emote = "angry", finish = { afterMs = 3000, mood = "cold" } },
        matter = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_271b09a23c45f7") or getText("IGUI_ALifeRU_271b09a23c45f7")) }, effect = { rep = 1 }, finish = { afterMs = 2500 } },
      },
    },
    {
      id = "military_d14_why_leave", who = { factions = { "alife_deserters" } }, days = { 14, 60 },
      stance = { "friendly", "neutral" }, tab = "ask", weight = 2, once = false, cooldownHours = 24, minRep = 5,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_2e86cddc0eb547") or getText("IGUI_ALifeRU_2e86cddc0eb547")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b6354237fa77b6") or getText("IGUI_ALifeRU_b6354237fa77b6")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a71a9ae9852ab0") or getText("IGUI_ALifeRU_a71a9ae9852ab0")) }, next = "s2" },
        s2 = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_8502769dfefc22") or getText("IGUI_ALifeRU_8502769dfefc22")) }, emote = "look_away", choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_3be78de9e872d8") or getText("IGUI_ALifeRU_3be78de9e872d8")), go = "human" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_3cb1ce065d60d0") or getText("IGUI_ALifeRU_3cb1ce065d60d0")), go = "them" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_66e6deb6c69359") or getText("IGUI_ALifeRU_66e6deb6c69359")), go = "squad" } } },
        human = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_886014d41dad00") or getText("IGUI_ALifeRU_886014d41dad00")) }, emote = "cry", effect = { rep = 4 }, finish = { afterMs = 3500, mood = "warm" } },
        them = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_936a083ba28c38") or getText("IGUI_ALifeRU_936a083ba28c38")) }, finish = { afterMs = 3500 } },
        squad = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_8b473dcd988dd0") or getText("IGUI_ALifeRU_8b473dcd988dd0")) }, finish = { afterMs = 3000, mood = "cold" } },
      },
    },
    {
      id = "military_d14_holding_why", who = { blocs = { "military" } }, days = { 14, 30 },
      stance = { "friendly", "neutral", "careful" }, tab = "ask", weight = 3, once = false, cooldownHours = 24,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_998ba017ab67e5") or getText("IGUI_ALifeRU_998ba017ab67e5")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_3f4e5a99ef7eee") or getText("IGUI_ALifeRU_3f4e5a99ef7eee")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_3275060c8cd25e") or getText("IGUI_ALifeRU_3275060c8cd25e")) }, next = "s2" },
        s2 = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_6aa8cd50904e8f") or getText("IGUI_ALifeRU_6aa8cd50904e8f")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4d314d13f61ad1") or getText("IGUI_ALifeRU_4d314d13f61ad1")), go = "base" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_1072b60d2b3984") or getText("IGUI_ALifeRU_1072b60d2b3984")), go = "orders" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_fdbddfe12c4c49") or getText("IGUI_ALifeRU_fdbddfe12c4c49")), go = "respect" } } },
        base = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_65d107051632a3") or getText("IGUI_ALifeRU_65d107051632a3")) }, finish = { afterMs = 3000 } },
        orders = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_048c0e78c52e53") or getText("IGUI_ALifeRU_048c0e78c52e53")) }, finish = { afterMs = 3000 } },
        respect = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_fda04016a2b003") or getText("IGUI_ALifeRU_fda04016a2b003")) }, effect = { rep = 1 }, finish = { afterMs = 2500 } },
      },
    },
    {
      id = "military_d14_deserter_toll", who = { factions = { "alife_deserters" } }, days = { 14, 9999 },
      stance = { "hostile", "careful" }, tab = "order", weight = 3, once = false, cooldownHours = 4,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_8544f3c2fc0ea3") or getText("IGUI_ALifeRU_8544f3c2fc0ea3")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ff263154696034") or getText("IGUI_ALifeRU_ff263154696034")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_d672e33332c9da") or getText("IGUI_ALifeRU_d672e33332c9da")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_acbf9b501582a2") or getText("IGUI_ALifeRU_acbf9b501582a2")), go = "pay", need = { item = "Base.TinnedBeans", count = 2 } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_26da7c7901b8ed") or getText("IGUI_ALifeRU_26da7c7901b8ed")), go = "shame" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_437e766ddcddac") or getText("IGUI_ALifeRU_437e766ddcddac")), go = "armed", need = { armed = true } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_93ad3dfb805044") or getText("IGUI_ALifeRU_93ad3dfb805044")), go = "around" } } },
        pay = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b4a5e0f599533a") or getText("IGUI_ALifeRU_b4a5e0f599533a")) }, effect = { take = { item = "Base.TinnedBeans", count = 2 }, rep = 1 }, finish = { afterMs = 3000 } },
        shame = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_d855048c95d406") or getText("IGUI_ALifeRU_d855048c95d406")) }, emote = "angry", choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_db6bada380dc23") or getText("IGUI_ALifeRU_db6bada380dc23")), go = "pay", need = { item = "Base.TinnedBeans", count = 2 } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_cde50d327bbad2") or getText("IGUI_ALifeRU_cde50d327bbad2")), go = "around" } } },
        armed = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ae7dfced387832") or getText("IGUI_ALifeRU_ae7dfced387832")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_3e7b094ef8a20b") or getText("IGUI_ALifeRU_3e7b094ef8a20b")) }, effect = { rep = -2 }, finish = { afterMs = 3000, mood = "cold" } },
        around = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_5f1c504e3c14c8") or getText("IGUI_ALifeRU_5f1c504e3c14c8")) }, finish = { afterMs = 2500 } },
      },
    },
    {
      id = "military_d14_deserter_guns", who = { factions = { "alife_deserters" } }, days = { 14, 9999 },
      stance = { "neutral", "careful" }, tab = "trade", weight = 2, once = false, cooldownHours = 24,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_bc3843c93f6bfd") or getText("IGUI_ALifeRU_bc3843c93f6bfd")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_83d937ded49143") or getText("IGUI_ALifeRU_83d937ded49143")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_6be334c3a88ef6") or getText("IGUI_ALifeRU_6be334c3a88ef6")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ea512d24d2520f") or getText("IGUI_ALifeRU_ea512d24d2520f")), go = "ammo", need = { item = "Base.TinnedBeans", count = 6 } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a1b4d5da72cbf0") or getText("IGUI_ALifeRU_a1b4d5da72cbf0")), go = "meds", need = { item = "Base.Antibiotics", count = 1 } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_16d070d8d777b0") or getText("IGUI_ALifeRU_16d070d8d777b0")), go = "look" } } },
        ammo = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_7a638c3308cc1f") or getText("IGUI_ALifeRU_7a638c3308cc1f")) }, effect = { take = { item = "Base.TinnedBeans", count = 6 }, give = { item = "Base.Bullets9mmBox", count = 1 }, rep = 1 }, finish = { afterMs = 3000 } },
        meds = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_bd4fddc3b88285") or getText("IGUI_ALifeRU_bd4fddc3b88285")) }, effect = { take = { item = "Base.Antibiotics", count = 1 }, give = { item = "Base.Bullets9mmBox", count = 2 }, rep = 2 }, finish = { afterMs = 3000, mood = "warm" } },
        look = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_26a282d25cbc95") or getText("IGUI_ALifeRU_26a282d25cbc95")) }, finish = { afterMs = 2500 } },
      },
    },
    {
      id = "military_d14_holdout_rules", who = { blocs = { "military" } }, days = { 14, 60 },
      stance = { "neutral", "careful" }, tab = "ask", weight = 2, once = false, cooldownHours = 24,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_10cc0c4733f688") or getText("IGUI_ALifeRU_10cc0c4733f688")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4b51973ccde6e8") or getText("IGUI_ALifeRU_4b51973ccde6e8")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_3480736a90a031") or getText("IGUI_ALifeRU_3480736a90a031")) }, next = "s2" },
        s2 = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_14ea781602ba30") or getText("IGUI_ALifeRU_14ea781602ba30")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_dc6b198d7c05f8") or getText("IGUI_ALifeRU_dc6b198d7c05f8")), go = "breaking" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_9fc0ad7af3cd2c") or getText("IGUI_ALifeRU_9fc0ad7af3cd2c")), go = "fair" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_8d085abfe9ced8") or getText("IGUI_ALifeRU_8d085abfe9ced8")), go = "who" } } },
        breaking = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_6850b8c66a9cc2") or getText("IGUI_ALifeRU_6850b8c66a9cc2")) }, finish = { afterMs = 3000 } },
        fair = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b5b355aad59594") or getText("IGUI_ALifeRU_b5b355aad59594")) }, effect = { rep = 1 }, finish = { afterMs = 2500 } },
        who = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f57f79bc4b6524") or getText("IGUI_ALifeRU_f57f79bc4b6524")) }, finish = { afterMs = 3000 } },
      },
    },
    {
      id = "military_d14_task_ammo_coords", who = { blocs = { "military" } }, days = { 14, 60 },
      stance = { "friendly", "neutral" }, tab = "task", weight = 2, once = false, cooldownHours = 48,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_d5fb4728fc15a5") or getText("IGUI_ALifeRU_d5fb4728fc15a5")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_19f268c787c493") or getText("IGUI_ALifeRU_19f268c787c493")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_fb76ab98cbddf6") or getText("IGUI_ALifeRU_fb76ab98cbddf6")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4a52c574352279") or getText("IGUI_ALifeRU_4a52c574352279")), go = "done", need = { taskDone = "fetch_item" } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_7b70d4a9a1ccce") or getText("IGUI_ALifeRU_7b70d4a9a1ccce")), go = "ask" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_e2a4d4fc3cbcb8") or getText("IGUI_ALifeRU_e2a4d4fc3cbcb8")), go = "what" } } },
        what = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_2fe9b8c621de6e") or getText("IGUI_ALifeRU_2fe9b8c621de6e")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_55b334ac00bce7") or getText("IGUI_ALifeRU_55b334ac00bce7")), go = "ask" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f941a463d53800") or getText("IGUI_ALifeRU_f941a463d53800")), go = "no" } } },
        ask = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c1464b5585d223") or getText("IGUI_ALifeRU_c1464b5585d223")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_d9f957ae20f469") or getText("IGUI_ALifeRU_d9f957ae20f469")), go = "yes", effect = { task = { id = "fetch_item", item = "Base.556Box", count = 2, reward = "outpost_coords" } } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4a18772e54adc8") or getText("IGUI_ALifeRU_4a18772e54adc8")), go = "no" } } },
        yes = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c2413e9bce6f62") or getText("IGUI_ALifeRU_c2413e9bce6f62")) }, finish = { afterMs = 2500 } },
        done = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_3aa96a03534eff") or getText("IGUI_ALifeRU_3aa96a03534eff")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b4b4f24abac145") or getText("IGUI_ALifeRU_b4b4f24abac145")), go = "paid", effect = { reward = "outpost_coords", rep = 3, factionRep = 1 } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_5c926af30dc516") or getText("IGUI_ALifeRU_5c926af30dc516")), effect = { negotiate = { skill = "charm", dc = 5, win = "win", lose = "lose" } } } } },
        paid = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_6cc14f25bda07c") or getText("IGUI_ALifeRU_6cc14f25bda07c")) }, finish = { afterMs = 3000 } },
        win = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_8ab8c4ba7542f4") or getText("IGUI_ALifeRU_8ab8c4ba7542f4")) }, effect = { reward = "outpost_coords", give = { item = "Base.Bullets9mmBox", count = 1 }, rep = 2 }, finish = { afterMs = 3000 } },
        lose = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_e149a6a76b21f8") or getText("IGUI_ALifeRU_e149a6a76b21f8")) }, effect = { reward = "outpost_coords" }, finish = { afterMs = 2500 } },
        no = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_8992703bbb90ea") or getText("IGUI_ALifeRU_8992703bbb90ea")) }, finish = { afterMs = 2000 } },
      },
    },
    {
      id = "military_d14_task_find_deserter", who = { blocs = { "military" }, professions = { "sergeant", "team leader", "leader" } }, days = { 14, 60 },
      stance = { "friendly", "neutral" }, tab = "task", weight = 2, once = false, cooldownHours = 48,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_eee88a7681204e") or getText("IGUI_ALifeRU_eee88a7681204e")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f6ab417ede8c00") or getText("IGUI_ALifeRU_f6ab417ede8c00")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_10e8b8d554b4c4") or getText("IGUI_ALifeRU_10e8b8d554b4c4")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f0f145ede78e05") or getText("IGUI_ALifeRU_f0f145ede78e05")), go = "done", need = { taskDone = "find_person" } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_01abdb74a9ca18") or getText("IGUI_ALifeRU_01abdb74a9ca18")), go = "ask" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_46af9e76195dcd") or getText("IGUI_ALifeRU_46af9e76195dcd")), go = "let" } } },
        let = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b6e8afc98ecec4") or getText("IGUI_ALifeRU_b6e8afc98ecec4")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_0220490ba9fbdd") or getText("IGUI_ALifeRU_0220490ba9fbdd")), go = "ask" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_e35eeb278a8b22") or getText("IGUI_ALifeRU_e35eeb278a8b22")), go = "no" } } },
        ask = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_3d62c8e4dde2bc") or getText("IGUI_ALifeRU_3d62c8e4dde2bc")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a8040a969a4bf6") or getText("IGUI_ALifeRU_a8040a969a4bf6")), go = "yes", effect = { task = { id = "find_person", reward = "ammo_small" } } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f94858b1332203") or getText("IGUI_ALifeRU_f94858b1332203")), go = "no" } } },
        yes = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_da7ad0f2042c50") or getText("IGUI_ALifeRU_da7ad0f2042c50")) }, finish = { afterMs = 3500, mood = "warm" } },
        done = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_0a771b09fdabef") or getText("IGUI_ALifeRU_0a771b09fdabef")) }, emote = "sigh", next = "done2" },
        done2 = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ca9d440250dd37") or getText("IGUI_ALifeRU_ca9d440250dd37")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_e2fad37e00b3da") or getText("IGUI_ALifeRU_e2fad37e00b3da")), go = "paid", effect = { reward = "ammo_small", rep = 4 } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f03d07b84e37f2") or getText("IGUI_ALifeRU_f03d07b84e37f2")), effect = { negotiate = { skill = "charm", dc = 5, win = "win", lose = "lose" } } } } },
        paid = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_55122d0c7a0bfd") or getText("IGUI_ALifeRU_55122d0c7a0bfd")) }, finish = { afterMs = 3000, mood = "warm" } },
        win = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_1e8d6b3e0b8d1d") or getText("IGUI_ALifeRU_1e8d6b3e0b8d1d")) }, effect = { reward = "pistol_m9", rep = 2 }, finish = { afterMs = 3500 } },
        lose = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_94f594a2b1bb42") or getText("IGUI_ALifeRU_94f594a2b1bb42")) }, effect = { reward = "ammo_small" }, finish = { afterMs = 3000, mood = "cold" } },
        no = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_83ace7070de0fd") or getText("IGUI_ALifeRU_83ace7070de0fd")) }, finish = { afterMs = 2000 } },
      },
    },
    {
      id = "military_d14_task_escort", who = { blocs = { "military" } }, days = { 14, 60 },
      stance = { "friendly", "neutral" }, tab = "task", weight = 2, once = false, cooldownHours = 48,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_40abb2c036569b") or getText("IGUI_ALifeRU_40abb2c036569b")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_41db60ab602f2b") or getText("IGUI_ALifeRU_41db60ab602f2b")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_20088d24d9cb71") or getText("IGUI_ALifeRU_20088d24d9cb71")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c044ea9e990afe") or getText("IGUI_ALifeRU_c044ea9e990afe")), go = "done", need = { taskDone = "escort_short" } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_dde2aeb0d04c55") or getText("IGUI_ALifeRU_dde2aeb0d04c55")), go = "yes", effect = { task = { id = "escort_short", reward = "food_small" } } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c39bce2bb7bf9a") or getText("IGUI_ALifeRU_c39bce2bb7bf9a")), go = "what" } } },
        what = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_8467d87dd54ddc") or getText("IGUI_ALifeRU_8467d87dd54ddc")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_1dca9b8d3d9f3f") or getText("IGUI_ALifeRU_1dca9b8d3d9f3f")), go = "yes", effect = { task = { id = "escort_short", reward = "food_small" } } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_93e66e3f13b174") or getText("IGUI_ALifeRU_93e66e3f13b174")), go = "no" } } },
        yes = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_93075d721872c6") or getText("IGUI_ALifeRU_93075d721872c6")) }, finish = { afterMs = 2500 } },
        done = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_e79b562c438070") or getText("IGUI_ALifeRU_e79b562c438070")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_45a25cb08ba862") or getText("IGUI_ALifeRU_45a25cb08ba862")), go = "paid", effect = { reward = "food_small", rep = 3 } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_06ede5979d93a6") or getText("IGUI_ALifeRU_06ede5979d93a6")), effect = { negotiate = { skill = "charm", dc = 3, win = "win", lose = "lose" } } } } },
        paid = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_593c060d96585a") or getText("IGUI_ALifeRU_593c060d96585a")) }, finish = { afterMs = 2500, mood = "warm" } },
        win = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_86826a0096035b") or getText("IGUI_ALifeRU_86826a0096035b")) }, effect = { reward = "food_small", give = { item = "Base.Bullets9mmBox", count = 1 }, rep = 2 }, finish = { afterMs = 3000 } },
        lose = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4365f87a8755f8") or getText("IGUI_ALifeRU_4365f87a8755f8")) }, effect = { reward = "food_small" }, finish = { afterMs = 2500 } },
        no = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_5dedf9f3ab3ae1") or getText("IGUI_ALifeRU_5dedf9f3ab3ae1")) }, finish = { afterMs = 2000 } },
      },
    },
    {
      id = "military_d14_info_deserters_road", who = { blocs = { "military" } }, days = { 14, 60 },
      stance = { "friendly", "neutral" }, tab = "info", weight = 2, once = false, cooldownHours = 24,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_8e6301b36275af") or getText("IGUI_ALifeRU_8e6301b36275af")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_fabc12cb6d697c") or getText("IGUI_ALifeRU_fabc12cb6d697c")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_6de28952f007d3") or getText("IGUI_ALifeRU_6de28952f007d3")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_dd49aaa13d3d02") or getText("IGUI_ALifeRU_dd49aaa13d3d02")), go = "ours" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_812dd992e822af") or getText("IGUI_ALifeRU_812dd992e822af")), go = "toll" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_59187bfc1cbcdd") or getText("IGUI_ALifeRU_59187bfc1cbcdd")), go = "okay" } } },
        ours = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4f2e048dc7a79f") or getText("IGUI_ALifeRU_4f2e048dc7a79f")) }, emote = "angry", effect = { rep = 2, factionRep = 1 }, finish = { afterMs = 3000 } },
        toll = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_5b88d2d12f1fe5") or getText("IGUI_ALifeRU_5b88d2d12f1fe5")) }, emote = "sigh", effect = { rep = 1 }, finish = { afterMs = 3000 } },
        okay = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_fe7e1d2fd2561c") or getText("IGUI_ALifeRU_fe7e1d2fd2561c")) }, finish = { afterMs = 2500 } },
      },
    },
    {
      id = "military_d14_order_drop_deserter", who = { factions = { "alife_deserters" } }, days = { 14, 9999 },
      stance = { "hostile", "careful" }, tab = "order", weight = 2, once = false, cooldownHours = 4,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_0ea057b62d8641") or getText("IGUI_ALifeRU_0ea057b62d8641")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_d4d08d59b7ac8b") or getText("IGUI_ALifeRU_d4d08d59b7ac8b")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4a4cf51aed0cb6") or getText("IGUI_ALifeRU_4a4cf51aed0cb6")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_e581e0d8c4152d") or getText("IGUI_ALifeRU_e581e0d8c4152d")), go = "fire", need = { armed = true } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_0356b88fb533cd") or getText("IGUI_ALifeRU_0356b88fb533cd")), go = "calm", need = { armed = true } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_2b01d571085f85") or getText("IGUI_ALifeRU_2b01d571085f85")), go = "leave" } } },
        fire = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_479f4384d11ccf") or getText("IGUI_ALifeRU_479f4384d11ccf")) }, emote = "scared", effect = { surrender = true, rep = -3 }, finish = { afterMs = 3000, mood = "scared" } },
        calm = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a21b0a1184d06b") or getText("IGUI_ALifeRU_a21b0a1184d06b")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_639137d888cfaa") or getText("IGUI_ALifeRU_639137d888cfaa")), go = "go" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_bc3e40ad6fc411") or getText("IGUI_ALifeRU_bc3e40ad6fc411")), go = "fire" } } },
        go = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_acbd4fdb446d48") or getText("IGUI_ALifeRU_acbd4fdb446d48")) }, effect = { flee = true, rep = 3 }, finish = { afterMs = 3000 } },
        leave = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_695a4f6008c55f") or getText("IGUI_ALifeRU_695a4f6008c55f")) }, finish = { afterMs = 2000, mood = "cold" } },
      },
    },
    {
      id = "military_d14_command_back", who = { blocs = { "military" } }, days = { 14, 60 },
      stance = { "friendly", "neutral" }, tab = "ask", weight = 2, once = false, cooldownHours = 24,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b06c774727fdeb") or getText("IGUI_ALifeRU_b06c774727fdeb")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b2fe3f33d07dee") or getText("IGUI_ALifeRU_b2fe3f33d07dee")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_2fe932d936cbf7") or getText("IGUI_ALifeRU_2fe932d936cbf7")) }, next = "s2" },
        s2 = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_27a1407d320eab") or getText("IGUI_ALifeRU_27a1407d320eab")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_d708bde6fa20f6") or getText("IGUI_ALifeRU_d708bde6fa20f6")), go = "reason" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_38506ce9848eeb") or getText("IGUI_ALifeRU_38506ce9848eeb")), go = "no" } } },
        reason = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_8e32093947e2ee") or getText("IGUI_ALifeRU_8e32093947e2ee")) }, emote = "angry", finish = { afterMs = 3500 } },
        no = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b70565e446ddf4") or getText("IGUI_ALifeRU_b70565e446ddf4")) }, emote = "sigh", finish = { afterMs = 3000 } },
      },
    },
    {
      id = "military_d14_uniform", who = { blocs = { "military" } }, days = { 14, 60 },
      stance = { "friendly", "neutral" }, tab = "ask", weight = 1, once = false, cooldownHours = 48,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_2081dce82e782d") or getText("IGUI_ALifeRU_2081dce82e782d")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_802f608e48fdf7") or getText("IGUI_ALifeRU_802f608e48fdf7")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_06c72797bfd3b3") or getText("IGUI_ALifeRU_06c72797bfd3b3")) }, next = "s2" },
        s2 = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_8cce6800fd326b") or getText("IGUI_ALifeRU_8cce6800fd326b")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_27a7e7f7bc9dc5") or getText("IGUI_ALifeRU_27a7e7f7bc9dc5")), go = "shoot" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_97782561854c30") or getText("IGUI_ALifeRU_97782561854c30")), go = "sense" } } },
        shoot = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_84cf71169ef997") or getText("IGUI_ALifeRU_84cf71169ef997")) }, finish = { afterMs = 3000 } },
        sense = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_d409097b568e0e") or getText("IGUI_ALifeRU_d409097b568e0e")) }, emote = "smile", finish = { afterMs = 2500 } },
      },
    },
    {
      id = "military_d14_ammo_low", who = { blocs = { "military" } }, days = { 14, 60 },
      stance = { "friendly", "neutral" }, tab = "ask", weight = 2, once = false, cooldownHours = 24,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ab1090755bf683") or getText("IGUI_ALifeRU_ab1090755bf683")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_7b660b629f413e") or getText("IGUI_ALifeRU_7b660b629f413e")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_388ad154b0d38b") or getText("IGUI_ALifeRU_388ad154b0d38b")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_428377e44fc18d") or getText("IGUI_ALifeRU_428377e44fc18d")), go = "few" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_fd426fa0793ad6") or getText("IGUI_ALifeRU_fd426fa0793ad6")), go = "helped", need = { rep = 20 } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_6de5907a5d4a1c") or getText("IGUI_ALifeRU_6de5907a5d4a1c")), go = "trade" } } },
        few = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_0ede1b0e6cf927") or getText("IGUI_ALifeRU_0ede1b0e6cf927")) }, effect = { give = { item = "Base.Bullets9mmBox", count = 1 }, rep = -1 }, finish = { afterMs = 3000 } },
        helped = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ba7ebe9baa86bb") or getText("IGUI_ALifeRU_ba7ebe9baa86bb")) }, effect = { give = { item = "Base.Bullets9mmBox", count = 2 } }, finish = { afterMs = 3000, mood = "warm" } },
        trade = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_76c93ae44a4483") or getText("IGUI_ALifeRU_76c93ae44a4483")) }, finish = { afterMs = 2500 } },
      },
    },
    {
      id = "military_d14_task_perimeter", who = { blocs = { "military" } }, days = { 14, 60 },
      stance = { "friendly", "neutral" }, tab = "task", weight = 2, once = false, cooldownHours = 24,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ea6d83d3f3c847") or getText("IGUI_ALifeRU_ea6d83d3f3c847")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_6c6ceb001aef83") or getText("IGUI_ALifeRU_6c6ceb001aef83")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_bf30c2f873aed1") or getText("IGUI_ALifeRU_bf30c2f873aed1")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_6e120e5d90188d") or getText("IGUI_ALifeRU_6e120e5d90188d")), go = "done", need = { taskDone = "kill_zeds" } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_742be41c963388") or getText("IGUI_ALifeRU_742be41c963388")), go = "yes", effect = { task = { id = "kill_zeds", count = 20, reward = "ammo_small" } } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_016a491e5238d6") or getText("IGUI_ALifeRU_016a491e5238d6")), go = "no" } } },
        yes = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_619e4e8c7f7576") or getText("IGUI_ALifeRU_619e4e8c7f7576")) }, finish = { afterMs = 3000 } },
        done = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_72258afc24796c") or getText("IGUI_ALifeRU_72258afc24796c")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_d84c12e5bf706c") or getText("IGUI_ALifeRU_d84c12e5bf706c")), go = "paid", effect = { reward = "ammo_small", rep = 3 } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_cade8c177bd928") or getText("IGUI_ALifeRU_cade8c177bd928")), effect = { negotiate = { skill = "charm", dc = 5, win = "win", lose = "lose" } } } } },
        paid = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_3c0b7fd456c7b4") or getText("IGUI_ALifeRU_3c0b7fd456c7b4")) }, finish = { afterMs = 3000 } },
        win = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4f2656b5a1f0c2") or getText("IGUI_ALifeRU_4f2656b5a1f0c2")) }, effect = { reward = "pistol_m9", rep = 2 }, finish = { afterMs = 3000 } },
        lose = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_db389aeba1d602") or getText("IGUI_ALifeRU_db389aeba1d602")) }, effect = { reward = "ammo_small" }, finish = { afterMs = 2500 } },
        no = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_0186a1f6c35fa0") or getText("IGUI_ALifeRU_0186a1f6c35fa0")) }, finish = { afterMs = 2000 } },
      },
    },
    {
      id = "military_d14_task_fever", who = { blocs = { "military" } }, days = { 14, 60 },
      stance = { "friendly" }, tab = "task", weight = 2, once = false, cooldownHours = 48,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_532e59183ed6d6") or getText("IGUI_ALifeRU_532e59183ed6d6")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a42f5413274040") or getText("IGUI_ALifeRU_a42f5413274040")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_89e9bc9217b7ca") or getText("IGUI_ALifeRU_89e9bc9217b7ca")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_3689d5e4427c28") or getText("IGUI_ALifeRU_3689d5e4427c28")), go = "done", need = { taskDone = "medicine" } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_651ac2444d7065") or getText("IGUI_ALifeRU_651ac2444d7065")), go = "yes", effect = { task = { id = "medicine", reward = "ammo_small" } } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_e08e9e51720fc7") or getText("IGUI_ALifeRU_e08e9e51720fc7")), go = "sure" } } },
        sure = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_d7412b0bd5b54f") or getText("IGUI_ALifeRU_d7412b0bd5b54f")) }, emote = "angry", choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4b52822fc88353") or getText("IGUI_ALifeRU_4b52822fc88353")), go = "yes", effect = { task = { id = "medicine", reward = "ammo_small" } } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4797bcb8165e04") or getText("IGUI_ALifeRU_4797bcb8165e04")), go = "no" } } },
        yes = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_dbabb6343d263d") or getText("IGUI_ALifeRU_dbabb6343d263d")) }, finish = { afterMs = 3000, mood = "warm" } },
        done = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_95ecc642e807c2") or getText("IGUI_ALifeRU_95ecc642e807c2")) }, emote = "cry", choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_8597d3436ff923") or getText("IGUI_ALifeRU_8597d3436ff923")), go = "paid", effect = { reward = "ammo_small", rep = 6 } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_0d153d9ad32719") or getText("IGUI_ALifeRU_0d153d9ad32719")), effect = { negotiate = { skill = "charm", dc = 4, win = "win", lose = "lose" } } } } },
        paid = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_8e62a71584b30a") or getText("IGUI_ALifeRU_8e62a71584b30a")) }, finish = { afterMs = 3500, mood = "warm" } },
        win = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_55a58c724ddbec") or getText("IGUI_ALifeRU_55a58c724ddbec")) }, effect = { reward = "pistol_1911", rep = 3 }, finish = { afterMs = 3000 } },
        lose = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_21acafe34f9bc0") or getText("IGUI_ALifeRU_21acafe34f9bc0")) }, effect = { reward = "ammo_small" }, finish = { afterMs = 3000 } },
        no = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_773934be056161") or getText("IGUI_ALifeRU_773934be056161")) }, finish = { afterMs = 2500, mood = "cold" } },
      },
    },
    {
      id = "military_d14_cordon_down", who = { factions = { "alife_cordon" } }, days = { 14, 60 },
      stance = { "careful", "neutral" }, tab = "info", weight = 2, once = false, cooldownHours = 24,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_fca3cfbb233f73") or getText("IGUI_ALifeRU_fca3cfbb233f73")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a9ac6ab22d264b") or getText("IGUI_ALifeRU_a9ac6ab22d264b")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_0675634448022c") or getText("IGUI_ALifeRU_0675634448022c")) }, next = "s2" },
        s2 = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f7f95a4c179b4b") or getText("IGUI_ALifeRU_f7f95a4c179b4b")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_3a646cb3db32ec") or getText("IGUI_ALifeRU_3a646cb3db32ec")), go = "point" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ada1451ba90bc0") or getText("IGUI_ALifeRU_ada1451ba90bc0")), go = "come" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_6d4344e6beaf0a") or getText("IGUI_ALifeRU_6d4344e6beaf0a")), go = "respect" } } },
        point = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_e48c4a81731813") or getText("IGUI_ALifeRU_e48c4a81731813")) }, finish = { afterMs = 3500 } },
        come = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_d28ddb95d564f3") or getText("IGUI_ALifeRU_d28ddb95d564f3")) }, emote = "look_away", effect = { rep = 2 }, finish = { afterMs = 3000 } },
        respect = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_16d94b42bb9b4f") or getText("IGUI_ALifeRU_16d94b42bb9b4f")) }, effect = { rep = 2 }, finish = { afterMs = 3000, mood = "warm" } },
      },
    },
    {
      id = "military_d14_recruit", who = { factions = { "alife_guard_remnants" } }, days = { 14, 60 },
      stance = { "friendly", "neutral" }, tab = "ask", weight = 2, once = false, cooldownHours = 48,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_548ad741ddf0eb") or getText("IGUI_ALifeRU_548ad741ddf0eb")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_3f5455c27b6be1") or getText("IGUI_ALifeRU_3f5455c27b6be1")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_86162654bbef6b") or getText("IGUI_ALifeRU_86162654bbef6b")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4b21aecf54ddf4") or getText("IGUI_ALifeRU_4b21aecf54ddf4")), go = "both" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_cb79b864013ff0") or getText("IGUI_ALifeRU_cb79b864013ff0")), go = "what" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_5f715c8be3d428") or getText("IGUI_ALifeRU_5f715c8be3d428")), go = "asking" } } },
        both = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_66f3ee1511432b") or getText("IGUI_ALifeRU_66f3ee1511432b")) }, effect = { contact = "outpost", rep = 2 }, finish = { afterMs = 3500 } },
        what = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ad3e4b39b8026e") or getText("IGUI_ALifeRU_ad3e4b39b8026e")) }, finish = { afterMs = 3500 } },
        asking = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_5bf9809e1ba1a5") or getText("IGUI_ALifeRU_5bf9809e1ba1a5")) }, finish = { afterMs = 2500 } },
      },
    },
    {
      id = "military_d14_vet_served", who = { blocs = { "military" } }, days = { 14, 60 },
      stance = { "friendly", "neutral", "careful" }, tab = "ask", weight = 2, once = false, cooldownHours = 48,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_466680ecf497ac") or getText("IGUI_ALifeRU_466680ecf497ac")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_8979c46f080ecc") or getText("IGUI_ALifeRU_8979c46f080ecc")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_d2880da2ead37e") or getText("IGUI_ALifeRU_d2880da2ead37e")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_15309b9ff7a355") or getText("IGUI_ALifeRU_15309b9ff7a355")), go = "real", need = { profession = "veteran" } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_7fa373aa1b4b78") or getText("IGUI_ALifeRU_7fa373aa1b4b78")), go = "fake" } } },
        real = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_e7df5e6dd929ca") or getText("IGUI_ALifeRU_e7df5e6dd929ca")) }, emote = "laugh", next = "real2" },
        real2 = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_5f6f1956c1909c") or getText("IGUI_ALifeRU_5f6f1956c1909c")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4b97024584c07d") or getText("IGUI_ALifeRU_4b97024584c07d")), go = "job" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ef3af5087202b7") or getText("IGUI_ALifeRU_ef3af5087202b7")), go = "owe" } } },
        job = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a802e4efee13b9") or getText("IGUI_ALifeRU_a802e4efee13b9")) }, effect = { rep = 5, factionRep = 1, memory = "military_vet_known" }, finish = { afterMs = 3000, mood = "warm" } },
        owe = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_d8c192e837144c") or getText("IGUI_ALifeRU_d8c192e837144c")) }, effect = { rep = 3, memory = "military_vet_known" }, finish = { afterMs = 3000, mood = "warm" } },
        fake = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4a308281ac88e5") or getText("IGUI_ALifeRU_4a308281ac88e5")) }, emote = "laugh", effect = { rep = -1 }, finish = { afterMs = 2500 } },
      },
    },
    {
      id = "military_d14_heli_dawn", who = { blocs = { "military" } }, days = { 14, 60 },
      stance = { "friendly", "neutral" }, tab = "info", weight = 2, once = false, cooldownHours = 24,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_0bd51f6c87c1d6") or getText("IGUI_ALifeRU_0bd51f6c87c1d6")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4deb901ee94508") or getText("IGUI_ALifeRU_4deb901ee94508")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_19fa4ab7d22819") or getText("IGUI_ALifeRU_19fa4ab7d22819")) }, next = "s2" },
        s2 = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_8357dbae8eae4f") or getText("IGUI_ALifeRU_8357dbae8eae4f")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4eca34b1cfed2a") or getText("IGUI_ALifeRU_4eca34b1cfed2a")), go = "know" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_903d3fcec79682") or getText("IGUI_ALifeRU_903d3fcec79682")), go = "next" } } },
        know = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4abeca32b42025") or getText("IGUI_ALifeRU_4abeca32b42025")) }, emote = "angry", finish = { afterMs = 3500 } },
        next = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_44788be0d9ee25") or getText("IGUI_ALifeRU_44788be0d9ee25")) }, emote = "shrug", finish = { afterMs = 2500 } },
      },
    },
    {
      id = "military_d14_order_lower_easy", who = { factions = { "alife_deserters" } }, days = { 14, 9999 },
      stance = { "careful", "neutral" }, tab = "order", weight = 2, once = false, cooldownHours = 4,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_0e223f76e3e09a") or getText("IGUI_ALifeRU_0e223f76e3e09a")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_48cbb9cf3d13c4") or getText("IGUI_ALifeRU_48cbb9cf3d13c4")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_24e21c02d8f281") or getText("IGUI_ALifeRU_24e21c02d8f281")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_9a0dc18a8de70c") or getText("IGUI_ALifeRU_9a0dc18a8de70c")), go = "pass" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_5ae0aa07300d74") or getText("IGUI_ALifeRU_5ae0aa07300d74")), go = "supplies" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_3d5f54cddd09fa") or getText("IGUI_ALifeRU_3d5f54cddd09fa")), go = "hunt" } } },
        pass = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a9676941494535") or getText("IGUI_ALifeRU_a9676941494535")) }, finish = { afterMs = 2500 } },
        supplies = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_5fc373a2df789d") or getText("IGUI_ALifeRU_5fc373a2df789d")) }, finish = { afterMs = 2500, mood = "cold" } },
        hunt = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_620e8ebb6bb0d6") or getText("IGUI_ALifeRU_620e8ebb6bb0d6")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_54251873f249e3") or getText("IGUI_ALifeRU_54251873f249e3")) }, next = "hunt2" },
        hunt2 = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_8726624701e61a") or getText("IGUI_ALifeRU_8726624701e61a")) }, effect = { rep = 2 }, finish = { afterMs = 3500 } },
      },
    },
    {
      id = "military_d14_trade_meds", who = { blocs = { "military" } }, days = { 14, 60 },
      stance = { "friendly", "neutral" }, tab = "trade", weight = 2, once = false, cooldownHours = 24,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_cbea90038fe5f2") or getText("IGUI_ALifeRU_cbea90038fe5f2")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4f4cb8eb7e64b5") or getText("IGUI_ALifeRU_4f4cb8eb7e64b5")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_30647dbe1cb464") or getText("IGUI_ALifeRU_30647dbe1cb464")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c85585b2b8be3d") or getText("IGUI_ALifeRU_c85585b2b8be3d")), go = "pills", need = { item = "Base.Pills", count = 1 } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_6ac9a9d4f0fb3e") or getText("IGUI_ALifeRU_6ac9a9d4f0fb3e")), go = "dis", need = { item = "Base.Disinfectant", count = 1 } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b5c95426bdc48d") or getText("IGUI_ALifeRU_b5c95426bdc48d")), go = "none" } } },
        pills = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_33a68a2194d825") or getText("IGUI_ALifeRU_33a68a2194d825")) }, effect = { take = { item = "Base.Pills", count = 1 }, give = { item = "Base.Bullets9mmBox", count = 1 }, rep = 2 }, finish = { afterMs = 2500 } },
        dis = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_d24e8127866fb7") or getText("IGUI_ALifeRU_d24e8127866fb7")) }, effect = { take = { item = "Base.Disinfectant", count = 1 }, give = { item = "Base.TinnedBeans", count = 2 }, rep = 1 }, finish = { afterMs = 2500 } },
        none = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_e4f282e984f3a6") or getText("IGUI_ALifeRU_e4f282e984f3a6")) }, finish = { afterMs = 2000 } },
      },
    },
    {
      id = "military_d14_password", who = { blocs = { "military" } }, days = { 14, 9999 },
      stance = { "careful" }, tab = "ask", weight = 2, once = false, cooldownHours = 4,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_dabc393ed56863") or getText("IGUI_ALifeRU_dabc393ed56863")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_7259e48680268e") or getText("IGUI_ALifeRU_7259e48680268e")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_93283f7b3a89fb") or getText("IGUI_ALifeRU_93283f7b3a89fb")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_5c1c4907432f79") or getText("IGUI_ALifeRU_5c1c4907432f79")), go = "nopass" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_add59185f380e9") or getText("IGUI_ALifeRU_add59185f380e9")), go = "known", need = { flag = "military_vet_known" } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_1ea97173d1feb0") or getText("IGUI_ALifeRU_1ea97173d1feb0")), go = "known", need = { flag = "military_medic_friend" } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_2183e1824853e5") or getText("IGUI_ALifeRU_2183e1824853e5")), go = "guess" } } },
        nopass = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_25b8c563f3429e") or getText("IGUI_ALifeRU_25b8c563f3429e")) }, effect = { rep = 1 }, finish = { afterMs = 3000 } },
        known = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_89819c3884c682") or getText("IGUI_ALifeRU_89819c3884c682")) }, effect = { rep = 1 }, finish = { afterMs = 3000, mood = "warm" } },
        guess = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_29cecda431824a") or getText("IGUI_ALifeRU_29cecda431824a")) }, finish = { afterMs = 2500 } },
      },
    },
    {
      id = "military_d14_coin_flip", who = { blocs = { "military" } }, days = { 14, 60 },
      stance = { "friendly", "neutral" }, tab = "ask", weight = 2, once = false, cooldownHours = 24,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_dee7662ed00487") or getText("IGUI_ALifeRU_dee7662ed00487")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_162ccdf0408b72") or getText("IGUI_ALifeRU_162ccdf0408b72")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_01c84b1e622cea") or getText("IGUI_ALifeRU_01c84b1e622cea")) }, next = "s2" },
        s2 = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b366aabd29cd8c") or getText("IGUI_ALifeRU_b366aabd29cd8c")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_aedf5dc3a2f869") or getText("IGUI_ALifeRU_aedf5dc3a2f869")), go = "what" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b0905f414a00ba") or getText("IGUI_ALifeRU_b0905f414a00ba")), go = "regret" } } },
        what = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c7601eabba1346") or getText("IGUI_ALifeRU_c7601eabba1346")) }, emote = "smile", finish = { afterMs = 3500 } },
        regret = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_0b2b8534cdacf1") or getText("IGUI_ALifeRU_0b2b8534cdacf1")) }, finish = { afterMs = 3000 } },
      },
    },
    {
      id = "military_d14_deserter_kid", who = { factions = { "alife_deserters" } }, days = { 14, 60 },
      stance = { "friendly" }, tab = "ask", weight = 1, once = false, cooldownHours = 48, minRep = 10,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a9b1b70578b8b3") or getText("IGUI_ALifeRU_a9b1b70578b8b3")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_00320c184dd371") or getText("IGUI_ALifeRU_00320c184dd371")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_019e796d967d5c") or getText("IGUI_ALifeRU_019e796d967d5c")) }, next = "s2" },
        s2 = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_8046ad8ea4e55a") or getText("IGUI_ALifeRU_8046ad8ea4e55a")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b87ac4b791f8ce") or getText("IGUI_ALifeRU_b87ac4b791f8ce")), go = "fair" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_0c2995de1ed37d") or getText("IGUI_ALifeRU_0c2995de1ed37d")), go = "alive" } } },
        fair = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_56b8efd0c1c626") or getText("IGUI_ALifeRU_56b8efd0c1c626")) }, finish = { afterMs = 3000 } },
        alive = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_98139af725401d") or getText("IGUI_ALifeRU_98139af725401d")) }, emote = "look_away", finish = { afterMs = 3000 } },
      },
    },
    {
      id = "military_d14_deserter_pharmacy", who = { factions = { "alife_deserters" } }, days = { 14, 60 },
      stance = { "neutral", "friendly" }, tab = "task", weight = 2, once = false, cooldownHours = 48,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_322c178eb3b385") or getText("IGUI_ALifeRU_322c178eb3b385")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_168314eb336f16") or getText("IGUI_ALifeRU_168314eb336f16")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_54390528a18e70") or getText("IGUI_ALifeRU_54390528a18e70")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_6e8cca96bacc78") or getText("IGUI_ALifeRU_6e8cca96bacc78")), go = "done", need = { taskDone = "clear_house" } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_37dcdf6aa61eda") or getText("IGUI_ALifeRU_37dcdf6aa61eda")), go = "yes", effect = { task = { id = "clear_house", reward = "meds" } } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_6b6cb7766e4677") or getText("IGUI_ALifeRU_6b6cb7766e4677")), go = "why" } } },
        why = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f21a4a5cc6a92f") or getText("IGUI_ALifeRU_f21a4a5cc6a92f")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_0b613a2ec05d04") or getText("IGUI_ALifeRU_0b613a2ec05d04")), go = "yes", effect = { task = { id = "clear_house", reward = "meds" } } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4a58a771684c8a") or getText("IGUI_ALifeRU_4a58a771684c8a")), go = "no" } } },
        yes = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c514a8cd1302e1") or getText("IGUI_ALifeRU_c514a8cd1302e1")) }, finish = { afterMs = 2500 } },
        done = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_42d427ea4c6fdb") or getText("IGUI_ALifeRU_42d427ea4c6fdb")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_85300a5510bd85") or getText("IGUI_ALifeRU_85300a5510bd85")), go = "paid", effect = { reward = "meds", rep = 3 } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_9bbff542f6f7d2") or getText("IGUI_ALifeRU_9bbff542f6f7d2")), effect = { negotiate = { skill = "charm", dc = 5, win = "win", lose = "lose" } } } } },
        paid = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_549680cbeea460") or getText("IGUI_ALifeRU_549680cbeea460")) }, finish = { afterMs = 3000 } },
        win = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_8dee5634ce180a") or getText("IGUI_ALifeRU_8dee5634ce180a")) }, effect = { reward = "meds", give = { item = "Base.Bullets9mmBox", count = 1 }, rep = 2 }, finish = { afterMs = 3000 } },
        lose = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_d2e25eef66ebca") or getText("IGUI_ALifeRU_d2e25eef66ebca")) }, effect = { reward = "meds" }, finish = { afterMs = 3000, mood = "cold" } },
        no = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b6c4e51e35e80c") or getText("IGUI_ALifeRU_b6c4e51e35e80c")) }, finish = { afterMs = 2000, mood = "cold" } },
      },
    },
    {
      id = "military_d14_sf_job", who = { factions = { "alife_sf_detachment", "alife_delta_detachment" } }, days = { 14, 9999 },
      stance = { "careful", "neutral" }, tab = "task", weight = 2, once = false, cooldownHours = 72, minRep = 5,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c2f51f256a27d8") or getText("IGUI_ALifeRU_c2f51f256a27d8")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_8e26b8fd3220fb") or getText("IGUI_ALifeRU_8e26b8fd3220fb")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_391a8457865009") or getText("IGUI_ALifeRU_391a8457865009")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c940c629a024ef") or getText("IGUI_ALifeRU_c940c629a024ef")), go = "done", need = { taskDone = "scout_outpost" } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b5c1362878d83b") or getText("IGUI_ALifeRU_b5c1362878d83b")), go = "yes", effect = { task = { id = "scout_outpost", reward = "ammo_small" } } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_23ed72fc9eee81") or getText("IGUI_ALifeRU_23ed72fc9eee81")), go = "pay" } } },
        pay = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_be457132ef36a0") or getText("IGUI_ALifeRU_be457132ef36a0")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_6c520ea26f05e6") or getText("IGUI_ALifeRU_6c520ea26f05e6")), go = "yes", effect = { task = { id = "scout_outpost", reward = "ammo_small" } } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_158037990a3a19") or getText("IGUI_ALifeRU_158037990a3a19")), go = "no" } } },
        yes = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_0f7686aec1d32e") or getText("IGUI_ALifeRU_0f7686aec1d32e")) }, finish = { afterMs = 2500 } },
        done = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_538f961d1d1fbb") or getText("IGUI_ALifeRU_538f961d1d1fbb")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_d6106525c0dca4") or getText("IGUI_ALifeRU_d6106525c0dca4")), go = "paid", effect = { reward = "ammo_small", rep = 3 } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f0391ce0d36628") or getText("IGUI_ALifeRU_f0391ce0d36628")), effect = { negotiate = { skill = "charm", dc = 6, win = "win", lose = "lose" } } } } },
        paid = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_70e0b24686948a") or getText("IGUI_ALifeRU_70e0b24686948a")) }, finish = { afterMs = 2500 } },
        win = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_3499771e9207a0") or getText("IGUI_ALifeRU_3499771e9207a0")) }, effect = { reward = "pistol_1911", rep = 2 }, finish = { afterMs = 3000 } },
        lose = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_dc5f6ceca611d3") or getText("IGUI_ALifeRU_dc5f6ceca611d3")) }, effect = { reward = "ammo_small" }, finish = { afterMs = 2500, mood = "cold" } },
        no = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_5fa09a425b0850") or getText("IGUI_ALifeRU_5fa09a425b0850")) }, finish = { afterMs = 2000 } },
      },
    },
    {
      id = "military_d14_militia_block", who = { factions = { "alife_road_militia" } }, days = { 14, 60 },
      stance = { "careful", "neutral" }, tab = "ask", weight = 2, once = false, cooldownHours = 12,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_09947dd8cf7157") or getText("IGUI_ALifeRU_09947dd8cf7157")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_28216bef1d1c80") or getText("IGUI_ALifeRU_28216bef1d1c80")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_41722b36b7b041") or getText("IGUI_ALifeRU_41722b36b7b041")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_02d21ba50e7c36") or getText("IGUI_ALifeRU_02d21ba50e7c36")), go = "pass" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ccb9235d6a36c8") or getText("IGUI_ALifeRU_ccb9235d6a36c8")), go = "gun" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_89dcfcd04b1548") or getText("IGUI_ALifeRU_89dcfcd04b1548")), go = "call" } } },
        pass = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_12cc8d7623a829") or getText("IGUI_ALifeRU_12cc8d7623a829")) }, finish = { afterMs = 3000 } },
        gun = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_bdf56aeb9763ec") or getText("IGUI_ALifeRU_bdf56aeb9763ec")) }, effect = { rep = 2 }, finish = { afterMs = 3000, mood = "warm" } },
        call = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_130727e534640c") or getText("IGUI_ALifeRU_130727e534640c")) }, emote = "angry", finish = { afterMs = 3000, mood = "cold" } },
      },
    },
    {
      id = "military_d14_info_raid_farm", who = { blocs = { "military" } }, days = { 14, 60 },
      stance = { "friendly", "neutral" }, tab = "info", weight = 2, once = false, cooldownHours = 24,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b182fcab4a421d") or getText("IGUI_ALifeRU_b182fcab4a421d")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_9550613453b47b") or getText("IGUI_ALifeRU_9550613453b47b")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_fb9988423837a3") or getText("IGUI_ALifeRU_fb9988423837a3")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_034bba7f094de7") or getText("IGUI_ALifeRU_034bba7f094de7")), go = "some" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_683bb86adf33e2") or getText("IGUI_ALifeRU_683bb86adf33e2")), go = "none" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_09885212231f7d") or getText("IGUI_ALifeRU_09885212231f7d")), go = "plan_do" } } },
        some = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_27b8f0f1d52d7d") or getText("IGUI_ALifeRU_27b8f0f1d52d7d")) }, effect = { rep = 2 }, finish = { afterMs = 3000 } },
        none = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_20aeea8ed1d376") or getText("IGUI_ALifeRU_20aeea8ed1d376")) }, emote = "sigh", effect = { rep = 1 }, finish = { afterMs = 2500 } },
        plan_do = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_006c51c8b01c90") or getText("IGUI_ALifeRU_006c51c8b01c90")) }, emote = "angry", finish = { afterMs = 3500 } },
      },
    },
    {
      id = "military_d14_can_i_stay", who = { blocs = { "military" } }, days = { 14, 60 },
      stance = { "friendly" }, tab = "ask", weight = 1, once = false, cooldownHours = 48, minRep = 15,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_65af49d929aaa9") or getText("IGUI_ALifeRU_65af49d929aaa9")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_abcc3483782ef8") or getText("IGUI_ALifeRU_abcc3483782ef8")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_97d9f14e72ac66") or getText("IGUI_ALifeRU_97d9f14e72ac66")) }, next = "s2" },
        s2 = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_1fb35a2cd015ab") or getText("IGUI_ALifeRU_1fb35a2cd015ab")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_90b33fbacdbc12") or getText("IGUI_ALifeRU_90b33fbacdbc12")), go = "deal" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_9491f240c6f0c0") or getText("IGUI_ALifeRU_9491f240c6f0c0")), go = "sleep" } } },
        deal = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a3060837f53535") or getText("IGUI_ALifeRU_a3060837f53535")) }, effect = { rep = 1 }, finish = { afterMs = 3000, mood = "warm" } },
        sleep = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_503bb4921b425b") or getText("IGUI_ALifeRU_503bb4921b425b")) }, finish = { afterMs = 3000 } },
      },
    },
  },
}
