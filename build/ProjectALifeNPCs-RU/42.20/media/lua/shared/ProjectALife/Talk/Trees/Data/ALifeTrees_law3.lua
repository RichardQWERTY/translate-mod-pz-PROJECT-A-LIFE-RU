return {
  bloc = "law",
  lines = {},
  trees = {
    { id = "law_city_news_d60", who = { blocs = { "law" } }, days = { 60, 100000 }, stance = { "friendly", "neutral", "careful" }, tab = "ask", weight = 2, cooldownHours = 12,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_cc8b802348590e") or getText("IGUI_ALifeRU_cc8b802348590e")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_762bd47516fbb1") or getText("IGUI_ALifeRU_762bd47516fbb1")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_d777d542d919a5") or getText("IGUI_ALifeRU_d777d542d919a5")), go = "pretty" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_0e423a7eab69d4") or getText("IGUI_ALifeRU_0e423a7eab69d4")), go = "living" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_7219428f23ba4b") or getText("IGUI_ALifeRU_7219428f23ba4b")), go = "changed" } } },
        pretty = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_5e73934505f7d8") or getText("IGUI_ALifeRU_5e73934505f7d8")) }, emote = "smile", finish = { afterMs = 3000 } },
        living = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_3c21e7f9d675d7") or getText("IGUI_ALifeRU_3c21e7f9d675d7")) }, finish = { afterMs = 3000 } },
        changed = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ff378390685306") or getText("IGUI_ALifeRU_ff378390685306")) }, finish = { afterMs = 3000 } },
      } },

    { id = "law_settlement_law_d60", who = { blocs = { "law" } }, days = { 60, 100000 }, stance = { "friendly", "neutral", "careful" }, tab = "info", weight = 2, cooldownHours = 24,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_efde3b17722b7c") or getText("IGUI_ALifeRU_efde3b17722b7c")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_37f6e3c98235c0") or getText("IGUI_ALifeRU_37f6e3c98235c0")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_2d3958174f906f") or getText("IGUI_ALifeRU_2d3958174f906f")), go = "who" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_99d6e3a0f71c05") or getText("IGUI_ALifeRU_99d6e3a0f71c05")), go = "miss" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_6a5fe1497d8aec") or getText("IGUI_ALifeRU_6a5fe1497d8aec")), go = "power" } } },
        who = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_28cb4d10b5d9ab") or getText("IGUI_ALifeRU_28cb4d10b5d9ab")) }, finish = { afterMs = 3000 } },
        miss = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_1e9a2e6c7059c9") or getText("IGUI_ALifeRU_1e9a2e6c7059c9")) }, emote = "sigh", finish = { afterMs = 3000 } },
        power = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_9148ef39a84e3a") or getText("IGUI_ALifeRU_9148ef39a84e3a")) }, emote = "laugh", effect = { rep = 1 }, finish = { afterMs = 3000 } },
      } },

    { id = "law_old_world_d60", who = { blocs = { "law" } }, days = { 60, 100000 }, stance = { "friendly", "neutral" }, tab = "ask", weight = 1, cooldownHours = 48,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_e8f3cf97799533") or getText("IGUI_ALifeRU_e8f3cf97799533")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_2f1d630361a500") or getText("IGUI_ALifeRU_2f1d630361a500")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_adeebc002e3e4b") or getText("IGUI_ALifeRU_adeebc002e3e4b")), go = "scare" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f54e7125ce9443") or getText("IGUI_ALifeRU_f54e7125ce9443")), go = "heal" } } },
        scare = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_38d11414962bd1") or getText("IGUI_ALifeRU_38d11414962bd1")) }, finish = { afterMs = 3000 } },
        heal = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_0b95dc93a4b672") or getText("IGUI_ALifeRU_0b95dc93a4b672")) }, finish = { afterMs = 3000 } },
      } },

    { id = "law_outpost_d60", who = { blocs = { "law" } }, days = { 60, 100000 }, stance = { "friendly", "neutral", "careful" }, tab = "ask", weight = 2, cooldownHours = 24,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ccbd64709d15c6") or getText("IGUI_ALifeRU_ccbd64709d15c6")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_99dab42edc26eb") or getText("IGUI_ALifeRU_99dab42edc26eb")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_221aef2f698dd3") or getText("IGUI_ALifeRU_221aef2f698dd3")), go = "proven", need = { rep = 30 } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_faf22e8b60ed1c") or getText("IGUI_ALifeRU_faf22e8b60ed1c")), go = "work" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_3b6592df4929b3") or getText("IGUI_ALifeRU_3b6592df4929b3")), go = "where" } } },
        proven = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_7f67609c35d60f") or getText("IGUI_ALifeRU_7f67609c35d60f")) }, effect = { contact = "outpost", reward = "outpost_coords", rep = 3 }, finish = { afterMs = 3000, mood = "warm" } },
        work = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_2edfdbe4f96b01") or getText("IGUI_ALifeRU_2edfdbe4f96b01")) }, effect = { contact = "outpost" }, finish = { afterMs = 3000 } },
        where = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ec1126d7236975") or getText("IGUI_ALifeRU_ec1126d7236975")) }, finish = { afterMs = 2500, mood = "cold" } },
      } },

    { id = "law_home_d60", who = { blocs = { "law" } }, days = { 60, 100000 }, stance = { "friendly", "neutral" }, tab = "info", weight = 1, cooldownHours = 48,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_168ac66465f1c2") or getText("IGUI_ALifeRU_168ac66465f1c2")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_231024ee9881f1") or getText("IGUI_ALifeRU_231024ee9881f1")) }, emote = "smile", choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_53805a8a3820eb") or getText("IGUI_ALifeRU_53805a8a3820eb")), go = "perfect" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_dbc36dad4df5d8") or getText("IGUI_ALifeRU_dbc36dad4df5d8")), go = "visit", need = { rep = 20 } } } },
        perfect = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_eb1730171aebff") or getText("IGUI_ALifeRU_eb1730171aebff")) }, finish = { afterMs = 3000 } },
        visit = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_d695ba538ca51e") or getText("IGUI_ALifeRU_d695ba538ca51e")) }, effect = { contact = "home", rep = 2 }, finish = { afterMs = 3000, mood = "warm" } },
      } },

    { id = "law_task_escort_d60", who = { blocs = { "law" } }, days = { 60, 100000 }, stance = { "friendly", "neutral", "careful" }, tab = "task", weight = 1, cooldownHours = 2,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_e4eea5014c7db5") or getText("IGUI_ALifeRU_e4eea5014c7db5")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_82e86b272f86e9") or getText("IGUI_ALifeRU_82e86b272f86e9")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ee1fd365ae5f01") or getText("IGUI_ALifeRU_ee1fd365ae5f01")), go = "take", need = { notFlag = "law_t_escort60" }, effect = { task = { id = "escort_short" }, memory = "law_t_escort60" } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_e6c270206281ed") or getText("IGUI_ALifeRU_e6c270206281ed")), go = "active", need = { taskActive = "escort_short" } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_2c813fa6ff9bc4") or getText("IGUI_ALifeRU_2c813fa6ff9bc4")), go = "done", need = { taskDone = "escort_short", notFlag = "law_t_escort60_paid" } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_bd78197d7bd565") or getText("IGUI_ALifeRU_bd78197d7bd565")), go = "why" } } },
        why = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_080681a8f4c192") or getText("IGUI_ALifeRU_080681a8f4c192")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_fa4b1de126146c") or getText("IGUI_ALifeRU_fa4b1de126146c")), go = "take", need = { notFlag = "law_t_escort60" }, effect = { task = { id = "escort_short" }, memory = "law_t_escort60" } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a429b642bbb4e7") or getText("IGUI_ALifeRU_a429b642bbb4e7")), go = "no" } } },
        take = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c9a55990f3645b") or getText("IGUI_ALifeRU_c9a55990f3645b")) }, finish = { afterMs = 3000 } },
        active = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f69677ef25cd4a") or getText("IGUI_ALifeRU_f69677ef25cd4a")) }, finish = { afterMs = 3000 } },
        done = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_5be6f2bf64c18c") or getText("IGUI_ALifeRU_5be6f2bf64c18c")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_8a31f7495ed765") or getText("IGUI_ALifeRU_8a31f7495ed765")), go = "pay" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_43e28214b02d26") or getText("IGUI_ALifeRU_43e28214b02d26")), go = "pay", effect = { negotiate = { skill = "charm", dc = 14, win = "paybig", lose = "payless" } } } } },
        pay = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a854f22a6689d4") or getText("IGUI_ALifeRU_a854f22a6689d4")) }, effect = { reward = "food_small", memory = "law_t_escort60_paid", rep = 4 }, finish = { afterMs = 3000, mood = "warm" } },
        paybig = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_44e853074fc1c2") or getText("IGUI_ALifeRU_44e853074fc1c2")) }, effect = { reward = "pistol_m9", memory = "law_t_escort60_paid", rep = 4 }, finish = { afterMs = 3000, mood = "warm" } },
        payless = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_23e8c5d9b3963f") or getText("IGUI_ALifeRU_23e8c5d9b3963f")) }, effect = { reward = "food_small", memory = "law_t_escort60_paid" }, finish = { afterMs = 3000 } },
        no = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_0bd2ba31192cd5") or getText("IGUI_ALifeRU_0bd2ba31192cd5")) }, finish = { afterMs = 3000 } },
      } },

    { id = "law_task_scout_d60", who = { blocs = { "law" } }, days = { 60, 100000 }, stance = { "friendly", "neutral", "careful" }, tab = "task", weight = 1, cooldownHours = 2,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_348822e76be691") or getText("IGUI_ALifeRU_348822e76be691")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_750ae0f97bb85b") or getText("IGUI_ALifeRU_750ae0f97bb85b")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_db518af37af7f5") or getText("IGUI_ALifeRU_db518af37af7f5")), go = "take", need = { notFlag = "law_t_scout60" }, effect = { task = { id = "scout_outpost" }, memory = "law_t_scout60" } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_763d5ec59cf1ee") or getText("IGUI_ALifeRU_763d5ec59cf1ee")), go = "active", need = { taskActive = "scout_outpost" } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ea29861114c6b2") or getText("IGUI_ALifeRU_ea29861114c6b2")), go = "done", need = { taskDone = "scout_outpost", notFlag = "law_t_scout60_paid" } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_dae4de66b2694f") or getText("IGUI_ALifeRU_dae4de66b2694f")), go = "no" } } },
        take = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_08fd87b517166d") or getText("IGUI_ALifeRU_08fd87b517166d")) }, finish = { afterMs = 3000 } },
        active = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f778f62b878e40") or getText("IGUI_ALifeRU_f778f62b878e40")) }, finish = { afterMs = 3000 } },
        no = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_3a6cabda99ece6") or getText("IGUI_ALifeRU_3a6cabda99ece6")) }, finish = { afterMs = 3000 } },
        done = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_cca80a8835b9ae") or getText("IGUI_ALifeRU_cca80a8835b9ae")) }, emote = "smile", choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_0f90cf791405d9") or getText("IGUI_ALifeRU_0f90cf791405d9")), go = "pay" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_effb387ecb4553") or getText("IGUI_ALifeRU_effb387ecb4553")), go = "pay", effect = { negotiate = { skill = "charm", dc = 12, win = "paybig", lose = "payless" } } } } },
        pay = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_79be583cd6d085") or getText("IGUI_ALifeRU_79be583cd6d085")) }, effect = { reward = "info", memory = "law_t_scout60_paid", rep = 3 }, finish = { afterMs = 3000, mood = "warm" } },
        paybig = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_03512174fbcc30") or getText("IGUI_ALifeRU_03512174fbcc30")) }, effect = { reward = "outpost_coords", memory = "law_t_scout60_paid", rep = 4 }, finish = { afterMs = 3000, mood = "warm" } },
        payless = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b1e4b589d05fa1") or getText("IGUI_ALifeRU_b1e4b589d05fa1")) }, effect = { reward = "info", memory = "law_t_scout60_paid" }, finish = { afterMs = 3000 } },
      } },

    { id = "law_task_seeds_d60", who = { blocs = { "law" } }, days = { 60, 100000 }, stance = { "friendly", "neutral" }, tab = "task", weight = 1, cooldownHours = 2,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f205963acd00f9") or getText("IGUI_ALifeRU_f205963acd00f9")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a98db380c94c61") or getText("IGUI_ALifeRU_a98db380c94c61")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_8694d00b7b853a") or getText("IGUI_ALifeRU_8694d00b7b853a")), go = "take", need = { notFlag = "law_t_band60" }, effect = { task = { id = "fetch_item", item = "Base.Bandage", count = 6 }, memory = "law_t_band60" } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_57af7d16d3c43d") or getText("IGUI_ALifeRU_57af7d16d3c43d")), go = "active", need = { taskActive = "fetch_item" } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ddd3cdc5a843a6") or getText("IGUI_ALifeRU_ddd3cdc5a843a6")), go = "done", need = { taskDone = "fetch_item", notFlag = "law_t_band60_paid" } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_be75e45bb696ef") or getText("IGUI_ALifeRU_be75e45bb696ef")), go = "no" } } },
        take = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_58e2476a980dc7") or getText("IGUI_ALifeRU_58e2476a980dc7")) }, finish = { afterMs = 3000 } },
        no = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ce1bbc8a5f877f") or getText("IGUI_ALifeRU_ce1bbc8a5f877f")) }, finish = { afterMs = 3000 } },
        active = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_dd6c4a2016415d") or getText("IGUI_ALifeRU_dd6c4a2016415d")) }, finish = { afterMs = 3000 } },
        done = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_d5a3e3811a94ad") or getText("IGUI_ALifeRU_d5a3e3811a94ad")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_1a355824ae7d00") or getText("IGUI_ALifeRU_1a355824ae7d00")), go = "pay" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b98a8226c85199") or getText("IGUI_ALifeRU_b98a8226c85199")), go = "pay", effect = { negotiate = { skill = "charm", dc = 10, win = "paybig", lose = "payless" } } } } },
        pay = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_015a254f5e85af") or getText("IGUI_ALifeRU_015a254f5e85af")) }, effect = { reward = "tools", memory = "law_t_band60_paid", rep = 4 }, finish = { afterMs = 3000, mood = "warm" } },
        paybig = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_99c498715cf062") or getText("IGUI_ALifeRU_99c498715cf062")) }, effect = { reward = "tools", give = { item = "Base.ShotgunShellsBox", count = 1 }, memory = "law_t_band60_paid", rep = 4 }, finish = { afterMs = 3000, mood = "warm" } },
        payless = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f5e7a0da255a45") or getText("IGUI_ALifeRU_f5e7a0da255a45")) }, effect = { reward = "tools", memory = "law_t_band60_paid" }, finish = { afterMs = 3000 } },
      } },

    { id = "law_task_herd_d60", who = { blocs = { "law" } }, days = { 60, 100000 }, stance = { "friendly", "neutral", "careful" }, tab = "task", weight = 1, cooldownHours = 2,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_9622283823b4ea") or getText("IGUI_ALifeRU_9622283823b4ea")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_312c3fdd018b5e") or getText("IGUI_ALifeRU_312c3fdd018b5e")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_2183401f241f63") or getText("IGUI_ALifeRU_2183401f241f63")), go = "take", need = { notFlag = "law_t_kill60" }, effect = { task = { id = "kill_zeds", count = 12 }, memory = "law_t_kill60" } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_dd4f9efdae402c") or getText("IGUI_ALifeRU_dd4f9efdae402c")), go = "active", need = { taskActive = "kill_zeds" } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f59fd18c924111") or getText("IGUI_ALifeRU_f59fd18c924111")), go = "done", need = { taskDone = "kill_zeds", notFlag = "law_t_kill60_paid" } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_140bb643c862ed") or getText("IGUI_ALifeRU_140bb643c862ed")), go = "no" } } },
        take = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f062e93a0957f7") or getText("IGUI_ALifeRU_f062e93a0957f7")) }, finish = { afterMs = 3000 } },
        no = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c15cea8f2851d1") or getText("IGUI_ALifeRU_c15cea8f2851d1")) }, finish = { afterMs = 3000 } },
        active = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_7c6c89edbf72f3") or getText("IGUI_ALifeRU_7c6c89edbf72f3")) }, finish = { afterMs = 3000 } },
        done = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_8494739789bed7") or getText("IGUI_ALifeRU_8494739789bed7")) }, emote = "laugh", choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_d6f83e9ce47a8c") or getText("IGUI_ALifeRU_d6f83e9ce47a8c")), go = "pay" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_2a335df03abba2") or getText("IGUI_ALifeRU_2a335df03abba2")), go = "pay", effect = { negotiate = { skill = "charm", dc = 12, win = "paybig", lose = "payless" } } } } },
        pay = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f2f98dba87fde8") or getText("IGUI_ALifeRU_f2f98dba87fde8")) }, effect = { reward = "ammo_small", memory = "law_t_kill60_paid", rep = 4 }, finish = { afterMs = 3000, mood = "warm" } },
        paybig = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_6271aba4f5d4c6") or getText("IGUI_ALifeRU_6271aba4f5d4c6")) }, effect = { reward = "pistol_1911", memory = "law_t_kill60_paid", rep = 4 }, finish = { afterMs = 3000, mood = "warm" } },
        payless = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_92aae6f616f4c7") or getText("IGUI_ALifeRU_92aae6f616f4c7")) }, effect = { reward = "ammo_small", memory = "law_t_kill60_paid" }, finish = { afterMs = 3000 } },
      } },

    { id = "law_trade_d60", who = { blocs = { "law" } }, days = { 60, 100000 }, stance = { "friendly", "neutral", "careful" }, tab = "trade", weight = 1, cooldownHours = 6,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_5e9add099aa152") or getText("IGUI_ALifeRU_5e9add099aa152")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_357329017bf580") or getText("IGUI_ALifeRU_357329017bf580")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_93ba508043caa7") or getText("IGUI_ALifeRU_93ba508043caa7")), go = "coffee", need = { item = "Base.Coffee2", count = 1 }, effect = { take = { item = "Base.Coffee2", count = 1 }, give = { item = "Base.ShotgunShellsBox", count = 1 } } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_bba9c88b3774d1") or getText("IGUI_ALifeRU_bba9c88b3774d1")), go = "smokes", need = { item = "Base.CigarettePack", count = 1 }, effect = { take = { item = "Base.CigarettePack", count = 1 }, reward = "food_small" } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_405f518275ca34") or getText("IGUI_ALifeRU_405f518275ca34")), go = "anti", need = { item = "Base.Antibiotics", count = 1 }, effect = { take = { item = "Base.Antibiotics", count = 1 }, reward = "tools" } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_1b06082516ec22") or getText("IGUI_ALifeRU_1b06082516ec22")), go = "browse" } } },
        coffee = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_64178b322ca37b") or getText("IGUI_ALifeRU_64178b322ca37b")) }, emote = "laugh", finish = { afterMs = 3000, mood = "warm" } },
        smokes = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_14bfe511d194d3") or getText("IGUI_ALifeRU_14bfe511d194d3")) }, finish = { afterMs = 3000, mood = "warm" } },
        anti = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ed3376d7794b99") or getText("IGUI_ALifeRU_ed3376d7794b99")) }, finish = { afterMs = 3000, mood = "warm" } },
        browse = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_9e32d4bb2289e4") or getText("IGUI_ALifeRU_9e32d4bb2289e4")) }, finish = { afterMs = 3000 } },
      } },

    { id = "law_trade_dogtag_d60", who = { blocs = { "law" } }, days = { 60, 100000 }, stance = { "friendly", "neutral" }, tab = "trade", weight = 1, cooldownHours = 24,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_3cba2e1fe38aa7") or getText("IGUI_ALifeRU_3cba2e1fe38aa7")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_5abfd133f6dddb") or getText("IGUI_ALifeRU_5abfd133f6dddb")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_1c853c51a1c1ba") or getText("IGUI_ALifeRU_1c853c51a1c1ba")), go = "tag", need = { item = "Base.Necklace_DogTag", count = 1 }, effect = { take = { item = "Base.Necklace_DogTag", count = 1 }, reward = "food_small", rep = 3 } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a30a47c3548113") or getText("IGUI_ALifeRU_a30a47c3548113")), go = "why" } } },
        tag = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_9bfe6a236075f0") or getText("IGUI_ALifeRU_9bfe6a236075f0")) }, emote = "sigh", finish = { afterMs = 3000 } },
        why = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_0447da7aada358") or getText("IGUI_ALifeRU_0447da7aada358")) }, finish = { afterMs = 3000 } },
      } },

    { id = "law_test_d60", who = { blocs = { "law" } }, days = { 60, 100000 }, stance = { "neutral", "careful" }, tab = "ask", weight = 1, cooldownHours = 24,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_909260bf0539ad") or getText("IGUI_ALifeRU_909260bf0539ad")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_3db6548151cf26") or getText("IGUI_ALifeRU_3db6548151cf26")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_e75c9016cdc902") or getText("IGUI_ALifeRU_e75c9016cdc902")), go = "stories" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_6a214a36ccf378") or getText("IGUI_ALifeRU_6a214a36ccf378")), go = "now" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_8726f46b872c40") or getText("IGUI_ALifeRU_8726f46b872c40")), go = "bad" } } },
        stories = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c44a9f0236e70e") or getText("IGUI_ALifeRU_c44a9f0236e70e")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_0d62a8ef221512") or getText("IGUI_ALifeRU_0d62a8ef221512")), go = "help" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_82d492c3c07344") or getText("IGUI_ALifeRU_82d492c3c07344")), go = "depends" } } },
        help = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c72a16c6440599") or getText("IGUI_ALifeRU_c72a16c6440599")) }, effect = { rep = 1 }, finish = { afterMs = 3000 } },
        depends = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c81a0c6ff3fb45") or getText("IGUI_ALifeRU_c81a0c6ff3fb45")) }, finish = { afterMs = 3000 } },
        now = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_7506520a4ff351") or getText("IGUI_ALifeRU_7506520a4ff351")) }, effect = { rep = 3 }, finish = { afterMs = 3000, mood = "warm" } },
        bad = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f1ece8159dd4cd") or getText("IGUI_ALifeRU_f1ece8159dd4cd")) }, emote = "angry", effect = { rep = -3 }, finish = { afterMs = 2500, mood = "cold" } },
      } },

    { id = "law_lower_weapon_d60", who = { blocs = { "law" } }, days = { 60, 100000 }, stance = { "neutral", "careful" }, tab = "order", weight = 2, cooldownHours = 1,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_8bbb7a67b70edb") or getText("IGUI_ALifeRU_8bbb7a67b70edb")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4e0a0ec3cb5cab") or getText("IGUI_ALifeRU_4e0a0ec3cb5cab")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_d26387c42463fb") or getText("IGUI_ALifeRU_d26387c42463fb")), go = "done", effect = { rep = 3, memory = "law_lowered" } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_3733fa6ac77a03") or getText("IGUI_ALifeRU_3733fa6ac77a03")), go = "hand" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c980d5bbc157c3") or getText("IGUI_ALifeRU_c980d5bbc157c3")), go = "empty", need = { unarmed = true } } } },
        done = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_6210530a97f4e1") or getText("IGUI_ALifeRU_6210530a97f4e1")) }, finish = { afterMs = 3000, mood = "warm" } },
        hand = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_835805b4a19955") or getText("IGUI_ALifeRU_835805b4a19955")) }, finish = { afterMs = 2500, mood = "cold" } },
        empty = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_572cda12cee2df") or getText("IGUI_ALifeRU_572cda12cee2df")) }, effect = { rep = 2 }, finish = { afterMs = 3000, mood = "warm" } },
      } },

    { id = "law_cop_player_d60", who = { blocs = { "law" } }, days = { 60, 100000 }, stance = { "friendly", "neutral", "careful" }, tab = "ask", weight = 1, cooldownHours = 72,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_bdc77c52ceaa7e") or getText("IGUI_ALifeRU_bdc77c52ceaa7e")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_55b3f315d08c32") or getText("IGUI_ALifeRU_55b3f315d08c32")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_6c44cda9c84053") or getText("IGUI_ALifeRU_6c44cda9c84053")), go = "cop", need = { profession = "police" } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_da4692e000b902") or getText("IGUI_ALifeRU_da4692e000b902")), go = "vet", need = { profession = "veteran" } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_16c9824c0d1816") or getText("IGUI_ALifeRU_16c9824c0d1816")), go = "act" } } },
        cop = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_61e00eb0bff17b") or getText("IGUI_ALifeRU_61e00eb0bff17b")) }, effect = { rep = 5, memory = "law_fellow_cop" }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c373cbb77eb002") or getText("IGUI_ALifeRU_c373cbb77eb002")), go = "every" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4809a2335c9ef9") or getText("IGUI_ALifeRU_4809a2335c9ef9")), go = "anymore" } } },
        every = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_124a8ab8efa453") or getText("IGUI_ALifeRU_124a8ab8efa453")) }, effect = { rep = 2 }, finish = { afterMs = 3000, mood = "warm" } },
        anymore = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_eefe80efd74bd5") or getText("IGUI_ALifeRU_eefe80efd74bd5")) }, finish = { afterMs = 3000 } },
        vet = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_0d8aa11959899c") or getText("IGUI_ALifeRU_0d8aa11959899c")) }, effect = { rep = 4, memory = "law_vet_known" }, finish = { afterMs = 3000, mood = "warm" } },
        act = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_1b79bce81c824f") or getText("IGUI_ALifeRU_1b79bce81c824f")) }, finish = { afterMs = 3000 } },
      } },

    { id = "law_npc_surrender_d60", who = { blocs = { "law" } }, days = { 60, 100000 }, stance = { "friendly", "neutral", "careful", "hostile" }, tab = "order", weight = 1, cooldownHours = 6,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_fe6a9c612bf9b7") or getText("IGUI_ALifeRU_fe6a9c612bf9b7")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f2b36a65d3c255") or getText("IGUI_ALifeRU_f2b36a65d3c255")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_7a91df82c028dc") or getText("IGUI_ALifeRU_7a91df82c028dc")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_15a54064b2937f") or getText("IGUI_ALifeRU_15a54064b2937f")), go = "up", need = { armed = true }, effect = { surrender = true, rep = -10, factionRep = -10 } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_3eb4615b893f4e") or getText("IGUI_ALifeRU_3eb4615b893f4e")), go = "back" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_8b19ae9f845cd1") or getText("IGUI_ALifeRU_8b19ae9f845cd1")), go = "bluff" } } },
        up = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a19dfc4764b5f3") or getText("IGUI_ALifeRU_a19dfc4764b5f3")) }, finish = { afterMs = 2000, mood = "hostile" } },
        back = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_2872f3ab42a680") or getText("IGUI_ALifeRU_2872f3ab42a680")) }, effect = { rep = -2 }, finish = { afterMs = 2500, mood = "cold" } },
        bluff = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b7fc8f3d8db004") or getText("IGUI_ALifeRU_b7fc8f3d8db004")) }, emote = "angry", finish = { afterMs = 2500, mood = "cold" } },
      } },

    { id = "law_raids_d60", who = { blocs = { "law" } }, days = { 60, 100000 }, stance = { "friendly", "neutral", "careful" }, tab = "info", weight = 1, cooldownHours = 12,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_659b565f891aa2") or getText("IGUI_ALifeRU_659b565f891aa2")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_597d121d453028") or getText("IGUI_ALifeRU_597d121d453028")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_5e4431deff1289") or getText("IGUI_ALifeRU_5e4431deff1289")), go = "stop" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_1e47488f1bfe43") or getText("IGUI_ALifeRU_1e47488f1bfe43")), go = "deal" } } },
        stop = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4a63f211c2b329") or getText("IGUI_ALifeRU_4a63f211c2b329")) }, finish = { afterMs = 3000 } },
        deal = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ba59d70ae9f258") or getText("IGUI_ALifeRU_ba59d70ae9f258")) }, finish = { afterMs = 3000 } },
      } },

    { id = "law_prison_d60", who = { blocs = { "law" } }, days = { 60, 100000 }, stance = { "friendly", "neutral", "careful" }, tab = "info", weight = 1, cooldownHours = 24,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_36e8102c71d15c") or getText("IGUI_ALifeRU_36e8102c71d15c")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a0a966c4063794") or getText("IGUI_ALifeRU_a0a966c4063794")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_6334f32a9c688e") or getText("IGUI_ALifeRU_6334f32a9c688e")), go = "trade" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_e34fe162020797") or getText("IGUI_ALifeRU_e34fe162020797")), go = "away" } } },
        trade = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4c6447fa043fb2") or getText("IGUI_ALifeRU_4c6447fa043fb2")) }, finish = { afterMs = 3000 } },
        away = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_2e2a6d2ac6aaf0") or getText("IGUI_ALifeRU_2e2a6d2ac6aaf0")) }, finish = { afterMs = 3000 } },
      } },

    { id = "law_courthouse_d60", who = { blocs = { "law" }, factions = { "alife_courthouse" } }, days = { 60, 100000 }, stance = { "neutral", "careful" }, tab = "ask", weight = 1, cooldownHours = 24,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_abbe2d2dec06e3") or getText("IGUI_ALifeRU_abbe2d2dec06e3")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_489ae851277949") or getText("IGUI_ALifeRU_489ae851277949")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b22c36a41969f2") or getText("IGUI_ALifeRU_b22c36a41969f2")), go = "judge" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_af69b10b7b1e4a") or getText("IGUI_ALifeRU_af69b10b7b1e4a")), go = "why" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_382c055bda1ba2") or getText("IGUI_ALifeRU_382c055bda1ba2")), go = "dispute", need = { rep = 20 } } } },
        judge = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_02b58c5477d279") or getText("IGUI_ALifeRU_02b58c5477d279")) }, finish = { afterMs = 3000 } },
        why = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_fa818ada164675") or getText("IGUI_ALifeRU_fa818ada164675")) }, finish = { afterMs = 3000 } },
        dispute = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_df6418b6a2ff6f") or getText("IGUI_ALifeRU_df6418b6a2ff6f")) }, effect = { rep = 2, memory = "law_dispute_filed" }, finish = { afterMs = 3000, mood = "warm" } },
      } },

    { id = "law_future_d60", who = { blocs = { "law" } }, days = { 60, 100000 }, stance = { "friendly", "neutral" }, tab = "ask", weight = 1, cooldownHours = 48,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_94921ee2f77031") or getText("IGUI_ALifeRU_94921ee2f77031")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_441a9afd96d4ee") or getText("IGUI_ALifeRU_441a9afd96d4ee")) }, emote = "smile", choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c00e5f50ccff7d") or getText("IGUI_ALifeRU_c00e5f50ccff7d")), go = "hope" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_6a88dbd9261d73") or getText("IGUI_ALifeRU_6a88dbd9261d73")), go = "fall" } } },
        hope = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4eee68526bb018") or getText("IGUI_ALifeRU_4eee68526bb018")) }, effect = { rep = 2 }, finish = { afterMs = 3000, mood = "warm" } },
        fall = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_6346b81da7cfec") or getText("IGUI_ALifeRU_6346b81da7cfec")) }, finish = { afterMs = 3000 } },
      } },

    { id = "law_rebuild_d60", who = { blocs = { "law" } }, days = { 60, 100000 }, stance = { "friendly", "neutral", "careful" }, tab = "ask", weight = 1, cooldownHours = 72,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_1f4debe17b623a") or getText("IGUI_ALifeRU_1f4debe17b623a")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_390de7ce1f444b") or getText("IGUI_ALifeRU_390de7ce1f444b")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_805f17594a427d") or getText("IGUI_ALifeRU_805f17594a427d")), go = "good" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_717e838036448b") or getText("IGUI_ALifeRU_717e838036448b")), go = "farm" } } },
        good = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_de7feee06fb03a") or getText("IGUI_ALifeRU_de7feee06fb03a")) }, finish = { afterMs = 3000 } },
        farm = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_d7cdb52784c63d") or getText("IGUI_ALifeRU_d7cdb52784c63d")) }, emote = "smile", finish = { afterMs = 3000, mood = "warm" } },
      } },

    { id = "law_player_surrender_d60", who = { blocs = { "law" } }, days = { 60, 100000 }, stance = { "friendly", "neutral", "careful", "hostile" }, tab = "order", weight = 1, cooldownHours = 1,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_bbe5f21b1ee7d0") or getText("IGUI_ALifeRU_bbe5f21b1ee7d0")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_1013ddcf22cfee") or getText("IGUI_ALifeRU_1013ddcf22cfee")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_259b5c123b91d5") or getText("IGUI_ALifeRU_259b5c123b91d5")), go = "didnt" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_af0696e21351cc") or getText("IGUI_ALifeRU_af0696e21351cc")), go = "desperate" } } },
        didnt = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_615f87de395463") or getText("IGUI_ALifeRU_615f87de395463")) }, finish = { afterMs = 3000 } },
        desperate = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_21c5db539f4496") or getText("IGUI_ALifeRU_21c5db539f4496")) }, effect = { give = { item = "Base.TinnedBeans", count = 1 } }, finish = { afterMs = 3000 } },
      } },

    { id = "law_name_any", who = { blocs = { "law" } }, stance = { "friendly", "neutral", "careful" }, tab = "ask", weight = 1, cooldownHours = 48,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f57078499bb7c0") or getText("IGUI_ALifeRU_f57078499bb7c0")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_1ebb562ac43b50") or getText("IGUI_ALifeRU_1ebb562ac43b50")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_af8ad2f9ffd4c9") or getText("IGUI_ALifeRU_af8ad2f9ffd4c9")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_42774202dca367") or getText("IGUI_ALifeRU_42774202dca367")), go = "nice" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_7d5f4cde693bbf") or getText("IGUI_ALifeRU_7d5f4cde693bbf")), go = "ring" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_6d26cbb23a46e6") or getText("IGUI_ALifeRU_6d26cbb23a46e6")), go = "me" } } },
        nice = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a7a35a2e378c3f") or getText("IGUI_ALifeRU_a7a35a2e378c3f")) }, effect = { rep = 1 }, finish = { afterMs = 3000, mood = "warm" } },
        ring = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ded42776267f11") or getText("IGUI_ALifeRU_ded42776267f11")) }, emote = "smile", effect = { rep = 1 }, finish = { afterMs = 3000, mood = "warm" } },
        me = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_559a4a43250bbb") or getText("IGUI_ALifeRU_559a4a43250bbb")) }, finish = { afterMs = 3000 } },
      } },

    { id = "law_from_any", who = { blocs = { "law" } }, stance = { "friendly", "neutral", "careful" }, tab = "ask", weight = 1, cooldownHours = 48,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_83b9395d27e447") or getText("IGUI_ALifeRU_83b9395d27e447")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_613849eb33b55f") or getText("IGUI_ALifeRU_613849eb33b55f")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_5b4059de480c9c") or getText("IGUI_ALifeRU_5b4059de480c9c")), go = "miss" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_9bab2939bb8f15") or getText("IGUI_ALifeRU_9bab2939bb8f15")), go = "left" } } },
        miss = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_d1e881633bcd93") or getText("IGUI_ALifeRU_d1e881633bcd93")) }, emote = "smile", finish = { afterMs = 3000 } },
        left = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_2e7513b70514c6") or getText("IGUI_ALifeRU_2e7513b70514c6")) }, emote = "sigh", finish = { afterMs = 3000 } },
      } },

    { id = "law_blame_any", who = { blocs = { "law" } }, stance = { "neutral", "careful" }, tab = "ask", weight = 1, cooldownHours = 48,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b16cba2aa49ee0") or getText("IGUI_ALifeRU_b16cba2aa49ee0")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_cb99fa3d63167a") or getText("IGUI_ALifeRU_cb99fa3d63167a")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a6d571fce540d0") or getText("IGUI_ALifeRU_a6d571fce540d0")), go = "sorry" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_98bc2a289b42fb") or getText("IGUI_ALifeRU_98bc2a289b42fb")), go = "hard" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_e1e9e31a62dec9") or getText("IGUI_ALifeRU_e1e9e31a62dec9")), go = "see" } } },
        sorry = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4d23ede830e8b3") or getText("IGUI_ALifeRU_4d23ede830e8b3")) }, finish = { afterMs = 3000 } },
        hard = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_7030038efd841b") or getText("IGUI_ALifeRU_7030038efd841b")) }, emote = "angry", effect = { rep = -5 }, finish = { afterMs = 2500, mood = "cold" } },
        see = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_0dc0c9bfd0cc33") or getText("IGUI_ALifeRU_0dc0c9bfd0cc33")) }, emote = "look_away", effect = { rep = 1 }, finish = { afterMs = 3000 } },
      } },

    { id = "law_thanks_any", who = { blocs = { "law" } }, stance = { "friendly", "neutral" }, tab = "ask", weight = 1, cooldownHours = 72,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_d89ae1c8c07cdf") or getText("IGUI_ALifeRU_d89ae1c8c07cdf")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_416aa23e0948a8") or getText("IGUI_ALifeRU_416aa23e0948a8")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_7ad15506cc0cd7") or getText("IGUI_ALifeRU_7ad15506cc0cd7")), go = "mean" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_43768cc697ffb4") or getText("IGUI_ALifeRU_43768cc697ffb4")), go = "should" } } },
        mean = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_bbdc37686dfae7") or getText("IGUI_ALifeRU_bbdc37686dfae7")) }, effect = { rep = 4 }, finish = { afterMs = 3000, mood = "warm" } },
        should = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_67a364cb6d039b") or getText("IGUI_ALifeRU_67a364cb6d039b")) }, effect = { rep = 3 }, finish = { afterMs = 3000, mood = "warm" } },
      } },

    { id = "law_zombie_tips_any", who = { blocs = { "law" } }, stance = { "friendly", "neutral", "careful" }, tab = "info", weight = 1, cooldownHours = 24,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_02a450d46a4d74") or getText("IGUI_ALifeRU_02a450d46a4d74")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_09f23a07fd9729") or getText("IGUI_ALifeRU_09f23a07fd9729")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_7905643af471a7") or getText("IGUI_ALifeRU_7905643af471a7")), go = "guns" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ecc74cb45ef57b") or getText("IGUI_ALifeRU_ecc74cb45ef57b")), go = "lot" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f01f79bed52462") or getText("IGUI_ALifeRU_f01f79bed52462")), go = "else_n" } } },
        guns = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_268641e75af33f") or getText("IGUI_ALifeRU_268641e75af33f")) }, finish = { afterMs = 3000 } },
        lot = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_9f275725bae724") or getText("IGUI_ALifeRU_9f275725bae724")) }, finish = { afterMs = 3000 } },
        else_n = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_cd20e21c66a2ef") or getText("IGUI_ALifeRU_cd20e21c66a2ef")) }, effect = { rep = 1 }, finish = { afterMs = 3000 } },
      } },

    { id = "law_car_any", who = { blocs = { "law" } }, stance = { "friendly", "neutral", "careful" }, tab = "info", weight = 1, cooldownHours = 24,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4f7c3927276e50") or getText("IGUI_ALifeRU_4f7c3927276e50")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_2e9db2fa06aeda") or getText("IGUI_ALifeRU_2e9db2fa06aeda")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_29213d741198ed") or getText("IGUI_ALifeRU_29213d741198ed")), go = "cruiser" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_020b877dc9b05d") or getText("IGUI_ALifeRU_020b877dc9b05d")), go = "thanks" } } },
        cruiser = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_66892c47a1062e") or getText("IGUI_ALifeRU_66892c47a1062e")) }, emote = "laugh", finish = { afterMs = 3000 } },
        thanks = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_54a266f503c230") or getText("IGUI_ALifeRU_54a266f503c230")) }, finish = { afterMs = 3000 } },
      } },

    { id = "law_dead_known_any", who = { blocs = { "law" } }, stance = { "friendly", "neutral" }, tab = "ask", weight = 1, cooldownHours = 72,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a826dcc481131f") or getText("IGUI_ALifeRU_a826dcc481131f")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_23fe66a75581c8") or getText("IGUI_ALifeRU_23fe66a75581c8")) }, emote = "look_away", choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_09e2cdefb03bf6") or getText("IGUI_ALifeRU_09e2cdefb03bf6")), go = "handle" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_73597928f356c5") or getText("IGUI_ALifeRU_73597928f356c5")), go = "awful" } } },
        handle = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_95cc1b4a55b139") or getText("IGUI_ALifeRU_95cc1b4a55b139")) }, finish = { afterMs = 3000 } },
        awful = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a6588f744bca4e") or getText("IGUI_ALifeRU_a6588f744bca4e")) }, finish = { afterMs = 3000 } },
      } },

    { id = "law_order_follow_any", who = { blocs = { "law" } }, stance = { "friendly", "neutral", "careful" }, tab = "order", weight = 1, cooldownHours = 6,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_6d5da5cb879a7f") or getText("IGUI_ALifeRU_6d5da5cb879a7f")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_0fe66151728777") or getText("IGUI_ALifeRU_0fe66151728777")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_9f41c47e5185ce") or getText("IGUI_ALifeRU_9f41c47e5185ce")), go = "tell" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_7de8c828a68b01") or getText("IGUI_ALifeRU_7de8c828a68b01")), go = "trust", need = { rep = 30 } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_321600d7bc86a4") or getText("IGUI_ALifeRU_321600d7bc86a4")), go = "suit" } } },
        tell = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_76dc3384e3f347") or getText("IGUI_ALifeRU_76dc3384e3f347")) }, effect = { rep = 1 }, finish = { afterMs = 3000 } },
        trust = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_437aef9c4e2922") or getText("IGUI_ALifeRU_437aef9c4e2922")) }, effect = { rep = 2 }, finish = { afterMs = 3000, mood = "warm" } },
        suit = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_7f3ac2645759b9") or getText("IGUI_ALifeRU_7f3ac2645759b9")) }, finish = { afterMs = 3000 } },
      } },

    { id = "law_order_leave_any", who = { blocs = { "law" } }, stance = { "neutral", "careful" }, tab = "order", weight = 1, cooldownHours = 6,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_2d0ddf4d0a2fee") or getText("IGUI_ALifeRU_2d0ddf4d0a2fee")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f83fff7c5214e6") or getText("IGUI_ALifeRU_f83fff7c5214e6")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ea888bc31469b0") or getText("IGUI_ALifeRU_ea888bc31469b0")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_578da64591d27b") or getText("IGUI_ALifeRU_578da64591d27b")), go = "please" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c7f087efde77e3") or getText("IGUI_ALifeRU_c7f087efde77e3")), go = "first" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_7bf8772eda87da") or getText("IGUI_ALifeRU_7bf8772eda87da")), go = "share", need = { rep = 15 } } } },
        please = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_11e577ff6e45f9") or getText("IGUI_ALifeRU_11e577ff6e45f9")) }, emote = "shrug", finish = { afterMs = 3000 } },
        first = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_14d6d0a659cd1d") or getText("IGUI_ALifeRU_14d6d0a659cd1d")) }, finish = { afterMs = 2500, mood = "cold" } },
        share = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_aa044435000a7c") or getText("IGUI_ALifeRU_aa044435000a7c")) }, effect = { rep = 3, contact = "self" }, finish = { afterMs = 3000, mood = "warm" } },
      } },

    { id = "law_hostage_any", who = { blocs = { "law" } }, days = { 7, 100000 }, stance = { "neutral", "careful" }, tab = "info", weight = 1, cooldownHours = 48,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_2b08b976c98e9d") or getText("IGUI_ALifeRU_2b08b976c98e9d")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_dfa4cb765c22b4") or getText("IGUI_ALifeRU_dfa4cb765c22b4")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_8f17af8dda7690") or getText("IGUI_ALifeRU_8f17af8dda7690")), go = "find" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_3099bdc27c5426") or getText("IGUI_ALifeRU_3099bdc27c5426")), go = "who" } } },
        find = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_618af3e3c4fcf7") or getText("IGUI_ALifeRU_618af3e3c4fcf7")) }, effect = { contact = "self" }, finish = { afterMs = 3000 } },
        who = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_7dbbe9d81a2d6b") or getText("IGUI_ALifeRU_7dbbe9d81a2d6b")) }, finish = { afterMs = 3000 } },
      } },

    { id = "law_cordon_any", who = { blocs = { "law" } }, days = { 7, 100000 }, stance = { "friendly", "neutral", "careful" }, tab = "info", weight = 1, cooldownHours = 48,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b0cd7a46241e40") or getText("IGUI_ALifeRU_b0cd7a46241e40")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_78aa6851715d6b") or getText("IGUI_ALifeRU_78aa6851715d6b")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_5ff6211cec57f8") or getText("IGUI_ALifeRU_5ff6211cec57f8")), go = "made" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ad3a934edb0643") or getText("IGUI_ALifeRU_ad3a934edb0643")), go = "try" } } },
        made = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_df2fd7e28c484d") or getText("IGUI_ALifeRU_df2fd7e28c484d")) }, emote = "smile", finish = { afterMs = 3000 } },
        try = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_dbc00a5ae8f840") or getText("IGUI_ALifeRU_dbc00a5ae8f840")) }, emote = "laugh", finish = { afterMs = 3000, mood = "warm" } },
      } },

    { id = "law_ask_shift_any", who = { blocs = { "law" } }, stance = { "friendly", "neutral" }, tab = "ask", weight = 1, cooldownHours = 24,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b482ec41001834") or getText("IGUI_ALifeRU_b482ec41001834")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_43912ced98a96e") or getText("IGUI_ALifeRU_43912ced98a96e")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_5619b72dc4a312") or getText("IGUI_ALifeRU_5619b72dc4a312")), go = "watch", need = { rep = 15 } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_5538cdfa9e9c8e") or getText("IGUI_ALifeRU_5538cdfa9e9c8e")), go = "burn" } } },
        watch = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c1f1b028e0eb6b") or getText("IGUI_ALifeRU_c1f1b028e0eb6b")) }, effect = { rep = 4, memory = "law_took_watch" }, finish = { afterMs = 3000, mood = "warm" } },
        burn = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_dbe89789c13082") or getText("IGUI_ALifeRU_dbe89789c13082")) }, finish = { afterMs = 3000 } },
      } },

    { id = "law_task_letter_d60", who = { blocs = { "law" } }, days = { 60, 100000 }, stance = { "friendly", "neutral" }, tab = "task", weight = 1, cooldownHours = 2,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_e88a7e259b5560") or getText("IGUI_ALifeRU_e88a7e259b5560")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_896df088ceb8c5") or getText("IGUI_ALifeRU_896df088ceb8c5")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_bcecc558d04148") or getText("IGUI_ALifeRU_bcecc558d04148")), go = "take", need = { notFlag = "law_t_letter60" }, effect = { task = { id = "deliver" }, memory = "law_t_letter60" } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ed355a2fad22c3") or getText("IGUI_ALifeRU_ed355a2fad22c3")), go = "active", need = { taskActive = "deliver" } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f98dc898f993bc") or getText("IGUI_ALifeRU_f98dc898f993bc")), go = "done", need = { taskDone = "deliver", notFlag = "law_t_letter60_paid" } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_da1260f8d81e21") or getText("IGUI_ALifeRU_da1260f8d81e21")), go = "no" } } },
        take = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_8284042891f0a8") or getText("IGUI_ALifeRU_8284042891f0a8")) }, emote = "laugh", finish = { afterMs = 3000 } },
        active = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_1d706c3335f5ca") or getText("IGUI_ALifeRU_1d706c3335f5ca")) }, finish = { afterMs = 3000 } },
        done = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_9867053f9d9c94") or getText("IGUI_ALifeRU_9867053f9d9c94")) }, emote = "cry", choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_5bf4acaff4c267") or getText("IGUI_ALifeRU_5bf4acaff4c267")), go = "pay" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_0188a30b5e90d3") or getText("IGUI_ALifeRU_0188a30b5e90d3")), go = "pay", effect = { negotiate = { skill = "charm", dc = 10, win = "paybig", lose = "payless" } } } } },
        pay = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_38b67760881f86") or getText("IGUI_ALifeRU_38b67760881f86")) }, effect = { reward = "meds", memory = "law_t_letter60_paid", rep = 5 }, finish = { afterMs = 3000, mood = "warm" } },
        paybig = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_349ff1b5ad95c2") or getText("IGUI_ALifeRU_349ff1b5ad95c2")) }, effect = { reward = "outpost_coords", give = { item = "Base.Bandage", count = 2 }, memory = "law_t_letter60_paid", rep = 5 }, finish = { afterMs = 3000, mood = "warm" } },
        payless = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f1f0c68fb22bfa") or getText("IGUI_ALifeRU_f1f0c68fb22bfa")) }, effect = { reward = "meds", memory = "law_t_letter60_paid" }, finish = { afterMs = 3000 } },
        no = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_406bc76095aafc") or getText("IGUI_ALifeRU_406bc76095aafc")) }, finish = { afterMs = 3000 } },
      } },

    { id = "law_order_door_d30", who = { blocs = { "law" } }, days = { 30, 100000 }, stance = { "friendly", "neutral" }, tab = "order", weight = 1, cooldownHours = 6,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_bc42904c873e00") or getText("IGUI_ALifeRU_bc42904c873e00")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_6c7916226a28d3") or getText("IGUI_ALifeRU_6c7916226a28d3")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_408d200fd5a6fc") or getText("IGUI_ALifeRU_408d200fd5a6fc")), go = "two" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_496a75ec006052") or getText("IGUI_ALifeRU_496a75ec006052")), go = "leave" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ad1f5179cd3ad9") or getText("IGUI_ALifeRU_ad1f5179cd3ad9")), go = "never" } } },
        two = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_cb66c423067c44") or getText("IGUI_ALifeRU_cb66c423067c44")) }, effect = { rep = 1 }, finish = { afterMs = 3000 } },
        leave = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f42d5d88272a9f") or getText("IGUI_ALifeRU_f42d5d88272a9f")) }, emote = "sigh", finish = { afterMs = 3000 } },
        never = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_69004ccc3df5d9") or getText("IGUI_ALifeRU_69004ccc3df5d9")) }, finish = { afterMs = 3000 } },
      } },

    { id = "law_groups_d14", who = { blocs = { "law" } }, days = { 14, 100000 }, stance = { "friendly", "neutral", "careful" }, tab = "info", weight = 1, cooldownHours = 24,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_80823c154c94ab") or getText("IGUI_ALifeRU_80823c154c94ab")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_7dba5540990f03") or getText("IGUI_ALifeRU_7dba5540990f03")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f4cc61aa513144") or getText("IGUI_ALifeRU_f4cc61aa513144")), go = "decent", need = { rep = 15 } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_5f6871a486a3c1") or getText("IGUI_ALifeRU_5f6871a486a3c1")), go = "avoid" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c82623a9021e97") or getText("IGUI_ALifeRU_c82623a9021e97")), go = "faction" } } },
        decent = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_e8a0b2cfda5eab") or getText("IGUI_ALifeRU_e8a0b2cfda5eab")) }, effect = { reward = "info" }, finish = { afterMs = 3000, mood = "warm" } },
        avoid = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_d336df40180de5") or getText("IGUI_ALifeRU_d336df40180de5")) }, finish = { afterMs = 3000 } },
        faction = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_1f3bdd3a4d4c80") or getText("IGUI_ALifeRU_1f3bdd3a4d4c80")) }, emote = "laugh", finish = { afterMs = 3000 } },
      } },

    { id = "law_srt_join_d7", who = { blocs = { "law" }, factions = { "alife_ksp_srt" } }, days = { 7, 100000 }, stance = { "neutral", "careful" }, tab = "ask", weight = 1, cooldownHours = 48,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_8ba1ae918e1b9a") or getText("IGUI_ALifeRU_8ba1ae918e1b9a")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_6d6645500e9e1a") or getText("IGUI_ALifeRU_6d6645500e9e1a")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b0a63030a67922") or getText("IGUI_ALifeRU_b0a63030a67922")), go = "before", need = { profession = "police" } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a5a6cfc3f0bb4c") or getText("IGUI_ALifeRU_a5a6cfc3f0bb4c")), go = "soldier", need = { profession = "veteran" } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_d12c803ffb9515") or getText("IGUI_ALifeRU_d12c803ffb9515")), go = "teach" } } },
        before = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ac1d3cb54e52af") or getText("IGUI_ALifeRU_ac1d3cb54e52af")) }, effect = { rep = 4 }, finish = { afterMs = 3000, mood = "warm" } },
        soldier = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_6b1caf49ae539b") or getText("IGUI_ALifeRU_6b1caf49ae539b")) }, effect = { rep = 4 }, finish = { afterMs = 3000, mood = "warm" } },
        teach = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_e4a903132b48f0") or getText("IGUI_ALifeRU_e4a903132b48f0")) }, effect = { rep = 2 }, finish = { afterMs = 3000 } },
      } }
  },
}
