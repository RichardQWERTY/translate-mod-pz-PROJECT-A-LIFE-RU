#!/usr/bin/env python3
"""Ручные правки поверх машинного перевода: названия фракций, имена, точечные фиксы."""
import json
import os
import re

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
RU_DIR = os.path.join(ROOT, "build/ProjectALifeNPCs-RU/42.20/media/lua/shared/Translate/RU")
EN_DIR = os.path.join(ROOT, "ProjectALifeNPCs/42.20/media/lua/shared/Translate/EN")

# Вымышленные и реальные организации: латиница -> русский
FACTION = {
    "American Red Cross": "Американский Красный Крест",
    "Blackglass Detachment": "Отряд «Чёрное стекло»",
    "Bloods": "«Бладс»",
    "Chicago Outfit": "Чикагская группировка",
    "Cornbread Mafia": "Мафия «Кукурузный хлеб»",
    "Crips": "«Крипс»",
    "Delta Force": "«Дельта»",
    "Dixie Mafia": "Диксийская мафия",
    "First Family": "Первая семья",
    "Gangster Disciples": "«Гэнгста Диссайплс»",
    "Ireland Army Hospital": "Армейский госпиталь Ирландии",
    "Kentucky Guard": "Национальная гвардия Кентукки",
    "Kentucky Guard Remnants": "Остатки Национальной гвардии Кентукки",
    "Tolliver Freight": "«Толливер Фрахт»",
    "US Army Armor School Cadre": "Кадровый состав бронетанкового училища армии США",
    "United States Mint Police": "Полиция монетного двора США",
    "Vice Lords": "«Вайс Лордс»",
    "Argent Isolation Corps": "Корпус изоляции «Аргент»",
    "Iron Orchard Raiders": "Рейдеры Железного сада",
    "Six Mile Boys": "Парни с Шестой Мили",
    "Kettle Works Crew": "Бригада «Кетл-Уоркс»",
    "Outlaws MC": "«Аутло» МК",
    "Grim Reapers MC": "«Мрачные жнецы» МК",
    "Undertakers MC": "«Гробовщики» МК",
    "101st Airborne": "101-я воздушно-десантная",
    "Blackglass Detachment": "Отряд «Чёрное стекло»",
    "Six Mile": "Шестая Миля",
}

# Имена людей в парах «Имя — роль»
PERSON = {
    "Reverend Amos": "Преподобный Эймос",
    "Big Lou": "Большой Лу",
    "Dell Tolliver": "Делл Толливер",
    "Wade Pruitt": "Уэйд Прюитт",
}

# Точечные правки по английскому тексту
OVERRIDE = {
    "More  /  {page} of {count}": "Ещё  /  {page} из {count}",
    "PLAYER  -": "ИГРОК  —",
    "Outpost squad out": "Отряд аванпоста на вылазке",
    "The clicked tile": "Клик по клетке",
    "Wound check - {name}": "Осмотр ран — {name}",
    "101st Airborne - Knox Cordon Detachment": "101-я воздушно-десантная — отряд «Нокс-Кордон»",
    "101st Airborne - Knox Cordon Detachment Lead": "101-я воздушно-десантная — командир отряда «Нокс-Кордон»",
    "Ex-Service": "Бывшие военные",
    "Weapons": "Оружие",
    "Spawn squad here": "Заспавнить отряд здесь",
    "Players closer than this count as one group when A-Life plans NPCs around them. 0 takes it from Server size: 180, Huge 160.\nDefault 0.": "Игроки ближе этого считаются одной группой, когда A-Life планирует NPC вокруг них. 0 берёт из размера сервера: 180 (для «Огромного» — 160).\nПо умолчанию 0.",
}

# Правки подстрок (регистр, устойчивые опечатки модели)
SUBSTR = {
    "Рейдеры Железного Сада": "Рейдеры Железного сада",
    "Отряд Чёрного Стекла": "Отряд «Чёрное стекло»",
    "[Expert]": "[EXPERT]",
    "страница Expert": "страница EXPERT",
    "Solo/Co-op": "Соло/Кооп",
    "Соло / Кооп": "Соло/Кооп",
    "Max hostile NPCs": "макс. враждебных NPC",
    "Lowest server NPC cap under load": "Наименьший лимит NPC на сервере под нагрузкой",
    "Включено:": "Вкл.:",
    "Выключено:": "Выкл.:",
    "Max hostile NPC": "макс. враждебных NPC",
}

# Слова, которые заменяются только целиком (границы слова)
SUBSTR_WORD = {
    "Small": "Малый",
    "Large": "Большой",
    "Huge": "Огромный",
}

PAIR = re.compile(r"^(.{1,40}?) — (.+)$")


def main():
    for name in os.listdir(RU_DIR):
        if not name.endswith(".json"):
            continue
        base = name[:-5]
        en = json.load(open(os.path.join(EN_DIR, name), encoding="utf-8"))
        ru = json.load(open(os.path.join(RU_DIR, name), encoding="utf-8"))
        changed = 0

        by_value = {}
        for k, v in en.items():
            by_value.setdefault(v, []).append(k)

        for en_text, new_ru in OVERRIDE.items():
            for k in by_value.get(en_text, []):
                if ru.get(k) != new_ru:
                    ru[k] = new_ru
                    changed += 1

        # пары «кто — роль»: чиним только левую часть
        for k, v in en.items():
            m = PAIR.match(ru.get(k, ""))
            if not m:
                continue
            head, tail = m.group(1), m.group(2)
            fixed = FACTION.get(head) or PERSON.get(head)
            if fixed and fixed != head:
                ru[k] = f"{fixed} — {tail}"
                changed += 1

        # отдельно стоящие названия фракций
        for en_text, new_ru in FACTION.items():
            for k in by_value.get(en_text, []):
                if ru.get(k) != new_ru:
                    ru[k] = new_ru
                    changed += 1

        # правки подстрок
        for k, v in list(ru.items()):
            new = v
            for a, b in SUBSTR.items():
                new = new.replace(a, b)
            for a, b in SUBSTR_WORD.items():
                new = re.sub(r"\b" + re.escape(a) + r"\b", b, new)
            if new != v:
                ru[k] = new
                changed += 1

        with open(os.path.join(RU_DIR, name), "w", encoding="utf-8") as f:
            json.dump(ru, f, ensure_ascii=False, indent=2)
            f.write("\n")
        print(f"{base}: changed {changed}")


if __name__ == "__main__":
    main()
