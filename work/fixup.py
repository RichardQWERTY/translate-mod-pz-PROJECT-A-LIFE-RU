#!/usr/bin/env python3
"""Deterministic cleanup of the RU strings produced by the bulk translator.

Rules
  1. Every "Name - Role" pair uses an em dash: "Имя — роль".
  2. Person names are always in Cyrillic (variant taken from the corpus itself).
  3. Role titles are lowercase and consistent: one canonical Russian form per
     English role, majority-voted over the corpus, with a manual override list
     for the ones where the machine translation picked a wrong/awkward word.
  4. Stray ASCII " - " inside regular sentences becomes " — ".
"""
import json
import os
import re
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
EN_PATH = os.path.join(ROOT, "ProjectALifeNPCs/42.20/media/lua/shared/Translate/EN/IG_UI.json")
RU_PATH = os.path.join(ROOT, "build/ProjectALifeNPCs-RU/42.20/media/lua/shared/Translate/RU/IG_UI.json")

PAIR = re.compile(r"^([A-Za-z0-9'\.]+(?: [A-Za-z0-9'\.]+){0,4}) - (.+)$")
NAME_OK = re.compile(r"^[A-Z][a-z]+$")
CYR = re.compile(r"[А-Яа-яЁё]")

# роль -> канонический русский вариант
ROLE_OVERRIDE = {
    "Deputy": "помощник шерифа",
    "Chief Deputy": "старший помощник шерифа",
    "Reserve Deputy": "помощник шерифа из резерва",
    "Trooper": "полицейский",
    "Trooper First Class": "полицейский первого класса",
    "Cadet Trooper": "полицейский-курсант",
    "Veteran Trooper": "полицейский-ветеран",
    "Corrections Officer": "надзиратель",
    "Traffic Officer": "офицер дорожной службы",
    "Rookie Officer": "офицер-новобранец",
    "Transport Officer": "офицер конвоя",
    "Booking Officer": "офицер регистрации",
    "Tower Officer": "офицер вышки",
    "Senior Officer": "старший офицер",
    "Wildlife Officer": "офицер по охране дикой природы",
    "Game Warden": "егерь",
    "Trail Ranger": "лесной рейнджер",
    "Seasonal Ranger": "сезонный рейнджер",
    "Team Leader": "командир отряда",
    "Squad Leader": "командир отряда",
    "Marksman": "меткий стрелок",
    "Supply Clerk": "кладовщик",
    "Equipment Operator": "оператор техники",
    "Platoon Sergeant": "сержант взвода",
    "Demolitions Specialist": "специалист по подрыву",
    "Combat Engineer": "боевой инженер",
    "Radio Operator": "радист",
    "Clerk": "продавец",
    "Hardware Clerk": "продавец хозтоваров",
    "Parts Counter": "продавец запчастей",
    "EMT": "парамедик",
    "Paramedic": "фельдшер",
    "Nurse Volunteer": "медсестра-волонтёр",
    "Logistics Volunteer": "волонтёр по снабжению",
    "Social Worker": "соцработник",
    "Probationary Firefighter": "пожарный-стажёр",
    "Crew Chief": "бригадир",
    "Crew Leader": "главарь группы",
    "Runner": "посыльный",
    "Old Runner": "старый посыльный",
    "Scavenger": "мусорщик",
    "Looter": "мародёр",
    "Raider": "рейдер",
    "Bruiser": "громила",
    "Breacher": "взломщик",
    "Bagman": "курьер",
    "Shot Caller": "главарь",
    "Predator": "хищник",
    "Prisoner": "заключённый",
    "Reservist": "резервист",
    "Outrider": "замыкающий",
    "Old Associate": "старый соучастник",
    "Old Lady": "жена байкера",
    "Prospect": "кандидат в клуб",
    "Hang-Around": "прибившийся к клубу",
    "Road Captain": "капитан колонны",
    "Sergeant-at-Arms": "сержант по оружию",
    "Enforcer": "вышибала",
    "Veteran Biker": "ветеран-байкер",
    "President": "президент",
    "Net Hand": "рыбак с сетями",
    "Bank Fisher": "рыбак с берега",
    "Hauler": "грузчик",
    "Deckhand": "матрос",
    "Deck Boy": "юнга",
    "Old Skipper": "старый шкипер",
    "Trapper": "зверолов",
    "Guide": "проводник",
    "Grower": "растениевод",
    "Trimmer": "обрезчик",
    "Picker": "сборщик",
    "Worker": "рабочий",
    "Hand": "работник",
    "Hired Hand": "наёмный работник",
    "Old Hand": "бывалый",
    "Kin": "родня",
    "In-Law": "свойственник",
    "Spouse": "супруг(а)",
    "Neighbour": "сосед",
    "Retired Neighbour": "сосед-пенсионер",
    "Partner": "напарник",
    "Hitchhiker": "попутчик",
    "College Student": "студент",
    "Survivor": "выживший",
    "Traveller": "путешественник",
    "Wanderer": "странник",
    "Head of the House": "глава семьи",
    "Youth Minister": "молодёжный пастор",
    "Bookkeeper": "бухгалтер",
    "Still Hand": "самогонщик",
    "Apprentice": "ученик",
    "Cousin": "двоюродный брат",
    "Lot Boy": "мойщик машин",
    "Tow Driver": "водитель эвакуатора",
    "Old Mechanic": "старый механик",
    "Mc": "mc",
}


