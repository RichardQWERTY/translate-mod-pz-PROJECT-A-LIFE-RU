return {
  bloc = "law",
  lines = {},
  trees = {
    { id = "law_city_news_d14", who = { blocs = { "law" } }, days = { 14, 30 }, stance = { "friendly", "neutral", "careful" }, tab = "ask", weight = 2, cooldownHours = 12,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ec0a2396c0abea") or getText("IGUI_ALifeRU_ec0a2396c0abea")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a476fd43e76d90") or getText("IGUI_ALifeRU_a476fd43e76d90")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_0d11677064bdc9") or getText("IGUI_ALifeRU_0d11677064bdc9")), go = "why" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_971494f3d35c5e") or getText("IGUI_ALifeRU_971494f3d35c5e")), go = "track" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_84e1bcf0cf2005") or getText("IGUI_ALifeRU_84e1bcf0cf2005")), go = "good" } } },
        why = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_60e9da571a9d51") or getText("IGUI_ALifeRU_60e9da571a9d51")) }, finish = { afterMs = 3000 } },
        track = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_6c92d1f5ced010") or getText("IGUI_ALifeRU_6c92d1f5ced010")) }, emote = "sigh", finish = { afterMs = 3000 } },
        good = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_438d08b61c79a4") or getText("IGUI_ALifeRU_438d08b61c79a4")) }, emote = "smile", finish = { afterMs = 3000, mood = "warm" } },
      } },

    { id = "law_still_cop_d14", who = { blocs = { "law" } }, days = { 14, 30 }, stance = { "friendly", "neutral", "careful" }, tab = "ask", weight = 2, cooldownHours = 24,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ba942bd905cc45") or getText("IGUI_ALifeRU_ba942bd905cc45")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_522c7471155775") or getText("IGUI_ALifeRU_522c7471155775")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_be9e835396ae19") or getText("IGUI_ALifeRU_be9e835396ae19")), go = "good" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_6f303eae8bf37f") or getText("IGUI_ALifeRU_6f303eae8bf37f")), go = "look" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_877253eef16c55") or getText("IGUI_ALifeRU_877253eef16c55")), go = "off" } } },
        good = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_6a0797d5887f90") or getText("IGUI_ALifeRU_6a0797d5887f90")) }, finish = { afterMs = 3000 } },
        look = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_2bb91066a48026") or getText("IGUI_ALifeRU_2bb91066a48026")) }, emote = "look_away", finish = { afterMs = 3000 } },
        off = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_fb07d7a02e9cdf") or getText("IGUI_ALifeRU_fb07d7a02e9cdf")) }, finish = { afterMs = 3000 } },
      } },

    { id = "law_outpost_where_d14", who = { blocs = { "law" } }, days = { 14, 30 }, stance = { "friendly", "neutral", "careful" }, tab = "ask", weight = 2, cooldownHours = 24,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f9776f0c6ff395") or getText("IGUI_ALifeRU_f9776f0c6ff395")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_1f30ac2edc384b") or getText("IGUI_ALifeRU_1f30ac2edc384b")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_e0e5acf7c88900") or getText("IGUI_ALifeRU_e0e5acf7c88900")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_bbf7f3758cad41") or getText("IGUI_ALifeRU_bbf7f3758cad41")), go = "trade", need = { rep = 20 } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c9eb47c0fffdd9") or getText("IGUI_ALifeRU_c9eb47c0fffdd9")), go = "alone" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_7f43a324cf46b3") or getText("IGUI_ALifeRU_7f43a324cf46b3")), go = "curious" } } },
        trade = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_06736582a71463") or getText("IGUI_ALifeRU_06736582a71463")) }, effect = { contact = "outpost", rep = 2 }, finish = { afterMs = 3000, mood = "warm" } },
        alone = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_df130b33db083a") or getText("IGUI_ALifeRU_df130b33db083a")) }, effect = { contact = "outpost", memory = "law_outpost_vouched" }, finish = { afterMs = 3000, mood = "warm" } },
        curious = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_422c2f153377c7") or getText("IGUI_ALifeRU_422c2f153377c7")) }, finish = { afterMs = 2500, mood = "cold" } },
      } },

    { id = "law_safe_place_d14", who = { blocs = { "law" } }, days = { 14, 30 }, stance = { "friendly", "neutral" }, tab = "info", weight = 1, cooldownHours = 24,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_3759d90310fc0f") or getText("IGUI_ALifeRU_3759d90310fc0f")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c1865ac569e3db") or getText("IGUI_ALifeRU_c1865ac569e3db")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c24ac208b077ab") or getText("IGUI_ALifeRU_c24ac208b077ab")), go = "mark", need = { rep = 10 } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a8b0b77fd5b1c9") or getText("IGUI_ALifeRU_a8b0b77fd5b1c9")), go = "why" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_e1a74b85f851d2") or getText("IGUI_ALifeRU_e1a74b85f851d2")), go = "strangers" } } },
        mark = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_94b4616633bc19") or getText("IGUI_ALifeRU_94b4616633bc19")) }, effect = { contact = "outpost" }, finish = { afterMs = 3000, mood = "warm" } },
        why = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_15c4d1f6ac78cd") or getText("IGUI_ALifeRU_15c4d1f6ac78cd")) }, finish = { afterMs = 3000 } },
        strangers = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c3c1e6d4392347") or getText("IGUI_ALifeRU_c3c1e6d4392347")) }, finish = { afterMs = 3000 } },
      } },

    { id = "law_task_scout_d14", who = { blocs = { "law" } }, days = { 14, 30 }, stance = { "friendly", "neutral", "careful" }, tab = "task", weight = 2, cooldownHours = 2,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4f6b239c96c761") or getText("IGUI_ALifeRU_4f6b239c96c761")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_5d727fa465d687") or getText("IGUI_ALifeRU_5d727fa465d687")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ca90bb1dc7a3f7") or getText("IGUI_ALifeRU_ca90bb1dc7a3f7")), go = "take", need = { notFlag = "law_t_scout14" }, effect = { task = { id = "scout_outpost" }, memory = "law_t_scout14" } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_bfeba1b2b3bd14") or getText("IGUI_ALifeRU_bfeba1b2b3bd14")), go = "active", need = { taskActive = "scout_outpost" } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_51ead5ead470d1") or getText("IGUI_ALifeRU_51ead5ead470d1")), go = "done", need = { taskDone = "scout_outpost", notFlag = "law_t_scout14_paid" } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_6ac3e94ef1f769") or getText("IGUI_ALifeRU_6ac3e94ef1f769")), go = "why" } } },
        why = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_02ce12019ea017") or getText("IGUI_ALifeRU_02ce12019ea017")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_307b03fc4be913") or getText("IGUI_ALifeRU_307b03fc4be913")), go = "take", need = { notFlag = "law_t_scout14" }, effect = { task = { id = "scout_outpost" }, memory = "law_t_scout14" } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a681091ea194e7") or getText("IGUI_ALifeRU_a681091ea194e7")), go = "no" } } },
        take = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_febd14ca2f34fe") or getText("IGUI_ALifeRU_febd14ca2f34fe")) }, finish = { afterMs = 3000 } },
        active = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_97a860f8d984e3") or getText("IGUI_ALifeRU_97a860f8d984e3")) }, finish = { afterMs = 3000 } },
        done = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_50537d7dcab5a5") or getText("IGUI_ALifeRU_50537d7dcab5a5")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a2a744edef13c6") or getText("IGUI_ALifeRU_a2a744edef13c6")), go = "pay" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_8b80590fb18cb2") or getText("IGUI_ALifeRU_8b80590fb18cb2")), go = "pay", effect = { negotiate = { skill = "charm", dc = 13, win = "paybig", lose = "payless" } } } } },
        pay = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_5d13d999eb74d4") or getText("IGUI_ALifeRU_5d13d999eb74d4")) }, effect = { reward = "info", memory = "law_t_scout14_paid", rep = 3 }, finish = { afterMs = 3000, mood = "warm" } },
        paybig = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_25a0aa0b833f46") or getText("IGUI_ALifeRU_25a0aa0b833f46")) }, effect = { reward = "outpost_coords", memory = "law_t_scout14_paid", rep = 4 }, finish = { afterMs = 3000, mood = "warm" } },
        payless = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c36ab166835a3e") or getText("IGUI_ALifeRU_c36ab166835a3e")) }, effect = { reward = "info", memory = "law_t_scout14_paid" }, finish = { afterMs = 3000 } },
        no = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_09bdc1896a97af") or getText("IGUI_ALifeRU_09bdc1896a97af")) }, finish = { afterMs = 2500, mood = "cold" } },
      } },

    { id = "law_task_deliver_d14", who = { blocs = { "law" } }, days = { 14, 30 }, stance = { "friendly", "neutral" }, tab = "task", weight = 1, cooldownHours = 2,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_514e41247580df") or getText("IGUI_ALifeRU_514e41247580df")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_48c6188880a654") or getText("IGUI_ALifeRU_48c6188880a654")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_fdafd33172c271") or getText("IGUI_ALifeRU_fdafd33172c271")), go = "take", need = { notFlag = "law_t_deliver14" }, effect = { task = { id = "deliver" }, memory = "law_t_deliver14" } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_9a7366a315a9df") or getText("IGUI_ALifeRU_9a7366a315a9df")), go = "active", need = { taskActive = "deliver" } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4b1332b03fc708") or getText("IGUI_ALifeRU_4b1332b03fc708")), go = "done", need = { taskDone = "deliver", notFlag = "law_t_deliver14_paid" } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_3dd3a6557b76b8") or getText("IGUI_ALifeRU_3dd3a6557b76b8")), go = "what" } } },
        what = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_6714e834ca6f7c") or getText("IGUI_ALifeRU_6714e834ca6f7c")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ea684a3727579a") or getText("IGUI_ALifeRU_ea684a3727579a")), go = "take", need = { notFlag = "law_t_deliver14" }, effect = { task = { id = "deliver" }, memory = "law_t_deliver14" } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_0e776af59d208e") or getText("IGUI_ALifeRU_0e776af59d208e")), go = "no" } } },
        take = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ae7bf069d30989") or getText("IGUI_ALifeRU_ae7bf069d30989")) }, finish = { afterMs = 3000 } },
        active = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_5afb33c698bb37") or getText("IGUI_ALifeRU_5afb33c698bb37")) }, finish = { afterMs = 3000 } },
        done = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_6ddf527a5fba7e") or getText("IGUI_ALifeRU_6ddf527a5fba7e")) }, emote = "smile", choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_e73a34305143df") or getText("IGUI_ALifeRU_e73a34305143df")), go = "pay" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4e72dd18dc57be") or getText("IGUI_ALifeRU_4e72dd18dc57be")), go = "pay", effect = { negotiate = { skill = "charm", dc = 11, win = "paybig", lose = "payless" } } } } },
        pay = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_38101e6dde974a") or getText("IGUI_ALifeRU_38101e6dde974a")) }, effect = { reward = "food_small", memory = "law_t_deliver14_paid", rep = 4 }, finish = { afterMs = 3000, mood = "warm" } },
        paybig = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_44895b8144c609") or getText("IGUI_ALifeRU_44895b8144c609")) }, effect = { reward = "ammo_small", memory = "law_t_deliver14_paid", rep = 4 }, finish = { afterMs = 3000, mood = "warm" } },
        payless = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_08bd8d987329f1") or getText("IGUI_ALifeRU_08bd8d987329f1")) }, effect = { reward = "food_small", memory = "law_t_deliver14_paid" }, finish = { afterMs = 3000 } },
        no = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_78cc4e97b2bb76") or getText("IGUI_ALifeRU_78cc4e97b2bb76")) }, finish = { afterMs = 2500, mood = "cold" } },
      } },

    { id = "law_task_meds_d14", who = { blocs = { "law" } }, days = { 14, 30 }, stance = { "friendly", "neutral", "careful" }, tab = "task", weight = 1, cooldownHours = 2,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_1df7b9bf65dba4") or getText("IGUI_ALifeRU_1df7b9bf65dba4")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_3f476a300fdf26") or getText("IGUI_ALifeRU_3f476a300fdf26")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ead145e2217a3a") or getText("IGUI_ALifeRU_ead145e2217a3a")), go = "take", need = { notFlag = "law_t_med14" }, effect = { task = { id = "medicine" }, memory = "law_t_med14" } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_9812f616b1ebb3") or getText("IGUI_ALifeRU_9812f616b1ebb3")), go = "active", need = { taskActive = "medicine" } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a4c9d962e513a9") or getText("IGUI_ALifeRU_a4c9d962e513a9")), go = "done", need = { taskDone = "medicine", notFlag = "law_t_med14_paid" } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_8985ce7d8737ef") or getText("IGUI_ALifeRU_8985ce7d8737ef")), go = "show" } } },
        show = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_734b7fa4ceb503") or getText("IGUI_ALifeRU_734b7fa4ceb503")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_bb6f739a992a7a") or getText("IGUI_ALifeRU_bb6f739a992a7a")), go = "take", need = { notFlag = "law_t_med14" }, effect = { task = { id = "medicine" }, memory = "law_t_med14" } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_43a12d8fadc170") or getText("IGUI_ALifeRU_43a12d8fadc170")), go = "no" } } },
        take = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f39e5fbe595dae") or getText("IGUI_ALifeRU_f39e5fbe595dae")) }, finish = { afterMs = 3000 } },
        active = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_066a22be7b398c") or getText("IGUI_ALifeRU_066a22be7b398c")) }, emote = "scared", finish = { afterMs = 3000 } },
        done = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a10d63f74ea5ad") or getText("IGUI_ALifeRU_a10d63f74ea5ad")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_942c0591106ea7") or getText("IGUI_ALifeRU_942c0591106ea7")), go = "pay" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ddd3a0e469e330") or getText("IGUI_ALifeRU_ddd3a0e469e330")), go = "pay", effect = { negotiate = { skill = "charm", dc = 12, win = "paybig", lose = "payless" } } } } },
        pay = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_01b10af71f723a") or getText("IGUI_ALifeRU_01b10af71f723a")) }, effect = { reward = "ammo_small", memory = "law_t_med14_paid", rep = 5 }, finish = { afterMs = 3000, mood = "warm" } },
        paybig = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_0a21aaf114fc2c") or getText("IGUI_ALifeRU_0a21aaf114fc2c")) }, effect = { reward = "pistol_m9", memory = "law_t_med14_paid", rep = 5 }, finish = { afterMs = 3000, mood = "warm" } },
        payless = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_571a4efb43de5a") or getText("IGUI_ALifeRU_571a4efb43de5a")) }, effect = { reward = "ammo_small", memory = "law_t_med14_paid" }, finish = { afterMs = 3000 } },
        no = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_74e2bb9e917618") or getText("IGUI_ALifeRU_74e2bb9e917618")) }, emote = "look_away", finish = { afterMs = 2500, mood = "cold" } },
      } },

    { id = "law_task_escort_d14", who = { blocs = { "law" } }, days = { 14, 30 }, stance = { "friendly", "neutral", "careful" }, tab = "task", weight = 1, cooldownHours = 2,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_91871d076d17f8") or getText("IGUI_ALifeRU_91871d076d17f8")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4f814fc59ecb97") or getText("IGUI_ALifeRU_4f814fc59ecb97")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_19bfde2fbb9227") or getText("IGUI_ALifeRU_19bfde2fbb9227")), go = "take", need = { notFlag = "law_t_escort14" }, effect = { task = { id = "escort_short" }, memory = "law_t_escort14" } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_2bbb9b74c39c39") or getText("IGUI_ALifeRU_2bbb9b74c39c39")), go = "active", need = { taskActive = "escort_short" } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_61998d8b5ae7ca") or getText("IGUI_ALifeRU_61998d8b5ae7ca")), go = "done", need = { taskDone = "escort_short", notFlag = "law_t_escort14_paid" } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_3d437677dd4dce") or getText("IGUI_ALifeRU_3d437677dd4dce")), go = "last" } } },
        last = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_6ab7aea611080b") or getText("IGUI_ALifeRU_6ab7aea611080b")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_0430bd6b465937") or getText("IGUI_ALifeRU_0430bd6b465937")), go = "take", need = { notFlag = "law_t_escort14" }, effect = { task = { id = "escort_short" }, memory = "law_t_escort14" } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b0a3973f726237") or getText("IGUI_ALifeRU_b0a3973f726237")), go = "no" } } },
        take = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_40854de38918a2") or getText("IGUI_ALifeRU_40854de38918a2")) }, finish = { afterMs = 3000 } },
        active = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_25b2e9455ac040") or getText("IGUI_ALifeRU_25b2e9455ac040")) }, finish = { afterMs = 3000 } },
        done = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_359e8f5e7450b7") or getText("IGUI_ALifeRU_359e8f5e7450b7")) }, emote = "smile", choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_7a1997709d3031") or getText("IGUI_ALifeRU_7a1997709d3031")), go = "pay" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_abfe3048dd22e6") or getText("IGUI_ALifeRU_abfe3048dd22e6")), go = "pay", effect = { negotiate = { skill = "charm", dc = 14, win = "paybig", lose = "payless" } } } } },
        pay = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_8b23ce8009f675") or getText("IGUI_ALifeRU_8b23ce8009f675")) }, effect = { reward = "tools", memory = "law_t_escort14_paid", rep = 4 }, finish = { afterMs = 3000, mood = "warm" } },
        paybig = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_175b166f3a57b3") or getText("IGUI_ALifeRU_175b166f3a57b3")) }, effect = { reward = "pistol_1911", memory = "law_t_escort14_paid", rep = 4 }, finish = { afterMs = 3000, mood = "warm" } },
        payless = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_49354806946cfe") or getText("IGUI_ALifeRU_49354806946cfe")) }, effect = { reward = "tools", memory = "law_t_escort14_paid" }, finish = { afterMs = 3000 } },
        no = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_bd27345ea680d3") or getText("IGUI_ALifeRU_bd27345ea680d3")) }, finish = { afterMs = 3000 } },
      } },

    { id = "law_task_fuel_d14", who = { blocs = { "law" } }, days = { 14, 30 }, stance = { "friendly", "neutral" }, tab = "task", weight = 1, cooldownHours = 2,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_17731f8b34b540") or getText("IGUI_ALifeRU_17731f8b34b540")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_50aeb9c2587e76") or getText("IGUI_ALifeRU_50aeb9c2587e76")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4554ed09866867") or getText("IGUI_ALifeRU_4554ed09866867")), go = "take", need = { notFlag = "law_t_fuel14" }, effect = { task = { id = "fetch_item", item = "Base.PetrolCan", count = 1 }, memory = "law_t_fuel14" } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_bbbb85c6cdcafb") or getText("IGUI_ALifeRU_bbbb85c6cdcafb")), go = "active", need = { taskActive = "fetch_item" } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_61eb2fcd73355a") or getText("IGUI_ALifeRU_61eb2fcd73355a")), go = "done", need = { taskDone = "fetch_item", notFlag = "law_t_fuel14_paid" } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_29f6696f048ed5") or getText("IGUI_ALifeRU_29f6696f048ed5")), go = "hard" } } },
        hard = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_72b094e00f8d62") or getText("IGUI_ALifeRU_72b094e00f8d62")) }, finish = { afterMs = 3000 } },
        take = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_80bd01c63ef749") or getText("IGUI_ALifeRU_80bd01c63ef749")) }, finish = { afterMs = 3000 } },
        active = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ec98a8512423e7") or getText("IGUI_ALifeRU_ec98a8512423e7")) }, finish = { afterMs = 3000 } },
        done = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_584c1eaffdee72") or getText("IGUI_ALifeRU_584c1eaffdee72")) }, emote = "laugh", choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c2947a1c029461") or getText("IGUI_ALifeRU_c2947a1c029461")), go = "pay" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_7363fbf70f400f") or getText("IGUI_ALifeRU_7363fbf70f400f")), go = "pay", effect = { negotiate = { skill = "charm", dc = 12, win = "paybig", lose = "payless" } } } } },
        pay = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_bd120791c37fb8") or getText("IGUI_ALifeRU_bd120791c37fb8")) }, effect = { reward = "food_small", memory = "law_t_fuel14_paid", rep = 4 }, finish = { afterMs = 3000, mood = "warm" } },
        paybig = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_8b2f5f40500e6b") or getText("IGUI_ALifeRU_8b2f5f40500e6b")) }, effect = { reward = "ammo_small", give = { item = "Base.CannedChili", count = 1 }, memory = "law_t_fuel14_paid", rep = 4 }, finish = { afterMs = 3000, mood = "warm" } },
        payless = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f15050c7801aa8") or getText("IGUI_ALifeRU_f15050c7801aa8")) }, effect = { reward = "food_small", memory = "law_t_fuel14_paid" }, finish = { afterMs = 3000 } },
      } },

    { id = "law_trade_guns_d14", who = { blocs = { "law" } }, days = { 14, 30 }, stance = { "friendly", "neutral" }, tab = "trade", weight = 1, cooldownHours = 12,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_0ade0b15e94c87") or getText("IGUI_ALifeRU_0ade0b15e94c87")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_bde0b3ff212ee2") or getText("IGUI_ALifeRU_bde0b3ff212ee2")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_dc13f2d653f70e") or getText("IGUI_ALifeRU_dc13f2d653f70e")), go = "anti", need = { item = "Base.Antibiotics", count = 2 }, effect = { take = { item = "Base.Antibiotics", count = 2 }, reward = "pistol_m9" } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b509741839806c") or getText("IGUI_ALifeRU_b509741839806c")), go = "food", need = { item = "Base.Whiskey", count = 1 }, effect = { take = { item = "Base.Whiskey", count = 1 }, reward = "pistol_m9" } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_44ea4ca004ef69") or getText("IGUI_ALifeRU_44ea4ca004ef69")), go = "why" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ecf723a9de7402") or getText("IGUI_ALifeRU_ecf723a9de7402")), go = "rich" } } },
        anti = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_88422723846cd3") or getText("IGUI_ALifeRU_88422723846cd3")) }, finish = { afterMs = 3000, mood = "warm" } },
        food = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_e4a3cf00b4ba05") or getText("IGUI_ALifeRU_e4a3cf00b4ba05")) }, emote = "laugh", finish = { afterMs = 3000, mood = "warm" } },
        why = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_aac018a365a947") or getText("IGUI_ALifeRU_aac018a365a947")) }, finish = { afterMs = 3000 } },
        rich = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_471d3d607fd709") or getText("IGUI_ALifeRU_471d3d607fd709")) }, finish = { afterMs = 3000 } },
      } },

    { id = "law_trade_shells_d14", who = { blocs = { "law" } }, days = { 14, 30 }, stance = { "friendly", "neutral", "careful" }, tab = "trade", weight = 1, cooldownHours = 6,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_bdf2133a11669d") or getText("IGUI_ALifeRU_bdf2133a11669d")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_2c323aef32c59e") or getText("IGUI_ALifeRU_2c323aef32c59e")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_9a7469fded0270") or getText("IGUI_ALifeRU_9a7469fded0270")), go = "dis", need = { item = "Base.Disinfectant", count = 1 }, effect = { take = { item = "Base.Disinfectant", count = 1 }, give = { item = "Base.ShotgunShellsBox", count = 1 } } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_345be1a2bd91ca") or getText("IGUI_ALifeRU_345be1a2bd91ca")), go = "pills", need = { item = "Base.Pills", count = 1 }, effect = { take = { item = "Base.Pills", count = 1 }, give = { item = "Base.ShotgunShellsBox", count = 1 } } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_0f8576c15a3f31") or getText("IGUI_ALifeRU_0f8576c15a3f31")), go = "bat", need = { item = "Base.Battery", count = 3 }, effect = { take = { item = "Base.Battery", count = 3 }, give = { item = "Base.ShotgunShellsBox", count = 1 } } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c22190d61e8572") or getText("IGUI_ALifeRU_c22190d61e8572")), go = "later" } } },
        dis = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_98d75226892e79") or getText("IGUI_ALifeRU_98d75226892e79")) }, finish = { afterMs = 3000, mood = "warm" } },
        pills = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4ddb7f965606b9") or getText("IGUI_ALifeRU_4ddb7f965606b9")) }, finish = { afterMs = 3000, mood = "warm" } },
        bat = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_3795ff5bd5cc6c") or getText("IGUI_ALifeRU_3795ff5bd5cc6c")) }, finish = { afterMs = 3000, mood = "warm" } },
        later = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_edaa48359ad13c") or getText("IGUI_ALifeRU_edaa48359ad13c")) }, finish = { afterMs = 3000 } },
      } },

    { id = "law_yard_d14", who = { blocs = { "law" } }, days = { 14, 30 }, stance = { "friendly", "neutral", "careful" }, tab = "info", weight = 1, cooldownHours = 24,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_78ca30e1e49bc9") or getText("IGUI_ALifeRU_78ca30e1e49bc9")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_1085fd80ba64d6") or getText("IGUI_ALifeRU_1085fd80ba64d6")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_7a0cdd5acec2bb") or getText("IGUI_ALifeRU_7a0cdd5acec2bb")), go = "out" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_54e6c0ccd53623") or getText("IGUI_ALifeRU_54e6c0ccd53623")), go = "recog" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f90146fb16e4a4") or getText("IGUI_ALifeRU_f90146fb16e4a4")), go = "talk" } } },
        out = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_7a849997b85083") or getText("IGUI_ALifeRU_7a849997b85083")) }, emote = "angry", finish = { afterMs = 3000 } },
        recog = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a8bddaed6eb2fb") or getText("IGUI_ALifeRU_a8bddaed6eb2fb")) }, effect = { memory = "law_knows_yard" }, finish = { afterMs = 3000 } },
        talk = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_efd3e4a5bb8b91") or getText("IGUI_ALifeRU_efd3e4a5bb8b91")) }, finish = { afterMs = 2500, mood = "cold" } },
      } },

    { id = "law_courthouse_why_d14", who = { blocs = { "law" }, factions = { "alife_courthouse" } }, days = { 14, 30 }, stance = { "neutral", "careful" }, tab = "ask", weight = 2, cooldownHours = 24,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_3670cde2385530") or getText("IGUI_ALifeRU_3670cde2385530")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_5eb1d672561fa3") or getText("IGUI_ALifeRU_5eb1d672561fa3")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_34697b3d4721ee") or getText("IGUI_ALifeRU_34697b3d4721ee")), go = "read" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_48d3bcbbb6be98") or getText("IGUI_ALifeRU_48d3bcbbb6be98")), go = "beauty" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_bb22aff6df923a") or getText("IGUI_ALifeRU_bb22aff6df923a")), go = "waste" } } },
        read = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b804bed01e1ccd") or getText("IGUI_ALifeRU_b804bed01e1ccd")) }, finish = { afterMs = 3000 } },
        beauty = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_446a5f64faf3b0") or getText("IGUI_ALifeRU_446a5f64faf3b0")) }, effect = { rep = 5 }, finish = { afterMs = 3000, mood = "warm" } },
        waste = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_1883e0e316aabc") or getText("IGUI_ALifeRU_1883e0e316aabc")) }, emote = "angry", finish = { afterMs = 2500, mood = "cold" } },
      } },

    { id = "law_courthouse_door_d14", who = { blocs = { "law" }, factions = { "alife_courthouse" } }, days = { 14, 30 }, stance = { "neutral", "careful" }, tab = "order", weight = 1, cooldownHours = 6,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_eda1a9fffddf4a") or getText("IGUI_ALifeRU_eda1a9fffddf4a")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4cf18f534cf9c1") or getText("IGUI_ALifeRU_4cf18f534cf9c1")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_d553552efa9c32") or getText("IGUI_ALifeRU_d553552efa9c32")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_0629989e5caf76") or getText("IGUI_ALifeRU_0629989e5caf76")), go = "shut", effect = { negotiate = { skill = "charm", dc = 14, win = "open", lose = "shut" } } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_41024d37e62d7a") or getText("IGUI_ALifeRU_41024d37e62d7a")), go = "hold", need = { rep = 25 } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_efcf2b38b488f5") or getText("IGUI_ALifeRU_efcf2b38b488f5")), go = "break_n" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_0b5a9a5088976f") or getText("IGUI_ALifeRU_0b5a9a5088976f")), go = "talk" } } },
        open = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_828253a3ff7408") or getText("IGUI_ALifeRU_828253a3ff7408")) }, effect = { rep = 3, memory = "law_courthouse_in" }, finish = { afterMs = 3000, mood = "warm" } },
        shut = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_bb7807d704c6c7") or getText("IGUI_ALifeRU_bb7807d704c6c7")) }, effect = { give = { item = "Base.Bandage", count = 1 } }, finish = { afterMs = 2500, mood = "cold" } },
        hold = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_912fdc7e346a96") or getText("IGUI_ALifeRU_912fdc7e346a96")) }, effect = { contact = "outpost", memory = "law_courthouse_in" }, finish = { afterMs = 3000, mood = "warm" } },
        break_n = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_0935b9f4be9720") or getText("IGUI_ALifeRU_0935b9f4be9720")) }, emote = "angry", finish = { afterMs = 2000, mood = "hostile" } },
        talk = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_0b840247925310") or getText("IGUI_ALifeRU_0b840247925310")) }, finish = { afterMs = 3000 } },
      } },

    { id = "law_courthouse_ledger_d14", who = { blocs = { "law" }, factions = { "alife_courthouse" } }, days = { 14, 100000 }, stance = { "neutral", "careful" }, tab = "info", weight = 1, cooldownHours = 24,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a81dfd1edc153d") or getText("IGUI_ALifeRU_a81dfd1edc153d")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_805ffe65d2d288") or getText("IGUI_ALifeRU_805ffe65d2d288")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b9854f71dcbea5") or getText("IGUI_ALifeRU_b9854f71dcbea5")), go = "me" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f3810aa1e3c6c2") or getText("IGUI_ALifeRU_f3810aa1e3c6c2")), go = "after" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_d3aedc7832f5b2") or getText("IGUI_ALifeRU_d3aedc7832f5b2")), go = "dont" } } },
        me = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_7782b558f91b38") or getText("IGUI_ALifeRU_7782b558f91b38")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_6f9663d045e7e8") or getText("IGUI_ALifeRU_6f9663d045e7e8")), go = "write" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_07c1dc7481c7ff") or getText("IGUI_ALifeRU_07c1dc7481c7ff")), go = "blank" } } },
        write = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_1a48914d40bc5e") or getText("IGUI_ALifeRU_1a48914d40bc5e")) }, emote = "smile", effect = { rep = 3, memory = "law_ledger_alive" }, finish = { afterMs = 3000, mood = "warm" } },
        blank = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ed43c6f10814be") or getText("IGUI_ALifeRU_ed43c6f10814be")) }, finish = { afterMs = 3000 } },
        after = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_16602409fa1384") or getText("IGUI_ALifeRU_16602409fa1384")) }, emote = "sigh", finish = { afterMs = 3000 } },
        dont = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4c4aa4aba7c877") or getText("IGUI_ALifeRU_4c4aa4aba7c877")) }, finish = { afterMs = 3000 } },
      } },

    { id = "law_lower_weapon_d14", who = { blocs = { "law" } }, days = { 14, 30 }, stance = { "neutral", "careful" }, tab = "order", weight = 2, cooldownHours = 1,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_80876a22344ecf") or getText("IGUI_ALifeRU_80876a22344ecf")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_1a0126fdab3db7") or getText("IGUI_ALifeRU_1a0126fdab3db7")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_7ffc6cfa53bf1d") or getText("IGUI_ALifeRU_7ffc6cfa53bf1d")), go = "alive" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_84ae7b535542ec") or getText("IGUI_ALifeRU_84ae7b535542ec")), go = "spook" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_dfdd6a54f16187") or getText("IGUI_ALifeRU_dfdd6a54f16187")), go = "lie" } } },
        alive = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f18361e4ab7a03") or getText("IGUI_ALifeRU_f18361e4ab7a03")) }, effect = { rep = 2 }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_7634e9607a8f86") or getText("IGUI_ALifeRU_7634e9607a8f86")), go = "low", effect = { rep = 2, memory = "law_lowered" } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_9089b2813a7e1a") or getText("IGUI_ALifeRU_9089b2813a7e1a")), go = "keep" } } },
        spook = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a9333272b90a60") or getText("IGUI_ALifeRU_a9333272b90a60")) }, effect = { rep = 1 }, finish = { afterMs = 3000 } },
        lie = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_658d06033f2765") or getText("IGUI_ALifeRU_658d06033f2765")) }, emote = "angry", effect = { rep = -3 }, finish = { afterMs = 2500, mood = "cold" } },
        low = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ca9f533f1fe9f8") or getText("IGUI_ALifeRU_ca9f533f1fe9f8")) }, emote = "smile", finish = { afterMs = 3000, mood = "warm" } },
        keep = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_e0f9422c5da1fa") or getText("IGUI_ALifeRU_e0f9422c5da1fa")) }, finish = { afterMs = 3000 } },
      } },

    { id = "law_test_others_d14", who = { blocs = { "law" } }, days = { 14, 30 }, stance = { "neutral", "careful" }, tab = "ask", weight = 1, cooldownHours = 24,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_92c5258cfd3a61") or getText("IGUI_ALifeRU_92c5258cfd3a61")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a1c1f0e76ca0bd") or getText("IGUI_ALifeRU_a1c1f0e76ca0bd")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_708c2d1bfe4993") or getText("IGUI_ALifeRU_708c2d1bfe4993")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_dea9f09c2e6078") or getText("IGUI_ALifeRU_dea9f09c2e6078")), go = "saw" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ab4004b2e5ea59") or getText("IGUI_ALifeRU_ab4004b2e5ea59")), go = "okay" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_bcbdad670d026c") or getText("IGUI_ALifeRU_bcbdad670d026c")), go = "swear", need = { rep = 25 } } } },
        saw = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_660f06e574942b") or getText("IGUI_ALifeRU_660f06e574942b")) }, emote = "angry", effect = { rep = -2 }, finish = { afterMs = 2500, mood = "cold" } },
        okay = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_9810d36f73dfc9") or getText("IGUI_ALifeRU_9810d36f73dfc9")) }, effect = { memory = "law_lied_others" }, finish = { afterMs = 3000 } },
        swear = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_015e5b2da9b091") or getText("IGUI_ALifeRU_015e5b2da9b091")) }, effect = { rep = 3, memory = "law_told_truth" }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a33e0a7e24c0a8") or getText("IGUI_ALifeRU_a33e0a7e24c0a8")), go = "lie" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_df6495c25b77a9") or getText("IGUI_ALifeRU_df6495c25b77a9")), go = "meet" } } },
        lie = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a25d08fda076cf") or getText("IGUI_ALifeRU_a25d08fda076cf")) }, effect = { contact = "home" }, finish = { afterMs = 3000, mood = "warm" } },
        meet = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_3c02c86962d038") or getText("IGUI_ALifeRU_3c02c86962d038")) }, effect = { contact = "home", rep = 2 }, finish = { afterMs = 3000, mood = "warm" } },
      } },

    { id = "law_raid_d14", who = { blocs = { "law" } }, days = { 14, 30 }, stance = { "friendly", "neutral", "careful" }, tab = "info", weight = 1, cooldownHours = 12,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_649ce1aff70438") or getText("IGUI_ALifeRU_649ce1aff70438")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_6ac284e23c60a9") or getText("IGUI_ALifeRU_6ac284e23c60a9")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_9533730d623c27") or getText("IGUI_ALifeRU_9533730d623c27")), go = "who" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_80f8d59d838682") or getText("IGUI_ALifeRU_80f8d59d838682")), go = "hunt" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_3bb1616c9d57e8") or getText("IGUI_ALifeRU_3bb1616c9d57e8")), go = "dog" } } },
        who = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b28392ed269acb") or getText("IGUI_ALifeRU_b28392ed269acb")) }, finish = { afterMs = 3000 } },
        hunt = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_5dec8e4261fc94") or getText("IGUI_ALifeRU_5dec8e4261fc94")) }, finish = { afterMs = 3000 } },
        dog = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_98ded7bc2d3d44") or getText("IGUI_ALifeRU_98ded7bc2d3d44")) }, emote = "smile", finish = { afterMs = 3000, mood = "warm" } },
      } },

    { id = "law_heli_d14", who = { blocs = { "law" } }, days = { 14, 30 }, stance = { "friendly", "neutral", "careful" }, tab = "info", weight = 1, cooldownHours = 24,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_bdbfb524a3a7fd") or getText("IGUI_ALifeRU_bdbfb524a3a7fd")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ececd9c45b64d9") or getText("IGUI_ALifeRU_ececd9c45b64d9")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_1606d26ae7519c") or getText("IGUI_ALifeRU_1606d26ae7519c")), go = "best" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_63db4ca216574c") or getText("IGUI_ALifeRU_63db4ca216574c")), go = "gear" } } },
        best = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_361fc1d05a3e31") or getText("IGUI_ALifeRU_361fc1d05a3e31")) }, finish = { afterMs = 3000 } },
        gear = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c23614f5fa9927") or getText("IGUI_ALifeRU_c23614f5fa9927")) }, finish = { afterMs = 3000 } },
      } },

    { id = "law_ask_help_d14", who = { blocs = { "law" } }, days = { 14, 30 }, stance = { "friendly", "neutral", "careful" }, tab = "ask", weight = 1, cooldownHours = 24,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_32185afdfda274") or getText("IGUI_ALifeRU_32185afdfda274")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_fb8e9321ff3d86") or getText("IGUI_ALifeRU_fb8e9321ff3d86")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_91a8c855016475") or getText("IGUI_ALifeRU_91a8c855016475")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ff030afe0c5913") or getText("IGUI_ALifeRU_ff030afe0c5913")), go = "hungry" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_88494291d76f09") or getText("IGUI_ALifeRU_88494291d76f09")), go = "hurt" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a825cede42bfa3") or getText("IGUI_ALifeRU_a825cede42bfa3")), go = "nothing", need = { rep = 20 } } } },
        hungry = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b5ab3ac7f00eaf") or getText("IGUI_ALifeRU_b5ab3ac7f00eaf")) }, effect = { give = { item = "Base.CannedCorn", count = 1 }, memory = "law_owes_food" }, finish = { afterMs = 3000, mood = "warm" } },
        hurt = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_fd4eb9a91a6e37") or getText("IGUI_ALifeRU_fd4eb9a91a6e37")) }, effect = { give = { item = "Base.Bandage", count = 1 }, rep = 1 }, finish = { afterMs = 3000, mood = "warm" } },
        nothing = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_e89b513e3cd6c2") or getText("IGUI_ALifeRU_e89b513e3cd6c2")) }, effect = { give = { item = "Base.WaterBottle", count = 1 }, reward = "food_small" }, finish = { afterMs = 3000, mood = "warm" } },
      } },

    { id = "law_npc_needs_d14", who = { blocs = { "law" } }, days = { 14, 30 }, stance = { "friendly", "neutral", "careful" }, tab = "trade", weight = 1, cooldownHours = 12,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b81b7c0c389a7c") or getText("IGUI_ALifeRU_b81b7c0c389a7c")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_795f580ca00bcb") or getText("IGUI_ALifeRU_795f580ca00bcb")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_76c80540146ca8") or getText("IGUI_ALifeRU_76c80540146ca8")), go = "give", need = { item = "Base.Antibiotics", count = 1 }, effect = { take = { item = "Base.Antibiotics", count = 1 } } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_460581e779153a") or getText("IGUI_ALifeRU_460581e779153a")), go = "worth", need = { item = "Base.Antibiotics", count = 1 } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_441a82c81b81d0") or getText("IGUI_ALifeRU_441a82c81b81d0")), go = "no" } } },
        give = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_7182dacf4d8821") or getText("IGUI_ALifeRU_7182dacf4d8821")) }, effect = { reward = "ammo_small", rep = 6, contact = "home" }, finish = { afterMs = 3000, mood = "warm" } },
        worth = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_e922d7c865e5ef") or getText("IGUI_ALifeRU_e922d7c865e5ef")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c42a448b40c991") or getText("IGUI_ALifeRU_c42a448b40c991")), go = "give", effect = { take = { item = "Base.Antibiotics", count = 1 } } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_712f1ee082b4c6") or getText("IGUI_ALifeRU_712f1ee082b4c6")), go = "give", effect = { take = { item = "Base.Antibiotics", count = 1 }, negotiate = { skill = "charm", dc = 10, win = "more", lose = "give" } } } } },
        more = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_488879482ec93e") or getText("IGUI_ALifeRU_488879482ec93e")) }, effect = { reward = "pistol_1911", rep = 2 }, finish = { afterMs = 3000 } },
        no = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4df3702fb0a4f7") or getText("IGUI_ALifeRU_4df3702fb0a4f7")) }, finish = { afterMs = 3000 } },
      } },

    { id = "law_cop_meets_cop_d14", who = { blocs = { "law" } }, days = { 14, 30 }, stance = { "friendly", "neutral", "careful" }, tab = "ask", weight = 1, cooldownHours = 48,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_69ddb2d9099305") or getText("IGUI_ALifeRU_69ddb2d9099305")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_481f2bacc1900e") or getText("IGUI_ALifeRU_481f2bacc1900e")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_10f0b0ee4e59b6") or getText("IGUI_ALifeRU_10f0b0ee4e59b6")), go = "cop", need = { profession = "police" } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_86b42b4e867e82") or getText("IGUI_ALifeRU_86b42b4e867e82")), go = "vet", need = { profession = "veteran" } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c7852a6e15cb95") or getText("IGUI_ALifeRU_c7852a6e15cb95")), go = "look" } } },
        cop = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_9ebbd0137b50e5") or getText("IGUI_ALifeRU_9ebbd0137b50e5")) }, effect = { rep = 6, memory = "law_fellow_cop" }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_fe4ec14a47937c") or getText("IGUI_ALifeRU_fe4ec14a47937c")), go = "team" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_017a8c3a5db172") or getText("IGUI_ALifeRU_017a8c3a5db172")), go = "colleague" } } },
        team = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b1e47261a4ed5e") or getText("IGUI_ALifeRU_b1e47261a4ed5e")) }, effect = { contact = "home", rep = 2 }, finish = { afterMs = 3000, mood = "warm" } },
        colleague = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_2e99bff788974d") or getText("IGUI_ALifeRU_2e99bff788974d")) }, emote = "smile", finish = { afterMs = 3000, mood = "warm" } },
        vet = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b040c7886bd2e4") or getText("IGUI_ALifeRU_b040c7886bd2e4")) }, effect = { rep = 5, memory = "law_vet_known" }, finish = { afterMs = 3000, mood = "warm" } },
        look = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c02309e1a92110") or getText("IGUI_ALifeRU_c02309e1a92110")) }, finish = { afterMs = 3000 } },
      } },

    { id = "law_npc_surrender_d14", who = { blocs = { "law" } }, days = { 14, 30 }, stance = { "friendly", "neutral", "careful", "hostile" }, tab = "order", weight = 1, cooldownHours = 6,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_92135818c3a114") or getText("IGUI_ALifeRU_92135818c3a114")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_78c3934c556eda") or getText("IGUI_ALifeRU_78c3934c556eda")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_20995a74f7c14b") or getText("IGUI_ALifeRU_20995a74f7c14b")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b90ca930c79d11") or getText("IGUI_ALifeRU_b90ca930c79d11")), go = "down", need = { armed = true }, effect = { surrender = true, rep = -8 } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_6d52bd4b994f89") or getText("IGUI_ALifeRU_6d52bd4b994f89")), go = "house" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_789a64fcdf464c") or getText("IGUI_ALifeRU_789a64fcdf464c")), go = "forget" } } },
        down = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_cfc750c55f14e4") or getText("IGUI_ALifeRU_cfc750c55f14e4")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4baeffe6f2d1ec") or getText("IGUI_ALifeRU_4baeffe6f2d1ec")), go = "walk" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_0c9d79d3670bb6") or getText("IGUI_ALifeRU_0c9d79d3670bb6")), go = "ammo", effect = { give = { item = "Base.ShotgunShellsBox", count = 1 }, rep = -10, factionRep = -8, memory = "law_robbed" } } } },
        walk = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_8b6af47ff9a028") or getText("IGUI_ALifeRU_8b6af47ff9a028")) }, effect = { flee = true }, finish = { afterMs = 2500, mood = "cold" } },
        ammo = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c37a2aac23f799") or getText("IGUI_ALifeRU_c37a2aac23f799")) }, finish = { afterMs = 2000, mood = "hostile" } },
        house = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_448a6dba55d9ee") or getText("IGUI_ALifeRU_448a6dba55d9ee")) }, effect = { rep = -2 }, finish = { afterMs = 2500, mood = "cold" } },
        forget = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_6bf706b332ed37") or getText("IGUI_ALifeRU_6bf706b332ed37")) }, finish = { afterMs = 2500, mood = "cold" } },
      } },

    { id = "law_player_surrender_d14", who = { blocs = { "law" } }, days = { 14, 30 }, stance = { "friendly", "neutral", "careful", "hostile" }, tab = "order", weight = 1, cooldownHours = 1,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_1aaa0f39a1e86a") or getText("IGUI_ALifeRU_1aaa0f39a1e86a")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_bb4a0137b62226") or getText("IGUI_ALifeRU_bb4a0137b62226")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_2e6c697c84d2f1") or getText("IGUI_ALifeRU_2e6c697c84d2f1")), go = "alone" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_368481fa5cc2a4") or getText("IGUI_ALifeRU_368481fa5cc2a4")), go = "food" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_43b4b15a47cb96") or getText("IGUI_ALifeRU_43b4b15a47cb96")), go = "raid" } } },
        alone = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_945f950d928d85") or getText("IGUI_ALifeRU_945f950d928d85")) }, finish = { afterMs = 3000 } },
        food = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_0047eeee722f50") or getText("IGUI_ALifeRU_0047eeee722f50")) }, effect = { give = { item = "Base.TinnedBeans", count = 1 }, rep = 1 }, finish = { afterMs = 3000 } },
        raid = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f0f179bed5d50f") or getText("IGUI_ALifeRU_f0f179bed5d50f")) }, finish = { afterMs = 3000 } },
      } },

    { id = "law_justice_d14", who = { blocs = { "law" } }, days = { 14, 30 }, stance = { "friendly", "neutral", "careful" }, tab = "ask", weight = 1, cooldownHours = 24,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_15550cb0380205") or getText("IGUI_ALifeRU_15550cb0380205")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_854b58f0b63ac6") or getText("IGUI_ALifeRU_854b58f0b63ac6")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_450f36dfff0543") or getText("IGUI_ALifeRU_450f36dfff0543")), go = "harsh" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_7424612f896c3b") or getText("IGUI_ALifeRU_7424612f896c3b")), go = "rope" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_3de09e3aaf1604") or getText("IGUI_ALifeRU_3de09e3aaf1604")), go = "decide" } } },
        harsh = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_9eba17cffe0a48") or getText("IGUI_ALifeRU_9eba17cffe0a48")) }, finish = { afterMs = 3000 } },
        rope = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_8553f99c81e234") or getText("IGUI_ALifeRU_8553f99c81e234")) }, effect = { rep = 2 }, finish = { afterMs = 3000 } },
        decide = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_7e223106fa1c4a") or getText("IGUI_ALifeRU_7e223106fa1c4a")) }, finish = { afterMs = 3000 } },
      } },

    { id = "law_woods_camp_d14", who = { blocs = { "law" }, factions = { "alife_conservation", "alife_conservation_remnants" } }, days = { 14, 30 }, stance = { "friendly", "neutral", "careful" }, tab = "info", weight = 1, cooldownHours = 24,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_dddfc66220968b") or getText("IGUI_ALifeRU_dddfc66220968b")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_8d2cb24f3a8f16") or getText("IGUI_ALifeRU_8d2cb24f3a8f16")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a6eabe6010cc8f") or getText("IGUI_ALifeRU_a6eabe6010cc8f")), go = "birds" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_3866b0c3bd6035") or getText("IGUI_ALifeRU_3866b0c3bd6035")), go = "near" } } },
        birds = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_d1ceb2af62a522") or getText("IGUI_ALifeRU_d1ceb2af62a522")) }, effect = { rep = 2 }, finish = { afterMs = 3000 } },
        near = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_3249d981ea2c80") or getText("IGUI_ALifeRU_3249d981ea2c80")) }, finish = { afterMs = 3000 } },
      } },

    { id = "law_srt_d14", who = { blocs = { "law" }, factions = { "alife_ksp_srt" } }, days = { 14, 100000 }, stance = { "neutral", "careful" }, tab = "ask", weight = 1, cooldownHours = 24,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_10868102317b2d") or getText("IGUI_ALifeRU_10868102317b2d")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_9963cbccf684a9") or getText("IGUI_ALifeRU_9963cbccf684a9")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_e9af431024dbe6") or getText("IGUI_ALifeRU_e9af431024dbe6")), go = "train" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_734b9f9192516c") or getText("IGUI_ALifeRU_734b9f9192516c")), go = "orders" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_cca970b92961c0") or getText("IGUI_ALifeRU_cca970b92961c0")), go = "living" } } },
        train = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c4844537a787a4") or getText("IGUI_ALifeRU_c4844537a787a4")) }, effect = { rep = 2 }, finish = { afterMs = 3000 } },
        orders = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c757127f29fd6e") or getText("IGUI_ALifeRU_c757127f29fd6e")) }, finish = { afterMs = 3000 } },
        living = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_31cbf8835c76c7") or getText("IGUI_ALifeRU_31cbf8835c76c7")) }, finish = { afterMs = 3000 } },
      } },

    { id = "law_vault_d14", who = { blocs = { "law" }, factions = { "alife_vault_police" } }, days = { 14, 100000 }, stance = { "neutral", "careful" }, tab = "ask", weight = 1, cooldownHours = 24,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_bbe3c7232144d3") or getText("IGUI_ALifeRU_bbe3c7232144d3")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_1896ec09917dd8") or getText("IGUI_ALifeRU_1896ec09917dd8")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_d3357d3c51297e") or getText("IGUI_ALifeRU_d3357d3c51297e")), go = "why" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_1f7d95d17765ab") or getText("IGUI_ALifeRU_1f7d95d17765ab")), go = "bar" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_36e120a0f63de7") or getText("IGUI_ALifeRU_36e120a0f63de7")), go = "sad" } } },
        why = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a98fea9c1dbe4f") or getText("IGUI_ALifeRU_a98fea9c1dbe4f")) }, finish = { afterMs = 3000 } },
        bar = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_2835d988ccb32f") or getText("IGUI_ALifeRU_2835d988ccb32f")) }, emote = "laugh", finish = { afterMs = 3000 } },
        sad = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_6b2b8e60ce560d") or getText("IGUI_ALifeRU_6b2b8e60ce560d")) }, emote = "sigh", finish = { afterMs = 3000 } },
      } },

    { id = "law_family_found_d14", who = { blocs = { "law" } }, days = { 14, 30 }, stance = { "friendly", "neutral" }, tab = "ask", weight = 1, cooldownHours = 48,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_52e4908404ad6c") or getText("IGUI_ALifeRU_52e4908404ad6c")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_3fe3e680f81047") or getText("IGUI_ALifeRU_3fe3e680f81047")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ad4f390ebebe38") or getText("IGUI_ALifeRU_ad4f390ebebe38")) }, emote = "look_away", choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f9fed865a9e4f7") or getText("IGUI_ALifeRU_f9fed865a9e4f7")), go = "sorry" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_90744e06a6d85f") or getText("IGUI_ALifeRU_90744e06a6d85f")), go = "out" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_37570b4b7b325d") or getText("IGUI_ALifeRU_37570b4b7b325d")), go = "going" } } },
        sorry = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_dc694ba00ac0f1") or getText("IGUI_ALifeRU_dc694ba00ac0f1")) }, finish = { afterMs = 3000 } },
        out = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_30ec75afda168e") or getText("IGUI_ALifeRU_30ec75afda168e")) }, effect = { rep = 2 }, finish = { afterMs = 3000, mood = "warm" } },
        going = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c7c33179edddfe") or getText("IGUI_ALifeRU_c7c33179edddfe")) }, emote = "smile", effect = { rep = 2 }, finish = { afterMs = 3000, mood = "warm" } },
      } },

    { id = "law_contact_d14", who = { blocs = { "law" } }, days = { 14, 30 }, stance = { "friendly", "neutral", "careful" }, tab = "info", weight = 1, cooldownHours = 24,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_9cfa6bd7b0cf2f") or getText("IGUI_ALifeRU_9cfa6bd7b0cf2f")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_50c8c8d3c95cd9") or getText("IGUI_ALifeRU_50c8c8d3c95cd9")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_137c8edd25167c") or getText("IGUI_ALifeRU_137c8edd25167c")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_d0f250ed632b49") or getText("IGUI_ALifeRU_d0f250ed632b49")), go = "worse" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_384d004adb0663") or getText("IGUI_ALifeRU_384d004adb0663")), go = "both", need = { rep = 15 } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_48505ee29b63c1") or getText("IGUI_ALifeRU_48505ee29b63c1")), go = "forget" } } },
        worse = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_6f8eb603014014") or getText("IGUI_ALifeRU_6f8eb603014014")) }, effect = { contact = "self" }, finish = { afterMs = 3000 } },
        both = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_efe462d17c3f42") or getText("IGUI_ALifeRU_efe462d17c3f42")) }, effect = { contact = "self", rep = 3, memory = "law_mutual_aid" }, finish = { afterMs = 3000, mood = "warm" } },
        forget = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_7f06d299f0b2c5") or getText("IGUI_ALifeRU_7f06d299f0b2c5")) }, finish = { afterMs = 3000 } },
      } },

    { id = "law_city_rivalry_d14", who = { blocs = { "law" }, factions = { "alife_louisville_police", "alife_jefferson_police" } }, days = { 14, 100000 }, stance = { "friendly", "neutral", "careful" }, tab = "ask", weight = 1, cooldownHours = 48,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_1bd8e74d76cf72") or getText("IGUI_ALifeRU_1bd8e74d76cf72")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_35aab507c00d74") or getText("IGUI_ALifeRU_35aab507c00d74")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_40886b1b08e574") or getText("IGUI_ALifeRU_40886b1b08e574")), go = "took" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_eb2ee58f4bb86b") or getText("IGUI_ALifeRU_eb2ee58f4bb86b")), go = "charge" } } },
        took = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_1e972a2345693c") or getText("IGUI_ALifeRU_1e972a2345693c")) }, emote = "smile", finish = { afterMs = 3000, mood = "warm" } },
        charge = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_78f6285664a089") or getText("IGUI_ALifeRU_78f6285664a089")) }, emote = "laugh", finish = { afterMs = 3000 } },
      } },

    { id = "law_rules_d14", who = { blocs = { "law" } }, days = { 14, 100000 }, stance = { "friendly", "neutral", "careful" }, tab = "info", weight = 1, cooldownHours = 24,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_1cba72398b7dd0") or getText("IGUI_ALifeRU_1cba72398b7dd0")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_efd02587e8164a") or getText("IGUI_ALifeRU_efd02587e8164a")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_54bfb59c6c725f") or getText("IGUI_ALifeRU_54bfb59c6c725f")), go = "break_n" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_17b6e6e0185ac4") or getText("IGUI_ALifeRU_17b6e6e0185ac4")), go = "like" } } },
        break_n = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_2bca84c05f8d8c") or getText("IGUI_ALifeRU_2bca84c05f8d8c")) }, finish = { afterMs = 3000 } },
        like = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b3e76b3b09bcd6") or getText("IGUI_ALifeRU_b3e76b3b09bcd6")) }, effect = { rep = 1 }, finish = { afterMs = 3000 } },
      } },

    { id = "law_order_cover_d14", who = { blocs = { "law" } }, days = { 14, 100000 }, stance = { "friendly", "neutral" }, tab = "order", weight = 1, cooldownHours = 6,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_3768d9aa03b918") or getText("IGUI_ALifeRU_3768d9aa03b918")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_7bd2823ff8fd1b") or getText("IGUI_ALifeRU_7bd2823ff8fd1b")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_9da45f568c15b4") or getText("IGUI_ALifeRU_9da45f568c15b4")), go = "half", effect = { rep = 2 } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_929ec56fc6b1ad") or getText("IGUI_ALifeRU_929ec56fc6b1ad")), go = "grat" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b34978d62100f8") or getText("IGUI_ALifeRU_b34978d62100f8")), go = "dying" } } },
        half = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_744b0ec4f794ec") or getText("IGUI_ALifeRU_744b0ec4f794ec")) }, finish = { afterMs = 3000, mood = "warm" } },
        grat = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ff2c497f44181b") or getText("IGUI_ALifeRU_ff2c497f44181b")) }, finish = { afterMs = 3000 } },
        dying = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a1716804564dd5") or getText("IGUI_ALifeRU_a1716804564dd5")) }, finish = { afterMs = 3000 } },
      } },

    { id = "law_city_news_d30", who = { blocs = { "law" } }, days = { 30, 60 }, stance = { "friendly", "neutral", "careful" }, tab = "ask", weight = 2, cooldownHours = 12,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_7982e4e43803f6") or getText("IGUI_ALifeRU_7982e4e43803f6")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4e415c5293ed64") or getText("IGUI_ALifeRU_4e415c5293ed64")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_76e97cfa72d567") or getText("IGUI_ALifeRU_76e97cfa72d567")), go = "pete" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b259d7bc5f8f7f") or getText("IGUI_ALifeRU_b259d7bc5f8f7f")), go = "care" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_877fc837d50642") or getText("IGUI_ALifeRU_877fc837d50642")), go = "cloudy" } } },
        pete = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_bbecabdc717223") or getText("IGUI_ALifeRU_bbecabdc717223")) }, emote = "sigh", finish = { afterMs = 3000 } },
        care = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_8b9cf5334a64ec") or getText("IGUI_ALifeRU_8b9cf5334a64ec")) }, finish = { afterMs = 3000 } },
        cloudy = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_cc3fd8b6743836") or getText("IGUI_ALifeRU_cc3fd8b6743836")) }, emote = "laugh", finish = { afterMs = 3000, mood = "warm" } },
      } },

    { id = "law_badge_past_d30", who = { blocs = { "law" } }, days = { 30, 60 }, stance = { "friendly", "neutral", "careful" }, tab = "ask", weight = 2, cooldownHours = 48,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_1a90cb10bac062") or getText("IGUI_ALifeRU_1a90cb10bac062")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_3c15cc120606cd") or getText("IGUI_ALifeRU_3c15cc120606cd")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_91e274720b1668") or getText("IGUI_ALifeRU_91e274720b1668")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_61325537017120") or getText("IGUI_ALifeRU_61325537017120")), go = "miss" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_68e6d32c9e2fe6") or getText("IGUI_ALifeRU_68e6d32c9e2fe6")), go = "who" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_38412ee5bb5cf0") or getText("IGUI_ALifeRU_38412ee5bb5cf0")), go = "never" } } },
        miss = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_e3ab978075a5bb") or getText("IGUI_ALifeRU_e3ab978075a5bb")) }, finish = { afterMs = 3000 } },
        who = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_1814a734e6ac00") or getText("IGUI_ALifeRU_1814a734e6ac00")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_5153940af0c4b8") or getText("IGUI_ALifeRU_5153940af0c4b8")), go = "not_n" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c3baf9356afb2d") or getText("IGUI_ALifeRU_c3baf9356afb2d")), go = "lonely" } } },
        not_n = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_675b897d1324cb") or getText("IGUI_ALifeRU_675b897d1324cb")) }, effect = { rep = 2 }, finish = { afterMs = 3000, mood = "warm" } },
        lonely = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_1ccfe47011001c") or getText("IGUI_ALifeRU_1ccfe47011001c")) }, emote = "look_away", effect = { rep = 2 }, finish = { afterMs = 3000 } },
        never = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_d0bfa7b0bee6a0") or getText("IGUI_ALifeRU_d0bfa7b0bee6a0")) }, emote = "angry", finish = { afterMs = 2500, mood = "cold" } },
      } },

    { id = "law_stopped_d30", who = { blocs = { "law" } }, days = { 30, 60 }, stance = { "friendly", "neutral", "careful" }, tab = "ask", weight = 1, cooldownHours = 48,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_6caf2e303bc16f") or getText("IGUI_ALifeRU_6caf2e303bc16f")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_6abc689db69061") or getText("IGUI_ALifeRU_6abc689db69061")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_16a97177dd77be") or getText("IGUI_ALifeRU_16a97177dd77be")), go = "try" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_2362ef96204666") or getText("IGUI_ALifeRU_2362ef96204666")), go = "blame" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_93981946733e44") or getText("IGUI_ALifeRU_93981946733e44")), go = "again" } } },
        try = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_d1b22ca91dbd39") or getText("IGUI_ALifeRU_d1b22ca91dbd39")) }, finish = { afterMs = 3000 } },
        blame = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_951106412ee744") or getText("IGUI_ALifeRU_951106412ee744")) }, finish = { afterMs = 3000 } },
        again = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_5e5e18e5a0b6c7") or getText("IGUI_ALifeRU_5e5e18e5a0b6c7")) }, effect = { memory = "law_maybe_again" }, finish = { afterMs = 3000 } },
      } },

    { id = "law_own_law_d30", who = { blocs = { "law" }, factions = { "alife_county_law_remnants", "alife_corrections_remnants", "alife_police", "alife_sheriff" } }, days = { 30, 100000 }, stance = { "neutral", "careful" }, tab = "ask", weight = 1, cooldownHours = 24,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_fbb4a8945dcf5d") or getText("IGUI_ALifeRU_fbb4a8945dcf5d")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_62d741613b6926") or getText("IGUI_ALifeRU_62d741613b6926")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c9dfabe42a643b") or getText("IGUI_ALifeRU_c9dfabe42a643b")), go = "make" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_1265cabe6ff12f") or getText("IGUI_ALifeRU_1265cabe6ff12f")), go = "law" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_e4a3736d6efdc4") or getText("IGUI_ALifeRU_e4a3736d6efdc4")), go = "fair" } } },
        make = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ee428e5faef094") or getText("IGUI_ALifeRU_ee428e5faef094")) }, finish = { afterMs = 3000 } },
        law = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b4bb372bf41351") or getText("IGUI_ALifeRU_b4bb372bf41351")) }, finish = { afterMs = 3000 } },
        fair = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_020069e3c1b601") or getText("IGUI_ALifeRU_020069e3c1b601")) }, effect = { contact = "outpost", rep = 2 }, finish = { afterMs = 3000, mood = "warm" } },
      } },

    { id = "law_outpost_d30", who = { blocs = { "law" } }, days = { 30, 60 }, stance = { "friendly", "neutral", "careful" }, tab = "ask", weight = 2, cooldownHours = 24,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_300dccc7a32768") or getText("IGUI_ALifeRU_300dccc7a32768")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b94a92dd87963f") or getText("IGUI_ALifeRU_b94a92dd87963f")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_44fcfc24cb05be") or getText("IGUI_ALifeRU_44fcfc24cb05be")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c1b196de66d955") or getText("IGUI_ALifeRU_c1b196de66d955")), go = "trust", need = { rep = 25 } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_da770331238f59") or getText("IGUI_ALifeRU_da770331238f59")), go = "trade" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_7c433e1c4099af") or getText("IGUI_ALifeRU_7c433e1c4099af")), go = "fair" } } },
        trust = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_73a862266434cd") or getText("IGUI_ALifeRU_73a862266434cd")) }, effect = { contact = "outpost", rep = 2 }, finish = { afterMs = 3000, mood = "warm" } },
        trade = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_eae1c8c2907755") or getText("IGUI_ALifeRU_eae1c8c2907755")) }, effect = { contact = "self" }, finish = { afterMs = 3000 } },
        fair = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_2ef9ed8a348acb") or getText("IGUI_ALifeRU_2ef9ed8a348acb")) }, effect = { rep = 1 }, finish = { afterMs = 3000 } },
      } },

    { id = "law_home_d30", who = { blocs = { "law" } }, days = { 30, 60 }, stance = { "friendly", "neutral" }, tab = "info", weight = 1, cooldownHours = 24,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_8d64211de9e840") or getText("IGUI_ALifeRU_8d64211de9e840")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_9f8c62f773fdd4") or getText("IGUI_ALifeRU_9f8c62f773fdd4")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_28ae97b7b34b1f") or getText("IGUI_ALifeRU_28ae97b7b34b1f")), go = "mean", need = { rep = 15 } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_92e4aac5e16706") or getText("IGUI_ALifeRU_92e4aac5e16706")), go = "forget" } } },
        mean = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_3d9a52bbfc5348") or getText("IGUI_ALifeRU_3d9a52bbfc5348")) }, effect = { contact = "home", rep = 3 }, finish = { afterMs = 3000, mood = "warm" } },
        forget = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f11c543b0b0c6c") or getText("IGUI_ALifeRU_f11c543b0b0c6c")) }, finish = { afterMs = 3000 } },
      } },

    { id = "law_task_fuel_d30", who = { blocs = { "law" } }, days = { 30, 60 }, stance = { "friendly", "neutral", "careful" }, tab = "task", weight = 1, cooldownHours = 2,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_83a3276dc8a58d") or getText("IGUI_ALifeRU_83a3276dc8a58d")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_1cf747a05df0a1") or getText("IGUI_ALifeRU_1cf747a05df0a1")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_2313c4015d04d1") or getText("IGUI_ALifeRU_2313c4015d04d1")), go = "take", need = { notFlag = "law_t_fuel30" }, effect = { task = { id = "fetch_item", item = "Base.PetrolCan", count = 2 }, memory = "law_t_fuel30" } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_e35de13d6d3e2e") or getText("IGUI_ALifeRU_e35de13d6d3e2e")), go = "active", need = { taskActive = "fetch_item" } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_53f4b26d464a0b") or getText("IGUI_ALifeRU_53f4b26d464a0b")), go = "done", need = { taskDone = "fetch_item", notFlag = "law_t_fuel30_paid" } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a636f65f8e889d") or getText("IGUI_ALifeRU_a636f65f8e889d")), go = "doctor" } } },
        doctor = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_63069ba35b1fc2") or getText("IGUI_ALifeRU_63069ba35b1fc2")) }, finish = { afterMs = 3000 } },
        take = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_2afa91b05ba118") or getText("IGUI_ALifeRU_2afa91b05ba118")) }, finish = { afterMs = 3000 } },
        active = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_aa2d3fef89a825") or getText("IGUI_ALifeRU_aa2d3fef89a825")) }, finish = { afterMs = 3000 } },
        done = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_48ad8a14094053") or getText("IGUI_ALifeRU_48ad8a14094053")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_476310e6a4208b") or getText("IGUI_ALifeRU_476310e6a4208b")), go = "pay" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_593b37b1eca0b8") or getText("IGUI_ALifeRU_593b37b1eca0b8")), go = "pay", effect = { negotiate = { skill = "charm", dc = 13, win = "paybig", lose = "payless" } } } } },
        pay = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b229241a65585f") or getText("IGUI_ALifeRU_b229241a65585f")) }, effect = { reward = "ammo_small", memory = "law_t_fuel30_paid", rep = 4 }, finish = { afterMs = 3000, mood = "warm" } },
        paybig = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_8e588acf74620a") or getText("IGUI_ALifeRU_8e588acf74620a")) }, effect = { reward = "pistol_m9", memory = "law_t_fuel30_paid", rep = 4 }, finish = { afterMs = 3000, mood = "warm" } },
        payless = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_64edc926a362a6") or getText("IGUI_ALifeRU_64edc926a362a6")) }, effect = { reward = "ammo_small", memory = "law_t_fuel30_paid" }, finish = { afterMs = 3000 } },
      } },

    { id = "law_task_clear_d30", who = { blocs = { "law" } }, days = { 30, 60 }, stance = { "friendly", "neutral", "careful" }, tab = "task", weight = 1, cooldownHours = 2,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_eb7fa41de4ced0") or getText("IGUI_ALifeRU_eb7fa41de4ced0")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_58c02b09ecea93") or getText("IGUI_ALifeRU_58c02b09ecea93")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_3e7d9ed3710398") or getText("IGUI_ALifeRU_3e7d9ed3710398")), go = "take", need = { notFlag = "law_t_clear30" }, effect = { task = { id = "clear_house" }, memory = "law_t_clear30" } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_68750235b42ac0") or getText("IGUI_ALifeRU_68750235b42ac0")), go = "active", need = { taskActive = "clear_house" } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_9ddaf1f95b750b") or getText("IGUI_ALifeRU_9ddaf1f95b750b")), go = "done", need = { taskDone = "clear_house", notFlag = "law_t_clear30_paid" } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_1a1c40ec2af9c8") or getText("IGUI_ALifeRU_1a1c40ec2af9c8")), go = "why" } } },
        why = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_555c19d754bb81") or getText("IGUI_ALifeRU_555c19d754bb81")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_5e84fcb854e457") or getText("IGUI_ALifeRU_5e84fcb854e457")), go = "take", need = { notFlag = "law_t_clear30" }, effect = { task = { id = "clear_house" }, memory = "law_t_clear30" } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a7e3fc50d45843") or getText("IGUI_ALifeRU_a7e3fc50d45843")), go = "no" } } },
        take = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_bf89561d352066") or getText("IGUI_ALifeRU_bf89561d352066")) }, finish = { afterMs = 3000 } },
        active = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f2af19d9178435") or getText("IGUI_ALifeRU_f2af19d9178435")) }, finish = { afterMs = 3000 } },
        done = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a1eed731ad3d98") or getText("IGUI_ALifeRU_a1eed731ad3d98")) }, emote = "smile", choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_1194f0e1cba7c9") or getText("IGUI_ALifeRU_1194f0e1cba7c9")), go = "pay" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c37964127bb6bb") or getText("IGUI_ALifeRU_c37964127bb6bb")), go = "pay", effect = { negotiate = { skill = "charm", dc = 12, win = "paybig", lose = "payless" } } } } },
        pay = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_fcb29ff1bb258f") or getText("IGUI_ALifeRU_fcb29ff1bb258f")) }, effect = { reward = "ammo_small", contact = "home", memory = "law_t_clear30_paid", rep = 4 }, finish = { afterMs = 3000, mood = "warm" } },
        paybig = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_eed3e52f2a02cb") or getText("IGUI_ALifeRU_eed3e52f2a02cb")) }, effect = { reward = "pistol_1911", contact = "home", memory = "law_t_clear30_paid", rep = 4 }, finish = { afterMs = 3000, mood = "warm" } },
        payless = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ddb49f4eb27789") or getText("IGUI_ALifeRU_ddb49f4eb27789")) }, effect = { reward = "ammo_small", memory = "law_t_clear30_paid" }, finish = { afterMs = 3000 } },
        no = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_5eabbb2a13387e") or getText("IGUI_ALifeRU_5eabbb2a13387e")) }, finish = { afterMs = 2500, mood = "cold" } },
      } },

    { id = "law_task_kill_d30", who = { blocs = { "law" } }, days = { 30, 60 }, stance = { "friendly", "neutral" }, tab = "task", weight = 1, cooldownHours = 2,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_0b3f436e1747c7") or getText("IGUI_ALifeRU_0b3f436e1747c7")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_0bb2fad8dce544") or getText("IGUI_ALifeRU_0bb2fad8dce544")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a0bc620707b93f") or getText("IGUI_ALifeRU_a0bc620707b93f")), go = "take", need = { notFlag = "law_t_kill30" }, effect = { task = { id = "kill_zeds", count = 20 }, memory = "law_t_kill30" } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_67e07df187dac7") or getText("IGUI_ALifeRU_67e07df187dac7")), go = "active", need = { taskActive = "kill_zeds" } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_adf515e8804580") or getText("IGUI_ALifeRU_adf515e8804580")), go = "done", need = { taskDone = "kill_zeds", notFlag = "law_t_kill30_paid" } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_cd383ed2ebcbf3") or getText("IGUI_ALifeRU_cd383ed2ebcbf3")), go = "alone" } } },
        alone = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_117557c344eda2") or getText("IGUI_ALifeRU_117557c344eda2")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_70ed66741a63a7") or getText("IGUI_ALifeRU_70ed66741a63a7")), go = "take", need = { notFlag = "law_t_kill30" }, effect = { task = { id = "kill_zeds", count = 20 }, memory = "law_t_kill30" } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_6c9c0efd815342") or getText("IGUI_ALifeRU_6c9c0efd815342")), go = "no" } } },
        take = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_1cd0713129062c") or getText("IGUI_ALifeRU_1cd0713129062c")) }, finish = { afterMs = 3000 } },
        active = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_5977126ac3174f") or getText("IGUI_ALifeRU_5977126ac3174f")) }, finish = { afterMs = 3000 } },
        done = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c37152d74ed795") or getText("IGUI_ALifeRU_c37152d74ed795")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_edc10dd623a7d9") or getText("IGUI_ALifeRU_edc10dd623a7d9")), go = "pay" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_8e183f94891e9b") or getText("IGUI_ALifeRU_8e183f94891e9b")), go = "pay", effect = { negotiate = { skill = "charm", dc = 12, win = "paybig", lose = "payless" } } } } },
        pay = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_934d5e40511f0c") or getText("IGUI_ALifeRU_934d5e40511f0c")) }, effect = { reward = "ammo_small", memory = "law_t_kill30_paid", rep = 3 }, finish = { afterMs = 3000, mood = "warm" } },
        paybig = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b2b1b7665063ae") or getText("IGUI_ALifeRU_b2b1b7665063ae")) }, effect = { reward = "ammo_small", give = { item = "Base.Bandage", count = 2 }, memory = "law_t_kill30_paid", rep = 3 }, finish = { afterMs = 3000, mood = "warm" } },
        payless = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_bda2df56690bcf") or getText("IGUI_ALifeRU_bda2df56690bcf")) }, effect = { reward = "ammo_small", memory = "law_t_kill30_paid" }, finish = { afterMs = 3000 } },
        no = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_015c047c546367") or getText("IGUI_ALifeRU_015c047c546367")) }, finish = { afterMs = 3000 } },
      } },

    { id = "law_task_find_d30", who = { blocs = { "law" } }, days = { 30, 60 }, stance = { "friendly", "neutral", "careful" }, tab = "task", weight = 1, cooldownHours = 2,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_bf2f25651ebecd") or getText("IGUI_ALifeRU_bf2f25651ebecd")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_adcdb0ce7a9f86") or getText("IGUI_ALifeRU_adcdb0ce7a9f86")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_8ffeb4b383615b") or getText("IGUI_ALifeRU_8ffeb4b383615b")), go = "take", need = { notFlag = "law_t_find30" }, effect = { task = { id = "find_person" }, memory = "law_t_find30" } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_0efc13397379df") or getText("IGUI_ALifeRU_0efc13397379df")), go = "active", need = { taskActive = "find_person" } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_7397b39554a5ca") or getText("IGUI_ALifeRU_7397b39554a5ca")), go = "done", need = { taskDone = "find_person", notFlag = "law_t_find30_paid" } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_82402e7700cbe9") or getText("IGUI_ALifeRU_82402e7700cbe9")), go = "ran" } } },
        ran = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4e06646462fc09") or getText("IGUI_ALifeRU_4e06646462fc09")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_6fd9936fb3fbb9") or getText("IGUI_ALifeRU_6fd9936fb3fbb9")), go = "take", need = { notFlag = "law_t_find30" }, effect = { task = { id = "find_person" }, memory = "law_t_find30" } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_198d9b8bc317bd") or getText("IGUI_ALifeRU_198d9b8bc317bd")), go = "no" } } },
        take = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_47a973b3ab4d35") or getText("IGUI_ALifeRU_47a973b3ab4d35")) }, finish = { afterMs = 3000 } },
        active = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_8865a070edbc16") or getText("IGUI_ALifeRU_8865a070edbc16")) }, finish = { afterMs = 3000 } },
        done = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a39121830dbdc2") or getText("IGUI_ALifeRU_a39121830dbdc2")) }, emote = "cry", choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f77d1f421a2531") or getText("IGUI_ALifeRU_f77d1f421a2531")), go = "pay" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_1760c8cdb3f245") or getText("IGUI_ALifeRU_1760c8cdb3f245")), go = "pay", effect = { negotiate = { skill = "charm", dc = 11, win = "paybig", lose = "payless" } } } } },
        pay = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_618bdd2b82ddfd") or getText("IGUI_ALifeRU_618bdd2b82ddfd")) }, effect = { reward = "meds", memory = "law_t_find30_paid", rep = 5 }, finish = { afterMs = 3000, mood = "warm" } },
        paybig = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b407e5f9c54baa") or getText("IGUI_ALifeRU_b407e5f9c54baa")) }, effect = { reward = "pistol_m9", memory = "law_t_find30_paid", rep = 5 }, finish = { afterMs = 3000, mood = "warm" } },
        payless = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_3a4e5b8dfdbac8") or getText("IGUI_ALifeRU_3a4e5b8dfdbac8")) }, effect = { reward = "meds", memory = "law_t_find30_paid" }, finish = { afterMs = 3000 } },
        no = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_36bcecf9bc5727") or getText("IGUI_ALifeRU_36bcecf9bc5727")) }, finish = { afterMs = 2500, mood = "cold" } },
      } },

    { id = "law_task_medicine_d30", who = { blocs = { "law" } }, days = { 30, 60 }, stance = { "friendly", "neutral" }, tab = "task", weight = 1, cooldownHours = 2,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_0a73d755a9d145") or getText("IGUI_ALifeRU_0a73d755a9d145")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_9322615c639ac6") or getText("IGUI_ALifeRU_9322615c639ac6")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f9732cbe4682cd") or getText("IGUI_ALifeRU_f9732cbe4682cd")), go = "take", need = { notFlag = "law_t_med30" }, effect = { task = { id = "medicine" }, memory = "law_t_med30" } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_172ffa3371cbfc") or getText("IGUI_ALifeRU_172ffa3371cbfc")), go = "active", need = { taskActive = "medicine" } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_7bb22181b3d73a") or getText("IGUI_ALifeRU_7bb22181b3d73a")), go = "done", need = { taskDone = "medicine", notFlag = "law_t_med30_paid" } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_556a354ed27267") or getText("IGUI_ALifeRU_556a354ed27267")), go = "no" } } },
        take = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_6b08e88b6c43f2") or getText("IGUI_ALifeRU_6b08e88b6c43f2")) }, finish = { afterMs = 3000 } },
        no = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_0bb7df3d49bc98") or getText("IGUI_ALifeRU_0bb7df3d49bc98")) }, finish = { afterMs = 3000 } },
        active = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_83ca373e365463") or getText("IGUI_ALifeRU_83ca373e365463")) }, finish = { afterMs = 3000 } },
        done = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_368ce97ed1c7a4") or getText("IGUI_ALifeRU_368ce97ed1c7a4")) }, emote = "smile", choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_586bc7338e2a7e") or getText("IGUI_ALifeRU_586bc7338e2a7e")), go = "pay" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_7a92cd6683eb43") or getText("IGUI_ALifeRU_7a92cd6683eb43")), go = "pay", effect = { negotiate = { skill = "charm", dc = 12, win = "paybig", lose = "payless" } } } } },
        pay = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ec754f4371c42c") or getText("IGUI_ALifeRU_ec754f4371c42c")) }, effect = { reward = "ammo_small", contact = "outpost", memory = "law_t_med30_paid", rep = 5 }, finish = { afterMs = 3000, mood = "warm" } },
        paybig = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_87c45cc44258a6") or getText("IGUI_ALifeRU_87c45cc44258a6")) }, effect = { reward = "pistol_1911", contact = "outpost", memory = "law_t_med30_paid", rep = 5 }, finish = { afterMs = 3000, mood = "warm" } },
        payless = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_9b92fcffc8d04f") or getText("IGUI_ALifeRU_9b92fcffc8d04f")) }, effect = { reward = "ammo_small", memory = "law_t_med30_paid" }, finish = { afterMs = 3000 } },
      } },

    { id = "law_trade_d30", who = { blocs = { "law" } }, days = { 30, 60 }, stance = { "friendly", "neutral", "careful" }, tab = "trade", weight = 1, cooldownHours = 6,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_0646978834f517") or getText("IGUI_ALifeRU_0646978834f517")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_5f33026cb751f2") or getText("IGUI_ALifeRU_5f33026cb751f2")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ff8fa60149ad0f") or getText("IGUI_ALifeRU_ff8fa60149ad0f")), go = "whiskey", need = { item = "Base.Whiskey", count = 1 }, effect = { take = { item = "Base.Whiskey", count = 1 }, give = { item = "Base.Bullets9mmBox", count = 2 } } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_65312abb68603b") or getText("IGUI_ALifeRU_65312abb68603b")), go = "anti", need = { item = "Base.Antibiotics", count = 1 }, effect = { take = { item = "Base.Antibiotics", count = 1 }, give = { item = "Base.ShotgunShellsBox", count = 2 } } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_45dad9909d6a5f") or getText("IGUI_ALifeRU_45dad9909d6a5f")), go = "torch", need = { item = "Base.Battery", count = 2 }, effect = { take = { item = "Base.Battery", count = 2 }, give = { item = "Base.HandTorch", count = 1 } } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_2ff44271ee7be9") or getText("IGUI_ALifeRU_2ff44271ee7be9")), go = "look" } } },
        whiskey = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_3c8be5eec3ef0a") or getText("IGUI_ALifeRU_3c8be5eec3ef0a")) }, emote = "laugh", finish = { afterMs = 3000, mood = "warm" } },
        anti = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_3313ee9db05d41") or getText("IGUI_ALifeRU_3313ee9db05d41")) }, finish = { afterMs = 3000, mood = "warm" } },
        torch = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b13be28fcfeded") or getText("IGUI_ALifeRU_b13be28fcfeded")) }, finish = { afterMs = 3000 } },
        look = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4a965bfc9f455a") or getText("IGUI_ALifeRU_4a965bfc9f455a")) }, finish = { afterMs = 3000 } },
      } },

    { id = "law_trade_radio_d30", who = { blocs = { "law" } }, days = { 30, 60 }, stance = { "friendly", "neutral" }, tab = "trade", weight = 1, cooldownHours = 24,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_39a616a0c624ef") or getText("IGUI_ALifeRU_39a616a0c624ef")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4b4d61c43b56cd") or getText("IGUI_ALifeRU_4b4d61c43b56cd")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_9d80c11eaac16e") or getText("IGUI_ALifeRU_9d80c11eaac16e")), go = "deal", need = { item = "Base.Antibiotics", count = 2 }, effect = { take = { item = "Base.Antibiotics", count = 2 }, give = { item = "Base.WalkieTalkie2", count = 1 } } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_e8b8b927745e0a") or getText("IGUI_ALifeRU_e8b8b927745e0a")), go = "why" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ff9ad8a6b18112") or getText("IGUI_ALifeRU_ff9ad8a6b18112")), go = "keep" } } },
        deal = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_268db06e535918") or getText("IGUI_ALifeRU_268db06e535918")) }, effect = { memory = "law_sold_radio" }, finish = { afterMs = 3000, mood = "warm" } },
        why = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_073476db1ecaad") or getText("IGUI_ALifeRU_073476db1ecaad")) }, emote = "sigh", finish = { afterMs = 3000 } },
        keep = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ea9acd1dfa3820") or getText("IGUI_ALifeRU_ea9acd1dfa3820")) }, finish = { afterMs = 3000 } },
      } },

    { id = "law_npc_asks_d30", who = { blocs = { "law" } }, days = { 30, 60 }, stance = { "friendly", "neutral", "careful" }, tab = "trade", weight = 1, cooldownHours = 12,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_0c80704ff1676a") or getText("IGUI_ALifeRU_0c80704ff1676a")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_5c07e7e662042b") or getText("IGUI_ALifeRU_5c07e7e662042b")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_e715fa40b68ca9") or getText("IGUI_ALifeRU_e715fa40b68ca9")), go = "give", need = { item = "Base.Lighter", count = 1 }, effect = { take = { item = "Base.Lighter", count = 1 } } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_02aedffe91c341") or getText("IGUI_ALifeRU_02aedffe91c341")), go = "give", need = { item = "Base.Matches", count = 1 }, effect = { take = { item = "Base.Matches", count = 1 } } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_3042cbacba4e3d") or getText("IGUI_ALifeRU_3042cbacba4e3d")), go = "none" } } },
        give = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_5edde1321dbdc2") or getText("IGUI_ALifeRU_5edde1321dbdc2")) }, effect = { reward = "food_small", rep = 5 }, finish = { afterMs = 3000, mood = "warm" } },
        none = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_d03432bf319b33") or getText("IGUI_ALifeRU_d03432bf319b33")) }, finish = { afterMs = 3000 } },
      } },

    { id = "law_lower_weapon_d30", who = { blocs = { "law" } }, days = { 30, 60 }, stance = { "neutral", "careful" }, tab = "order", weight = 2, cooldownHours = 1,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_0c5269feb775d1") or getText("IGUI_ALifeRU_0c5269feb775d1")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_584da3a6cabdc2") or getText("IGUI_ALifeRU_584da3a6cabdc2")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_1994e356288dee") or getText("IGUI_ALifeRU_1994e356288dee")), go = "ground", effect = { rep = 4, memory = "law_lowered" } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_9402d5eb7da04b") or getText("IGUI_ALifeRU_9402d5eb7da04b")), go = "both" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ec29384c06d2c9") or getText("IGUI_ALifeRU_ec29384c06d2c9")), go = "no" } } },
        ground = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_5ba226cfcc8214") or getText("IGUI_ALifeRU_5ba226cfcc8214")) }, finish = { afterMs = 3000, mood = "warm" } },
        both = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_62903aaed4bfe0") or getText("IGUI_ALifeRU_62903aaed4bfe0")) }, effect = { rep = 1 }, finish = { afterMs = 3000 } },
        no = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b5acc89710681d") or getText("IGUI_ALifeRU_b5acc89710681d")) }, emote = "angry", finish = { afterMs = 2500, mood = "cold" } },
      } },

    { id = "law_test_truth_d30", who = { blocs = { "law" } }, days = { 30, 60 }, stance = { "neutral", "careful" }, tab = "ask", weight = 1, cooldownHours = 24,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_04edc56cac1677") or getText("IGUI_ALifeRU_04edc56cac1677")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c3b47ee37940f1") or getText("IGUI_ALifeRU_c3b47ee37940f1")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_62cd593698e5a4") or getText("IGUI_ALifeRU_62cd593698e5a4")), go = "left" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ffd0abb3566d5b") or getText("IGUI_ALifeRU_ffd0abb3566d5b")), go = "scared" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4186e7744c2cee") or getText("IGUI_ALifeRU_4186e7744c2cee")), go = "either" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_6844887aa3458a") or getText("IGUI_ALifeRU_6844887aa3458a")), go = "nothing" } } },
        left = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_63f6f7e53bb183") or getText("IGUI_ALifeRU_63f6f7e53bb183")) }, effect = { rep = 5, memory = "law_test_passed" }, finish = { afterMs = 3000, mood = "warm" } },
        scared = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_26bcd429903ba0") or getText("IGUI_ALifeRU_26bcd429903ba0")) }, effect = { rep = 4, memory = "law_test_passed" }, finish = { afterMs = 3000, mood = "warm" } },
        either = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f32accdb4ac66d") or getText("IGUI_ALifeRU_f32accdb4ac66d")) }, effect = { rep = 1 }, finish = { afterMs = 3000 } },
        nothing = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_87d9f108d68293") or getText("IGUI_ALifeRU_87d9f108d68293")) }, finish = { afterMs = 2500, mood = "cold" } },
      } },

    { id = "law_raids_d30", who = { blocs = { "law" } }, days = { 30, 100000 }, stance = { "friendly", "neutral", "careful" }, tab = "info", weight = 1, cooldownHours = 12,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_19a420f0715119") or getText("IGUI_ALifeRU_19a420f0715119")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_3766c89c26c7ea") or getText("IGUI_ALifeRU_3766c89c26c7ea")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_2118b159f2ad40") or getText("IGUI_ALifeRU_2118b159f2ad40")), go = "watched" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_12dc84eacb6075") or getText("IGUI_ALifeRU_12dc84eacb6075")), go = "come" } } },
        watched = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_351373f5e56fd3") or getText("IGUI_ALifeRU_351373f5e56fd3")) }, effect = { rep = 1 }, finish = { afterMs = 3000 } },
        come = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b5377d3672fdae") or getText("IGUI_ALifeRU_b5377d3672fdae")) }, finish = { afterMs = 3000 } },
      } },

    { id = "law_prison_d30", who = { blocs = { "law" } }, days = { 30, 100000 }, stance = { "friendly", "neutral", "careful" }, tab = "info", weight = 1, cooldownHours = 24,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_71c2ca32d5679c") or getText("IGUI_ALifeRU_71c2ca32d5679c")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_1a42a89477ba56") or getText("IGUI_ALifeRU_1a42a89477ba56")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_649a2f10bbceb1") or getText("IGUI_ALifeRU_649a2f10bbceb1")), go = "peace" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_dfd193d0918559") or getText("IGUI_ALifeRU_dfd193d0918559")), go = "hit" } } },
        peace = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_5d4724d8ceaf6b") or getText("IGUI_ALifeRU_5d4724d8ceaf6b")) }, finish = { afterMs = 3000 } },
        hit = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_fbc55d7fc03573") or getText("IGUI_ALifeRU_fbc55d7fc03573")) }, finish = { afterMs = 3000 } },
      } },

    { id = "law_courthouse_d30", who = { blocs = { "law" }, factions = { "alife_courthouse" } }, days = { 30, 100000 }, stance = { "neutral", "careful" }, tab = "ask", weight = 1, cooldownHours = 24,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_367ac937e059eb") or getText("IGUI_ALifeRU_367ac937e059eb")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_64d27fce2ab9e2") or getText("IGUI_ALifeRU_64d27fce2ab9e2")) }, emote = "smile", choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_723a52bfd48bbb") or getText("IGUI_ALifeRU_723a52bfd48bbb")), go = "amazing" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_446ded72fa0555") or getText("IGUI_ALifeRU_446ded72fa0555")), go = "dead" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_564b2efd74c420") or getText("IGUI_ALifeRU_564b2efd74c420")), go = "citizen", need = { flag = "law_ledger_alive" } } } },
        amazing = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_9e872d7e8544f2") or getText("IGUI_ALifeRU_9e872d7e8544f2")) }, effect = { rep = 2 }, finish = { afterMs = 3000, mood = "warm" } },
        dead = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f15ee49586a10b") or getText("IGUI_ALifeRU_f15ee49586a10b")) }, finish = { afterMs = 3000 } },
        citizen = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_617d767bde8f0a") or getText("IGUI_ALifeRU_617d767bde8f0a")) }, effect = { rep = 4, memory = "law_citizen" }, finish = { afterMs = 3000, mood = "warm" } },
      } },

    { id = "law_heli_d30", who = { blocs = { "law" } }, days = { 30, 100000 }, stance = { "friendly", "neutral", "careful" }, tab = "info", weight = 1, cooldownHours = 24,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_46237a161cd5f7") or getText("IGUI_ALifeRU_46237a161cd5f7")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_9cbedeeab57173") or getText("IGUI_ALifeRU_9cbedeeab57173")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c468e0f7baee68") or getText("IGUI_ALifeRU_c468e0f7baee68")), go = "someone" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_db021dad1015a0") or getText("IGUI_ALifeRU_db021dad1015a0")), go = "drag" } } },
        someone = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_cf5ebbc4c1f228") or getText("IGUI_ALifeRU_cf5ebbc4c1f228")) }, finish = { afterMs = 3000 } },
        drag = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_bac4e25f49ab51") or getText("IGUI_ALifeRU_bac4e25f49ab51")) }, finish = { afterMs = 3000 } },
      } },

    { id = "law_cop_player_d30", who = { blocs = { "law" } }, days = { 30, 60 }, stance = { "friendly", "neutral", "careful" }, tab = "ask", weight = 1, cooldownHours = 48,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_acf2aed6f116d1") or getText("IGUI_ALifeRU_acf2aed6f116d1")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_608064f40c06ab") or getText("IGUI_ALifeRU_608064f40c06ab")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_62cba5e7cbc344") or getText("IGUI_ALifeRU_62cba5e7cbc344")), go = "cop", need = { profession = "police" } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4f47e10c91e205") or getText("IGUI_ALifeRU_4f47e10c91e205")), go = "vet", need = { profession = "veteran" } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_5480072fe53b1c") or getText("IGUI_ALifeRU_5480072fe53b1c")), go = "useless" } } },
        cop = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_fc706ee2a75595") or getText("IGUI_ALifeRU_fc706ee2a75595")) }, effect = { rep = 5, memory = "law_fellow_cop" }, next = "cop2" },
        cop2 = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_013e30ab0495fa") or getText("IGUI_ALifeRU_013e30ab0495fa")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f68d93998e512d") or getText("IGUI_ALifeRU_f68d93998e512d")), go = "short" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_d6ef9df26f14ec") or getText("IGUI_ALifeRU_d6ef9df26f14ec")), go = "keep" } } },
        short = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_049d76b1283550") or getText("IGUI_ALifeRU_049d76b1283550")) }, effect = { rep = 2 }, finish = { afterMs = 3000, mood = "warm" } },
        keep = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_49f5282a14a7f9") or getText("IGUI_ALifeRU_49f5282a14a7f9")) }, finish = { afterMs = 3000, mood = "warm" } },
        vet = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_7f77b897dbb5e3") or getText("IGUI_ALifeRU_7f77b897dbb5e3")) }, effect = { rep = 4, memory = "law_vet_known" }, finish = { afterMs = 3000, mood = "warm" } },
        useless = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f28b1829ca02c0") or getText("IGUI_ALifeRU_f28b1829ca02c0")) }, finish = { afterMs = 3000 } },
      } },

    { id = "law_ask_supplies_d30", who = { blocs = { "law" } }, days = { 30, 60 }, stance = { "friendly", "neutral", "careful" }, tab = "ask", weight = 1, cooldownHours = 24,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_190861e8920cdc") or getText("IGUI_ALifeRU_190861e8920cdc")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ad98068d4633ee") or getText("IGUI_ALifeRU_ad98068d4633ee")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_91428ce50cbbe0") or getText("IGUI_ALifeRU_91428ce50cbbe0")), go = "bottle" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_5a4c4a32129244") or getText("IGUI_ALifeRU_5a4c4a32129244")), go = "creek" } } },
        bottle = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b59469e8515774") or getText("IGUI_ALifeRU_b59469e8515774")) }, effect = { give = { item = "Base.WaterBottle", count = 1 } }, finish = { afterMs = 3000, mood = "warm" } },
        creek = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_79a87305b87813") or getText("IGUI_ALifeRU_79a87305b87813")) }, finish = { afterMs = 3000 } },
      } },

    { id = "law_npc_surrender_d30", who = { blocs = { "law" } }, days = { 30, 60 }, stance = { "friendly", "neutral", "careful", "hostile" }, tab = "order", weight = 1, cooldownHours = 6,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_918bd235fa3ee6") or getText("IGUI_ALifeRU_918bd235fa3ee6")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_8dde1c6eb1d568") or getText("IGUI_ALifeRU_8dde1c6eb1d568")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_64247e1a46f367") or getText("IGUI_ALifeRU_64247e1a46f367")), go = "down", need = { armed = true }, effect = { surrender = true, rep = -6 } },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_32df18031b6d4d") or getText("IGUI_ALifeRU_32df18031b6d4d")), go = "not_n" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_90ae6ce581dd2f") or getText("IGUI_ALifeRU_90ae6ce581dd2f")), go = "ok" } } },
        down = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_6f180f07a86cad") or getText("IGUI_ALifeRU_6f180f07a86cad")) }, effect = { give = { item = "Base.Bullets9mmBox", count = 1 }, memory = "law_robbed" }, finish = { afterMs = 2500, mood = "cold" } },
        not_n = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_9692d3b7a1474b") or getText("IGUI_ALifeRU_9692d3b7a1474b")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_05647a4d70bfe5") or getText("IGUI_ALifeRU_05647a4d70bfe5")), go = "sit" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ccee596be075fa") or getText("IGUI_ALifeRU_ccee596be075fa")), go = "sleep" } } },
        ok = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_8a498fa7772c58") or getText("IGUI_ALifeRU_8a498fa7772c58")) }, next = "not_n" },
        sit = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_435dcbfca310bf") or getText("IGUI_ALifeRU_435dcbfca310bf")) }, effect = { rep = 5 }, finish = { afterMs = 3000, mood = "warm" } },
        sleep = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_cde238f45bc89a") or getText("IGUI_ALifeRU_cde238f45bc89a")) }, finish = { afterMs = 3000 } },
      } },

    { id = "law_player_surrender_d30", who = { blocs = { "law" } }, days = { 30, 60 }, stance = { "friendly", "neutral", "careful", "hostile" }, tab = "order", weight = 1, cooldownHours = 1,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b3c1352f604537") or getText("IGUI_ALifeRU_b3c1352f604537")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_3a7c0f2eeed729") or getText("IGUI_ALifeRU_3a7c0f2eeed729")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b6fc56d5568842") or getText("IGUI_ALifeRU_b6fc56d5568842")), go = "live" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_7e8ea3592580a4") or getText("IGUI_ALifeRU_7e8ea3592580a4")), go = "leave" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4564dc909fca55") or getText("IGUI_ALifeRU_4564dc909fca55")), go = "cop" } } },
        live = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_06ec4241c826e2") or getText("IGUI_ALifeRU_06ec4241c826e2")) }, finish = { afterMs = 3000 } },
        leave = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_05975d6db756ed") or getText("IGUI_ALifeRU_05975d6db756ed")) }, effect = { rep = 1 }, finish = { afterMs = 3000 } },
        cop = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_7198d64891440b") or getText("IGUI_ALifeRU_7198d64891440b")) }, emote = "sigh", effect = { rep = 2 }, finish = { afterMs = 3000 } },
      } },

    { id = "law_miss_d30", who = { blocs = { "law" } }, days = { 30, 100000 }, stance = { "friendly", "neutral", "careful" }, tab = "ask", weight = 1, cooldownHours = 48,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_368a142614eb93") or getText("IGUI_ALifeRU_368a142614eb93")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_27093d92e616f3") or getText("IGUI_ALifeRU_27093d92e616f3")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_03e1079fdbffc4") or getText("IGUI_ALifeRU_03e1079fdbffc4")), go = "nice" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_cb32b020fa00cd") or getText("IGUI_ALifeRU_cb32b020fa00cd")), go = "shower" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_692301eba689b4") or getText("IGUI_ALifeRU_692301eba689b4")), go = "people" } } },
        nice = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_060852dd48a1c0") or getText("IGUI_ALifeRU_060852dd48a1c0")) }, emote = "smile", finish = { afterMs = 3000, mood = "warm" } },
        shower = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_91c0deb87af170") or getText("IGUI_ALifeRU_91c0deb87af170")) }, emote = "laugh", effect = { rep = 1 }, finish = { afterMs = 3000, mood = "warm" } },
        people = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_9e149459aaae2c") or getText("IGUI_ALifeRU_9e149459aaae2c")) }, emote = "sigh", finish = { afterMs = 3000 } },
      } },

    { id = "law_woods_d30", who = { blocs = { "law" }, factions = { "alife_conservation_remnants", "alife_conservation" } }, days = { 30, 100000 }, stance = { "neutral", "careful" }, tab = "info", weight = 1, cooldownHours = 24,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_6f28493679f362") or getText("IGUI_ALifeRU_6f28493679f362")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_9d8cd5ff19f4fe") or getText("IGUI_ALifeRU_9d8cd5ff19f4fe")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_860c7d7b5c7ca0") or getText("IGUI_ALifeRU_860c7d7b5c7ca0")), go = "track" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a78a290ea949e2") or getText("IGUI_ALifeRU_a78a290ea949e2")), go = "meat" } } },
        track = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f2b51135f5c6b3") or getText("IGUI_ALifeRU_f2b51135f5c6b3")) }, effect = { rep = 2 }, finish = { afterMs = 3000 } },
        meat = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_3e611171c53283") or getText("IGUI_ALifeRU_3e611171c53283")) }, finish = { afterMs = 3000 } },
      } },

    { id = "law_corrections_d30", who = { blocs = { "law" }, factions = { "alife_corrections_remnants", "alife_rosewood_corrections" } }, days = { 30, 100000 }, stance = { "neutral", "careful" }, tab = "ask", weight = 1, cooldownHours = 48,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_3bc8787f2c0bca") or getText("IGUI_ALifeRU_3bc8787f2c0bca")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_fa773c44a9f38e") or getText("IGUI_ALifeRU_fa773c44a9f38e")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_90698575ecc5db") or getText("IGUI_ALifeRU_90698575ecc5db")), go = "work" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_0be45ee1617236") or getText("IGUI_ALifeRU_0be45ee1617236")), go = "insane" } } },
        work = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_96fd38e374dcad") or getText("IGUI_ALifeRU_96fd38e374dcad")) }, finish = { afterMs = 3000 } },
        insane = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f04e59fd9883ad") or getText("IGUI_ALifeRU_f04e59fd9883ad")) }, emote = "laugh", finish = { afterMs = 3000, mood = "warm" } },
      } },

    { id = "law_season_d30", who = { blocs = { "law" } }, days = { 30, 100000 }, stance = { "friendly", "neutral", "careful" }, tab = "info", weight = 1, cooldownHours = 24,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_76814acc1a968f") or getText("IGUI_ALifeRU_76814acc1a968f")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ea52b9d9466664") or getText("IGUI_ALifeRU_ea52b9d9466664")) }, choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_eb6bafe9c007a2") or getText("IGUI_ALifeRU_eb6bafe9c007a2")), go = "tips" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f1c7ecb39bcb00") or getText("IGUI_ALifeRU_f1c7ecb39bcb00")), go = "cold" } } },
        tips = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_427ec9517da698") or getText("IGUI_ALifeRU_427ec9517da698")) }, finish = { afterMs = 3000 } },
        cold = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_dae57e105b01fd") or getText("IGUI_ALifeRU_dae57e105b01fd")) }, finish = { afterMs = 3000 } },
      } },

    { id = "law_regret_d30", who = { blocs = { "law" } }, days = { 30, 100000 }, stance = { "friendly", "neutral" }, tab = "ask", weight = 1, cooldownHours = 72,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_aa46eda87c8e72") or getText("IGUI_ALifeRU_aa46eda87c8e72")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_cabaa3b00990bb") or getText("IGUI_ALifeRU_cabaa3b00990bb")) }, emote = "look_away", choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b5ee761aff9576") or getText("IGUI_ALifeRU_b5ee761aff9576")), go = "know" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_1b8f20c691dfe7") or getText("IGUI_ALifeRU_1b8f20c691dfe7")), go = "same" } } },
        know = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_37c95d0a1d71dc") or getText("IGUI_ALifeRU_37c95d0a1d71dc")) }, effect = { rep = 2 }, finish = { afterMs = 3000 } },
        same = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_cce17b90d77d78") or getText("IGUI_ALifeRU_cce17b90d77d78")) }, finish = { afterMs = 3000 } },
      } },

    { id = "law_joke_d30", who = { blocs = { "law" } }, days = { 30, 100000 }, stance = { "friendly", "neutral" }, tab = "ask", weight = 1, cooldownHours = 48,
      prompt = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_acfd39d8d6fffd") or getText("IGUI_ALifeRU_acfd39d8d6fffd")),
      nodes = {
        start = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_eb8a3bacdd5139") or getText("IGUI_ALifeRU_eb8a3bacdd5139")) }, emote = "laugh", choices = {
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_41b72d4bd08668") or getText("IGUI_ALifeRU_41b72d4bd08668")), go = "laugh" },
          { text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_16dbe6d8b791d3") or getText("IGUI_ALifeRU_16dbe6d8b791d3")), go = "grim" } } },
        laugh = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_7c7a5f81e89fb2") or getText("IGUI_ALifeRU_7c7a5f81e89fb2")) }, effect = { rep = 2 }, finish = { afterMs = 3000, mood = "warm" } },
        grim = { npc = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_64543ff963eb94") or getText("IGUI_ALifeRU_64543ff963eb94")) }, finish = { afterMs = 3000 } },
      } }
  },
}
