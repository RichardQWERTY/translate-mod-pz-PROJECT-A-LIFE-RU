#!/usr/bin/env python3
"""Shared helpers for the A-Life dialogue translation pipeline."""
import os
import re

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
BASE = os.path.join(ROOT, "ProjectALifeNPCs")
MOD_OUT = os.path.join(ROOT, "build", "ProjectALifeNPCs-RU")
WORK = os.path.join(ROOT, "work", "dlg")
SRC_DIR = os.path.join(WORK, "src")
SKEL_DIR = os.path.join(WORK, "skel")
OUT_DIR = os.path.join(WORK, "out")
CACHE = os.path.join(WORK, "cache.jsonl")

# --- dialogue sources -----------------------------------------------------
COMBAT_SHARDS = (
    "barks_aimed", "barks_ally", "barks_combat", "barks_contact", "barks_hit",
    "barks_horde", "barks_injured", "barks_mate", "barks_reload", "barks_zombie",
    "crew_barks", "war_late_barks_misc",
)
MIXED_SHARDS = ("barks_misc", "followb_barks", "barks_heard")
COMBAT_EVENTS = set("""
    HURT COMBAT_ATTACK RELOAD OUT_OF_AMMO LOW_AMMO WEAPON_JAM MELEE_ENGAGE TAKING_COVER
    UNDER_FIRE SUPPRESSED ALLY_HIT ALLY_DOWN LEADER_DOWN CONTACT_HOSTILE CONTACT_INFECTED
    FALL_BACK RETREAT PLEAD SURRENDER KILL_CONFIRMED HIT_CONFIRMED AFTER_FIGHT MEDIC_HELP
    AIMED_AT LEAVING_COVER ADVANCE STACK_UP BREACH BREACH_FAILED AMBUSH_READY AREA_OVERRUN
    RAID_RETREAT RAID_START WEAPON_SWITCH GRABBED KNOCKED_DOWN INFECTED_DOWN STEADY
    SUPPRESS_FIRE FLANK_COMPLETE FLANK_START LOST_TARGET WARN_BEFORE_ATTACK MULTIPLE_CONTACTS
    CLOSE_CONTACT HEARD_GUNSHOT HORDE_SPOTTED AREA_CLEAR ASK_AMMO BITE_AVOIDED BUILDING_SECURED
    COMBAT_END COVER_ME CRAWLER_SPOTTED FRIENDLY_FIRE GUN_FEAR HOLD_POSITION HOUSE_INFESTED
    NEAR_MISS REGROUP ROOM_CLEAR SPREAD_OUT SUPPORT_CALL WARNING_LOWER_WEAPON WARNING_STOP
    WOUNDED_HELP
""".split())
LUA_GLOBS = [
    *[f"42.20/media/lua/shared/ProjectALife/Talk/Data/ALifeDialogue_{name}_*.lua"
      for name in COMBAT_SHARDS + MIXED_SHARDS],
    "42.20/media/lua/shared/ProjectALife/Talk/Data/ALifeDialogue_replies_*.lua",
    "42.20/media/lua/shared/ProjectALife/Talk/Data/ALifeDialogue_yes_*.lua",
    "42.20/media/lua/shared/ProjectALife/Talk/Data/ALifeDialogue_no_*.lua",
    "42.20/media/lua/shared/ProjectALife/Talk/Data/ALifeDoLines_lines_*.lua",
    "42.20/media/lua/shared/ProjectALife/Talk/Trees/Data/ALifeTrees_*.lua",
    "42.20/media/lua/shared/ProjectALife/Talk/Data/ALifeDialogue_barks_talk_*.lua",
    "42.20/media/lua/shared/ProjectALife/Talk/Data/ALifeDialogue_barks_party_*.lua",
    "42.20/media/lua/shared/ProjectALife/Talk/Data/ALifeDialogue_barks_supply_*.lua",
    "42.20/media/lua/shared/ProjectALife/Talk/Data/ALifeDialogue_barks_task_*.lua",
    "42.20/media/lua/shared/ProjectALife/Talk/Data/ALifeDialogue_barks_greet_*.lua",
]
LUA_FILES = [
    "42.20/media/lua/shared/ProjectALife/Talk/ALifeTalkQuestionRows.lua",
    "42.20/media/lua/shared/ProjectALife/Talk/ALifeTalk4Ask.lua",
    "42.20/media/lua/shared/ProjectALife/Talk/ALifeTalk5Home.lua",
    "42.20/media/lua/shared/ProjectALife/Talk/ALifeTalk3React.lua",
    "42.20/media/lua/shared/ProjectALife/Talk/ALifeTalk6Lines.lua",
    "42.20/media/lua/shared/ProjectALife/Talk/ALifeTalkRowLines.lua",
    "42.20/media/lua/shared/ProjectALife/Talk/ALifeTalkGeneral.lua",
    "42.20/media/lua/shared/ProjectALife/Talk/ALifeTalkOrderRows.lua",
    "42.20/media/lua/shared/ProjectALife/Talk/ALifeTalkWinterRows.lua",
    "42.20/media/lua/shared/ProjectALife/Talk/ALifeTalkSituation.lua",
    "42.20/media/lua/shared/ProjectALife/Talk/ALifeTalkTreesData.lua",
    "42.20/media/lua/shared/ProjectALife/Talk/ALifeFactionTalkLines.lua",
    "42.20/media/lua/shared/ProjectALife/Talk/ALifeFactionTalkData.lua",
    "42.20/media/lua/shared/ProjectALife/Talk/ALifeDialogueRoles.lua",
    "42.20/media/lua/shared/ProjectALife/Talk/ALifeDialogueGuard.lua",
    "42.20/media/lua/shared/ProjectALife/Talk/Trees/ALifeTreeRegistry.lua",
    "42.20/media/lua/shared/ProjectALife/Talk/ALifeFactionTalk.lua",
    "42.20/media/lua/shared/ProjectALife/Talk/ALifePartyRows.lua",
    "42.20/media/lua/shared/ProjectALife/Talk/ALifeHomeLeaveRows.lua",
    "42.20/media/lua/shared/ProjectALife/Talk/ALifeTalk6.lua",
    "42.20/media/lua/shared/ProjectALife/Missions/ALifeTaskBoardText.lua",
]