def canon_role(role):
    r = ROLE_OVERRIDE.get(role)
    if r:
        return r
    s = role.strip()
    if not s:
        return s
    # первая буква строчная, если это не аббревиатура
    if not re.fullmatch(r"[A-ZА-ЯЁ0-9\-]{2,}", s.split()[0]):
        s = s[0].lower() + s[1:]
    return s


def main():
    en = json.load(open(EN_PATH, encoding="utf-8"))
    ru = json.load(open(RU_PATH, encoding="utf-8"))

    # 1. карта имён: латиница -> кириллица (по варианту из корпуса)
    name_votes = {}
    for k, v in en.items():
        m = PAIR.match(v)
        if not m or not NAME_OK.fullmatch(m.group(1)):
            continue
        t = ru[k]
        head = t.split(" — ")[0] if " — " in t else (t.split(" - ")[0] if " - " in t else t)
        if CYR.search(head) and not re.search(r"[A-Za-z]", head):
            name_votes.setdefault(m.group(1), []).append(head.strip())
    name_map = {n: max(set(v), key=v.count) for n, v in name_votes.items()}

    # 2. голосование по ролям
    role_votes = {}
    for k, v in en.items():
        m = PAIR.match(v)
        if not m:
            continue
        t = ru[k]
        parts = t.rsplit(" — ", 1) if " — " in t else (t.rsplit(" - ", 1) if " - " in t else None)
        if not parts or len(parts) != 2:
            continue
        role_votes.setdefault(m.group(2), []).append(parts[1].strip())

    changed = 0
    for k, v in en.items():
        m = PAIR.match(v)
        if m:
            name, role = m.group(1), m.group(2)
            name_ru = name_map.get(name, name)
            role_ru = canon_role(role)
            if role not in ROLE_OVERRIDE and role in role_votes:
                votes = role_votes[role]
                # самый частый вариант, затем нормализуем регистр первой буквы
                best = max(set(votes), key=votes.count)
                role_ru = canon_role(best)
            new = f"{name_ru} — {role_ru}"
        else:
            new = ru[k].replace(" - ", " — ")
        if new != ru[k]:
            ru[k] = new
            changed += 1

    with open(RU_PATH, "w", encoding="utf-8") as f:
        json.dump(ru, f, ensure_ascii=False, indent=2)
        f.write("\n")
    print(f"changed {changed} of {len(ru)}")


if __name__ == "__main__":
    main()
