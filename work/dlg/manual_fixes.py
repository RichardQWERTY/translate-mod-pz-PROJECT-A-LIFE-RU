#!/usr/bin/env python3
"""Hand-written corrections for lines the model keeps getting wrong.

Key: (relative source path, item index) -> Russian text.
Applied to work/dlg/out/<key>.json and appended to the cache.
"""
import json
import os
import sys

import translate as T
from common import OUT_DIR, SRC_DIR

FIXES = {
    ("42.20/media/lua/shared/ProjectALife/Missions/ALifeTaskBoardText.lua", 120):
        "Прошу, разыщи {name}. Поищи в стороне {where}",
    ("42.20/media/lua/shared/ProjectALife/Talk/ALifeFactionTalkLines.lua", 387):
        "Пожалуйста, мистер, хоть что-нибудь поесть, мы уже несколько дней крошки во рту не держали",
    ("42.20/media/lua/shared/ProjectALife/Talk/Data/ALifeDialogue_replies_ask_10.lua", 683):
        "Мы простыню на крышу повесили, «ПОМОГИТЕ» написали, с тех пор вертолёт дважды пролетал",
    ("42.20/media/lua/shared/ProjectALife/Talk/Data/ALifeDialogue_replies_ask_28.lua", 316):
        "Один рядом, видел недавно, остальные? Без понятия",
    ("42.20/media/lua/shared/ProjectALife/Talk/Data/ALifeDialogue_replies_door_1.lua", 268):
        "Помощник, сиди внутри, не выходи, рядом неприятности, вот и всё, что я хотел сказать",
    ("42.20/media/lua/shared/ProjectALife/Talk/Data/ALifeDialogue_replies_misc_3.lua", 11):
        "Слишком жарко для драки, слишком жарко для бега",
    ("42.20/media/lua/shared/ProjectALife/Talk/Data/ALifeDialogue_replies_thanks_1.lua", 150):
        "Поблагодари меня примерным поведением",
    ("42.20/media/lua/shared/ProjectALife/Talk/Data/ALifeDialogue_replies_thanks_1.lua", 271):
        "Спасибо? Хахаха, {himself} Злодей сказал спасибо — в рамочку повешу",
    ("42.20/media/lua/shared/ProjectALife/Talk/Data/ALifeDialogue_replies_warn_1.lua", 57):
        "Где неприятности? Показывай, {g:брат|сестра}, быстро",
    ("42.20/media/lua/shared/ProjectALife/Talk/Data/ALifeDoLines_lines_1.lua", 23):
        "*Лямки {v:his} рюкзака впиваются в плечи*",
}

GREET = "42.20/media/lua/shared/ProjectALife/Talk/Data/ALifeDialogue_barks_greet_"
for index, text in {
    144: "Двадцать лет на заводе «Форд» в Луисвилле и ни дня не пропустил, а теперь посмотри на меня",
    644: "С возвращением! Нам тут не хватало твоего стиля",
    645: "Рад тебя видеть, ты нам уже почти как помощник шерифа. Присаживайся",
    646: "{Sir}, приятно познакомиться. У нас в участке о вас много говорят",
    647: "Спасибо за всё, что ты для нас делаешь. Я серьёзно",
    648: "Если тебе что-то от нас нужно, только скажи",
    649: "От тебя пользы больше, чем от половины моих помощников, не в обиду им будь сказано",
    650: "Мы всё надеялись, что ты заглянешь. Рады тебя видеть",
    651: "У тебя здесь есть друзья, не забывай",
    653: "{Sir}, можно вас на минутку?",
    654: "Приятно познакомиться, {sir}. Весь участок о вас наслышан",
    655: "Большое спасибо за помощь. От всей души",
    656: "Если мы можем чем-то помочь, только скажи",
    657: "Знаешь, благодаря тебе в округе стало немного безопаснее",
    658: "Добро пожаловать, {sir}! Заходите в любое время",
    659: "Честно говоря, я рад, что это ты",
    661: "Ну, рад тебя видеть",
    662: "{sir}, для меня это честь. У нас в участке все о вас говорят",
    663: "Боже мой, это и ПРАВДА ты! Добро пожаловать! Дай пожму тебе руку",
    664: "А вот и {he}! За тебя у нас весь участок поднимает тосты",
}.items():
    FIXES[GREET + "1.lua", index] = text
FIXES[GREET + "2.lua", 265] = "Ты был в «Кеймарте»? Говорят, он закрыт, говорят, всё закрыто"
FIXES[GREET + "2.lua", 626] = "Доброе утро! А сладкой слойки у тебя не найдётся?"


def main():
    T.CACHE = T.load_cache()
    srcs = {}
    for path in SRC_DIR and os.listdir(SRC_DIR):
        if not path.endswith(".json"):
            continue
        data = json.load(open(os.path.join(SRC_DIR, path), encoding="utf-8"))
        srcs[data["rel"]] = (data, os.path.join(OUT_DIR, path))
    with open(os.path.join(os.path.dirname(__file__), "combat_fixes.json"), encoding="utf8") as f:
        combat = json.load(f)
    for rel, (data, _) in srcs.items():
        if data["kind"] == "combat":
            for item in data["items"]:
                if item["s"] in combat:
                    FIXES[rel, item["i"]] = combat[item["s"]]
    applied = 0
    for (rel, index), ru in FIXES.items():
        data, out_path = srcs[rel]
        item = next(it for it in data["items"] if int(it["i"]) == index)
        store = {}
        if os.path.exists(out_path):
            store = {int(k): v for k, v in json.load(open(out_path, encoding="utf-8")).items()}
        store[index] = ru
        with open(out_path, "w", encoding="utf-8") as f:
            json.dump({str(k): store[k] for k in sorted(store)}, f, ensure_ascii=False, indent=1)
        T.append_cache([(item["s"], ru)])
        applied += 1
        print("OK %s [%d]" % (rel, index))
    print("применено правок: %d" % applied)
    return 0


if __name__ == "__main__":
    sys.exit(main())