ALIFE_FILES = [
    "common/alife_runtime/visitors/nodes_%02d.alife" % i for i in range(1, 16)
] + [
    "common/alife_runtime/visitors/questions.alife",
    "common/alife_runtime/visitors/events.alife",
    "common/alife_runtime/visitors/archetypes.alife",
    "common/alife_runtime/visitors/lines_01.alife",
] + [
    "common/alife_runtime/visitors/people_%02d.alife" % i for i in range(1, 16)
]

# server-side conversation scripts whose English strings are sent to the client
# raw (not through Text.ui); sentence-like literals are extracted from them
SERVER_SENT_FILES = [
    "server/ProjectALife/Talk/ALifeTalk.lua",
    "server/ProjectALife/Talk/ALifeTalk5HomeServer.lua",
    "server/ProjectALife/Talk/ALifeTalkOrders.lua",
    "server/ProjectALife/Talk/ALifeTalkSocial.lua",
    "server/ProjectALife/Talk/ALifeTalkSupplies.lua",
    "server/ProjectALife/Talk/ALifeTalkQuestions.lua",
    "server/ProjectALife/Talk/ALifeAnswerChannel.lua",
    "server/ProjectALife/Talk/ALifeFactionTalkServer.lua",
    "server/ProjectALife/Talk/ALifeParty.lua",
    "server/ProjectALife/Talk/ALifeTreeOpener.lua",
    "server/ProjectALife/Talk/ALifeTreeServer.lua",
    "server/ProjectALife/Visitors/ALifeVisitLeave.lua",
    "server/ProjectALife/Visitors/ALifeVisitorJoin.lua",
    "server/ProjectALife/Visitors/ALifeVisitorLife.lua",
    "server/ProjectALife/Visitors/ALifeVisitorReact.lua",
    "server/ProjectALife/Visitors/ALifeVisitorDirector.lua",
    "server/ProjectALife/Visitors/ALifeVisitorWardrobe.lua",
]


def is_server_sentence(value):
    if not re.search(r"[A-Za-z] [A-Za-z]", value) or len(value) < 8:
        return False
    if re.search(r"%[a-z]|\\n|\\t", value):
        return False
    v = value.strip()
    if v.startswith(("ProjectALife", "Base.", "Talk_", "Orders_", "Iso", "[")):
        return False
    if re.match(r"^[A-Za-z0-9_]+$", v):
        return False
    if re.match(r"^[a-z]+_[a-z]", v):
        return True  # gate keys of server tables, filtered by caller
    if is_meta(value) or is_code(value):
        return False
    return True

# .alife keys whose value is display text
ALIFE_TEXT_EXACT = {"a.label", "card.desc", "name.first", "name.last"}


def alife_is_text(key):
    if key in ALIFE_TEXT_EXACT:
        return True
    head, _, sub = key.partition(".")
    if head == "t":
        return True
    if head == "origin":
        return sub != "workKind"
    if head == "ch" and sub.endswith(".label"):
        return True
    return False


# Lua files that are code, not dialogue text
LUA_SKIP_FILES = {"ALifeDialogueGuard.lua", "ALifeTreeRegistry.lua"}

# files where only named table fields are shown to the player (the rest are
# input-matching patterns, ids and categories)
LUA_KEY_FIELDS = {
    "ALifePartyRows.lua": {"text", "tip"},
    "ALifeHomeLeaveRows.lua": {"text", "tip"},
    "ALifeTalk6.lua": {"text", "impact", "risk"},
    "ALifeFactionTalk.lua": {"text"},
}

LUA_PATTERN_RE = re.compile(r"%[a-zA-Z()%.%[%]%+%-%*%?%^%$]")
ESCAPE_RE = re.compile(r"\\[ntr\\'\"]")


def is_code(value):
    """True for Lua patterns, paths and other non-display strings."""
    if not re.search(r"[^\W\d_]", value):
        return True
    if value.startswith("ProjectALife/") or value.startswith("at "):
        return True
    if "\\" in value:
        return True
    if LUA_PATTERN_RE.search(value) or ESCAPE_RE.search(value):
        return True
    if value.startswith("^") or value.endswith("$") or value.startswith("@"):
        return True
    if "([" in value or "[^" in value or value.startswith("["):
        return True
    return False


def sources():
    """Return absolute paths of every source file, Lua first."""
    import glob
    out = []
    for g in LUA_GLOBS:
        out.extend(sorted(glob.glob(os.path.join(BASE, g))))
    out.extend(os.path.join(BASE, p) for p in LUA_FILES)
    out.extend(os.path.join(BASE, "42.20/media/lua/" + p) for p in SERVER_SENT_FILES)
    out.extend(os.path.join(BASE, p) for p in ALIFE_FILES)
    seen, uniq = set(), []
    for p in out:
        if p not in seen and os.path.exists(p):
            seen.add(p)
            uniq.append(p)
    return uniq


def rel_of(path):
    return os.path.relpath(path, BASE).replace(os.sep, "/")


def key_of(rel):
    return rel.replace("/", "__")


# --- Lua scanning ---------------------------------------------------------

ID_RE = re.compile(r"^[A-Z][A-Z0-9_]*$")
GATE_RE = re.compile(r"^[a-z0-9]+=[^=]*(\|[a-z0-9]+=[^=]*)*$")
KEY_RE = re.compile(r"^[a-z0-9_]+$")


def is_meta(value):
    return value == "" or bool(ID_RE.match(value) or GATE_RE.match(value) or KEY_RE.match(value))


def scan_lua(src):
    """Yield (start, end, raw, value) for every quoted Lua string literal."""
    out, i, n = [], 0, len(src)
    while i < n:
        c = src[i]
        if c == "-" and src.startswith("--", i):
            j = src.find("\n", i)
            i = n if j < 0 else j
            continue
        if c in "\"'":
            q, j, buf = c, i + 1, []
            while j < n:
                if src[j] == "\\":
                    buf.append(src[j:j + 2])
                    j += 2
                    continue
                if src[j] == q:
                    break
                buf.append(src[j])
                j += 1
            raw = src[i + 1:j]
            value = raw.replace('\\"', '"').replace("\\'", "'").replace("\\\\", "\\")
            out.append((i, j + 1, raw, value))
            i = j + 1
            continue
        i += 1
    return out


def lua_escape(text):
    return text.replace("\\", "\\\\").replace('"', '\\"')


# --- placeholders ---------------------------------------------------------

PH_RE = re.compile(r"\{[^{}]*\}")

ALLOWED_LATIN = re.compile(
    r"\b(?:A-Life|ALife|NPC|PZ|KSP|SWAT|FBI|CDC|CB|TV|USA|US|OK|ID|HP|QA|M16|M60|JS-5|Muldraugh|"
    r"Rosewood|Louisville|Knox|Dixie|West Point|March Ridge|Kools|[Gg]racias|VFW|EBS|Walkman|"
    r"Raid|Skoal|Food Lion|IGA|Zippo|Kroger|National Geographic|Dairy Queen)\b"
)

# table keys that live inside the same Lua tables as the dialogue text
DOTTED_KEY_RE = re.compile(r"^[A-Z][A-Z0-9_]*\.[A-Za-z0-9_.]+$")
PIPE_GATE_RE = re.compile(r"^[A-Za-z0-9_]+(\|[A-Za-z0-9_]+)+$")
PREFIX_KEY_RE = re.compile(r"^[A-Z][A-Z0-9_]*\.$")
ITEM_ID_RE = re.compile(r"^[A-Z][A-Za-z0-9_]*\.[A-Za-z0-9_]+$")


def is_table_key(text):
    return bool(DOTTED_KEY_RE.match(text) or ID_RE.match(text) or GATE_RE.match(text)
                or KEY_RE.match(text) or PIPE_GATE_RE.match(text) or PREFIX_KEY_RE.match(text)
                or ITEM_ID_RE.match(text))


def placeholder_set(text):
    """Set of placeholder markers; gendered {g:a|b} collapses to {g:}."""
    out = set()
    for token in PH_RE.findall(text):
        out.add("{g:}" if token.startswith("{g:") else token)
    return out


def latin_words(text):
    stripped = PH_RE.sub(" ", text)
    stripped = ALLOWED_LATIN.sub(" ", stripped)
    return re.findall(r"[A-Za-z][A-Za-z'-]{2,}", stripped)


HOMOGLYPHS = {"a": "а", "c": "с", "e": "е", "o": "о", "p": "р", "x": "х", "y": "у", "k": "к",
              "m": "м", "t": "т", "h": "н", "b": "в", "u": "и", "n": "п", "r": "г"}


def mixed_words(text):
    """Words that mix Cyrillic and Latin letters, e.g. "чудaком" with a Latin 'a'."""
    out = []
    for word in PH_RE.sub(" ", text).split():
        core = word.strip(".,!?;:()«»\"'—–-")
        if not core or "-" in core:
            continue
        latin = re.findall(r"[A-Za-z]", core)
        cyrillic = re.findall(r"[А-Яа-яЁё]", core)
        if latin and len(cyrillic) >= 2:
            out.append(word)
    return out


def line_issues(en, ru):
    """check_line with an exemption for untranslatable table keys."""
    if ru == en and is_table_key(en):
        return []
    return check_line(en, ru)


def check_line(en, ru):
    """Return list of problems for a single translated line."""
    problems = []
    if not ru.strip():
        problems.append("пусто")
        return problems
    ph_en = {t for t in placeholder_set(en) if not t.startswith("{v:")}
    ph_ru = {t for t in placeholder_set(ru) if not t.startswith("{v:")}
    if ph_en != ph_ru:
        problems.append("плейсхолдеры %s != %s" % (sorted(ph_en), sorted(ph_ru)))
    extra_v = {t for t in placeholder_set(ru) if t.startswith("{v:")} - placeholder_set(en)
    if extra_v:
        problems.append("лишние подстановки %s" % sorted(extra_v))
    if "\n" in ru or "\r" in ru:
        problems.append("перенос строки")
    for word in latin_words(ru):
        problems.append("латиница: " + word)
    for word in mixed_words(ru):
        problems.append("смешанные буквы: " + word)
    allowed = max(len(en) * 1.7, len(en) + 24)
    if len(ru) > allowed:
        problems.append("длинно %d > %d" % (len(ru), int(allowed)))
    if re.search(r"[{}]", PH_RE.sub("", ru)):
        problems.append("лишние скобки {}")
    return problems
