ProjectALife = ProjectALife or {}

local Roles = {}
ProjectALife.DialogueRoles = Roles

Roles.definitions = {
    family_man = { label = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b4738010814448") or getText("IGUI_ALifeRU_b4738010814448")), register = "family", temperament = "fresh", male = "pal_american_survivor", female = "pal_american_female_survivor" },
    family_woman = { label = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_21ca6153d4aa30") or getText("IGUI_ALifeRU_21ca6153d4aa30")), register = "family", temperament = "fresh", male = "pal_american_survivor", female = "pal_american_female_survivor" },
    family_elder = { label = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_22befed042510e") or getText("IGUI_ALifeRU_22befed042510e")), register = "family", temperament = "seasoned", male = "pal_american_survivor", female = "pal_american_female_survivor" },
    family_youth = { label = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_7e063e2c029e3b") or getText("IGUI_ALifeRU_7e063e2c029e3b")), register = "family", temperament = "fresh", male = "pal_american_survivor", female = "pal_american_female_survivor" },
    civilian_man = { label = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_88b664b5d65646") or getText("IGUI_ALifeRU_88b664b5d65646")), register = "civilian", temperament = "fresh", male = "pal_american_survivor", female = "pal_american_female_survivor" },
    civilian_woman = { label = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_d6c5f9b40951fa") or getText("IGUI_ALifeRU_d6c5f9b40951fa")), register = "civilian", temperament = "fresh", male = "pal_american_survivor", female = "pal_american_female_survivor" },
    civilian_loner = { label = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_ad1b48dfa7ddf4") or getText("IGUI_ALifeRU_ad1b48dfa7ddf4")), register = "civilian", temperament = "seasoned", male = "pal_experienced", female = "pal_foreign_female_survivor" },
    worker = { label = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_25b03919fe11a3") or getText("IGUI_ALifeRU_25b03919fe11a3")), register = "worker", temperament = "seasoned", male = "pal_american_survivor", female = "pal_american_female_survivor" },
    rescue_firefighter = { label = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4b75b629a02102") or getText("IGUI_ALifeRU_4b75b629a02102")), register = "rescue", temperament = "seasoned", male = "pal_experienced", female = "pal_american_female_survivor" },
    rescue_medical = { label = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_76f11023cf12bd") or getText("IGUI_ALifeRU_76f11023cf12bd")), register = "rescue", temperament = "seasoned", male = "pal_scientist", female = "pal_american_female_survivor" },
    rescue_clergy = { label = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f654538aa1a362") or getText("IGUI_ALifeRU_f654538aa1a362")), register = "rescue", temperament = "seasoned", male = "pal_american_survivor", female = "pal_american_female_survivor" },
    law_deputy = { label = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_2c3703f87e1b56") or getText("IGUI_ALifeRU_2c3703f87e1b56")), register = "law", temperament = "seasoned", male = "pal_law_enforcement_operator", female = "pal_american_female_survivor" },
    law_sheriff = { label = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_d80e38d79441e2") or getText("IGUI_ALifeRU_d80e38d79441e2")), register = "law", temperament = "veteran", male = "pal_law_enforcement_team_lead", female = "pal_american_female_survivor" },
    law_officer = { label = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_5ebacafa5aeca2") or getText("IGUI_ALifeRU_5ebacafa5aeca2")), register = "law", temperament = "seasoned", male = "pal_law_enforcement_operator", female = "pal_american_female_survivor" },
    law_sergeant = { label = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_954044364f6f5a") or getText("IGUI_ALifeRU_954044364f6f5a")), register = "law", temperament = "veteran", male = "pal_law_enforcement_team_lead", female = "pal_american_female_survivor" },
    law_trooper = { label = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_1ed6545007d919") or getText("IGUI_ALifeRU_1ed6545007d919")), register = "law", temperament = "veteran", male = "pal_law_enforcement_operator", female = "pal_american_female_survivor" },
    law_corrections = { label = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_733b3021d1368a") or getText("IGUI_ALifeRU_733b3021d1368a")), register = "law", temperament = "seasoned", male = "pal_law_enforcement_operator", female = "pal_american_female_survivor" },
    swat_lead = { label = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_58502326f6b8ea") or getText("IGUI_ALifeRU_58502326f6b8ea")), register = "swat", temperament = "veteran", male = "pal_law_enforcement_team_lead", female = "pal_american_female_survivor" },
    swat_operator = { label = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_8811806136db23") or getText("IGUI_ALifeRU_8811806136db23")), register = "swat", temperament = "veteran", male = "pal_law_enforcement_operator", female = "pal_american_female_survivor" },
    soldier = { label = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_95c376fef24229") or getText("IGUI_ALifeRU_95c376fef24229")), register = "military", temperament = "seasoned", male = "pal_military", female = "pal_american_female_survivor" },
    soldier_nco = { label = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_70d1ba9b31e94b") or getText("IGUI_ALifeRU_70d1ba9b31e94b")), register = "military", temperament = "veteran", male = "pal_military", female = "pal_american_female_survivor" },
    soldier_green = { label = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_b248cc5e6d9e23") or getText("IGUI_ALifeRU_b248cc5e6d9e23")), register = "military", temperament = "fresh", male = "pal_military", female = "pal_american_female_survivor" },
    deserter = { label = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f5109e69fee5c4") or getText("IGUI_ALifeRU_f5109e69fee5c4")), register = "outlaw", temperament = "seasoned", male = "pal_paramilitary", female = "pal_american_female_survivor" },
    militia = { label = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_bcad9d456cbf4a") or getText("IGUI_ALifeRU_bcad9d456cbf4a")), register = "civilian", temperament = "seasoned", male = "pal_paramilitary", female = "pal_american_female_survivor" },
    elite_operator = { label = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_529ed67c76e2ed") or getText("IGUI_ALifeRU_529ed67c76e2ed")), register = "elite", temperament = "veteran", male = "pal_mercenary", female = "pal_foreign_female_survivor" },
    elite_delta = { label = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_878b34ef5d7a84") or getText("IGUI_ALifeRU_878b34ef5d7a84")), register = "elite", temperament = "veteran", male = "pal_mercenary", female = "pal_foreign_female_survivor" },
    outlaw = { label = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_1acd3105ff58d0") or getText("IGUI_ALifeRU_1acd3105ff58d0")), register = "outlaw", temperament = "seasoned", male = "pal_outlaw", female = "pal_raider_female" },
    raider = { label = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_64a4689b1f9f5d") or getText("IGUI_ALifeRU_64a4689b1f9f5d")), register = "raider", temperament = "predator", male = "pal_raider", female = "pal_raider_female" },
    raider_boss = { label = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_545e94e335214b") or getText("IGUI_ALifeRU_545e94e335214b")), register = "raider", temperament = "predator", male = "pal_outlaw", female = "pal_raider_female" },
    gang_member = { label = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_c18fbc548710f7") or getText("IGUI_ALifeRU_c18fbc548710f7")), register = "gang", temperament = "predator", male = "pal_anarchist", female = "pal_raider_female" },
    gang_boss = { label = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_6dfb492aedf825") or getText("IGUI_ALifeRU_6dfb492aedf825")), register = "gang", temperament = "predator", male = "pal_outlaw", female = "pal_raider_female" },
    biker = { label = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a8edc551a93b9b") or getText("IGUI_ALifeRU_a8edc551a93b9b")), register = "club", temperament = "predator", male = "pal_outlaw", female = "pal_raider_female" },
    biker_boss = { label = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_096436d1b72147") or getText("IGUI_ALifeRU_096436d1b72147")), register = "club", temperament = "veteran", male = "pal_outlaw", female = "pal_raider_female" },
    crime_member = { label = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_2dfe2e057280f6") or getText("IGUI_ALifeRU_2dfe2e057280f6")), register = "crime", temperament = "seasoned", male = "pal_russian_survivor", female = "pal_foreign_female_survivor" },
    prisoner = { label = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_f82cb9a48dd53a") or getText("IGUI_ALifeRU_f82cb9a48dd53a")), register = "prison", temperament = "predator", male = "pal_outlaw", female = "pal_raider_female" },
    mercenary = { label = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_2e12bc73ba8098") or getText("IGUI_ALifeRU_2e12bc73ba8098")), register = "elite", temperament = "veteran", male = "pal_mercenary", female = "pal_foreign_female_survivor" },
}

Roles.titles = {
    ["*"] = {
        husband = "family_man", wife = "family_woman", brother = "family_man", sister = "family_woman",
        son = "family_youth", daughter = "family_youth", nephew = "family_youth", cousin = "family_youth",
        [(getTextOrNull and getTextOrNull("IGUI_ALifeRU_017de70fa10b24") or getText("IGUI_ALifeRU_017de70fa10b24"))] = "family_youth", patriarch = "family_elder", [(getTextOrNull and getTextOrNull("IGUI_ALifeRU_e97eb37a82d444") or getText("IGUI_ALifeRU_e97eb37a82d444"))] = "family_man",
        spouse = "family_woman", [(getTextOrNull and getTextOrNull("IGUI_ALifeRU_a3732be95bdc98") or getText("IGUI_ALifeRU_a3732be95bdc98"))] = "family_elder", survivor = "civilian_man",
        traveller = "civilian_man", walker = "civilian_man", angler = "civilian_loner", hunter = "civilian_loner",
        prepper = "civilian_loner", [(getTextOrNull and getTextOrNull("IGUI_ALifeRU_1c281f24058b94") or getText("IGUI_ALifeRU_1c281f24058b94"))] = "civilian_loner", mechanic = "worker", apprentice = "worker",
        [(getTextOrNull and getTextOrNull("IGUI_ALifeRU_23b4e805dc34b3") or getText("IGUI_ALifeRU_23b4e805dc34b3"))] = "worker", foreman = "worker", worker = "worker", [(getTextOrNull and getTextOrNull("IGUI_ALifeRU_16c338feebc997") or getText("IGUI_ALifeRU_16c338feebc997"))] = "worker",
        deckhand = "worker", skipper = "worker", runner = "worker", lineman = "worker", postmaster = "worker",
        carrier = "worker", clerk = "worker", [(getTextOrNull and getTextOrNull("IGUI_ALifeRU_ab0ac5920eaf3d") or getText("IGUI_ALifeRU_ab0ac5920eaf3d"))] = "worker", pastor = "rescue_clergy",
        deacon = "rescue_clergy", congregant = "rescue_clergy", doctor = "rescue_medical", nurse = "rescue_medical",
        [(getTextOrNull and getTextOrNull("IGUI_ALifeRU_11b3963da63ed2") or getText("IGUI_ALifeRU_11b3963da63ed2"))] = "rescue_medical", paramedic = "rescue_medical", emt = "rescue_medical",
        pharmacist = "rescue_medical", technician = "rescue_medical", veterinarian = "rescue_medical",
        firefighter = "rescue_firefighter", [(getTextOrNull and getTextOrNull("IGUI_ALifeRU_e33bf19140eb85") or getText("IGUI_ALifeRU_e33bf19140eb85"))] = "rescue_firefighter",
        president = "biker_boss", prospect = "biker", [(getTextOrNull and getTextOrNull("IGUI_ALifeRU_8288c0685fd4e7") or getText("IGUI_ALifeRU_8288c0685fd4e7"))] = "biker", enforcer = "biker",
        [(getTextOrNull and getTextOrNull("IGUI_ALifeRU_edde020d536b94") or getText("IGUI_ALifeRU_edde020d536b94"))] = "biker", [(getTextOrNull and getTextOrNull("IGUI_ALifeRU_b94ca4715c1ebe") or getText("IGUI_ALifeRU_b94ca4715c1ebe"))] = "gang_boss", prisoner = "prisoner",
        [(getTextOrNull and getTextOrNull("IGUI_ALifeRU_c51de31a69dd17") or getText("IGUI_ALifeRU_c51de31a69dd17"))] = "prisoner", [(getTextOrNull and getTextOrNull("IGUI_ALifeRU_f410540a4b8629") or getText("IGUI_ALifeRU_f410540a4b8629"))] = "prisoner", escapee = "prisoner", runaway = "prisoner",
        assaulter = "elite_delta", [(getTextOrNull and getTextOrNull("IGUI_ALifeRU_e3b5005c04cf85") or getText("IGUI_ALifeRU_e3b5005c04cf85"))] = "elite_delta", [(getTextOrNull and getTextOrNull("IGUI_ALifeRU_a16f125feb4cb4") or getText("IGUI_ALifeRU_a16f125feb4cb4"))] = "elite_operator",
        [(getTextOrNull and getTextOrNull("IGUI_ALifeRU_7903b49173e56a") or getText("IGUI_ALifeRU_7903b49173e56a"))] = "elite_operator", deputy = "law_deputy", sheriff = "law_sheriff",
        trooper = "law_trooper", [(getTextOrNull and getTextOrNull("IGUI_ALifeRU_61956fbddf3565") or getText("IGUI_ALifeRU_61956fbddf3565"))] = "law_corrections", [(getTextOrNull and getTextOrNull("IGUI_ALifeRU_963ea1d9668c1a") or getText("IGUI_ALifeRU_963ea1d9668c1a"))] = "law_corrections",
        breacher = "swat_operator", trainee = "soldier_green", [(getTextOrNull and getTextOrNull("IGUI_ALifeRU_173c5fb9814bfd") or getText("IGUI_ALifeRU_173c5fb9814bfd"))] = "soldier_nco",
        [(getTextOrNull and getTextOrNull("IGUI_ALifeRU_04d9fc80451c73") or getText("IGUI_ALifeRU_04d9fc80451c73"))] = "soldier_nco", [(getTextOrNull and getTextOrNull("IGUI_ALifeRU_31b9bb8915f0ca") or getText("IGUI_ALifeRU_31b9bb8915f0ca"))] = "soldier_nco", [(getTextOrNull and getTextOrNull("IGUI_ALifeRU_d1c1a3dec96419") or getText("IGUI_ALifeRU_d1c1a3dec96419"))] = "soldier_nco",
        corporal = "soldier_nco", captain = "soldier_nco", [(getTextOrNull and getTextOrNull("IGUI_ALifeRU_5ad13231396d7d") or getText("IGUI_ALifeRU_5ad13231396d7d"))] = "soldier_nco",
        [(getTextOrNull and getTextOrNull("IGUI_ALifeRU_57036e790c8f87") or getText("IGUI_ALifeRU_57036e790c8f87"))] = "soldier_nco", rifleman = "soldier", grenadier = "soldier",
        [(getTextOrNull and getTextOrNull("IGUI_ALifeRU_f915c619a8a274") or getText("IGUI_ALifeRU_f915c619a8a274"))] = "soldier", engineer = "soldier", private = "soldier", waitress = "civilian_woman",
        teacher = "civilian_man", principal = "civilian_man", coach = "civilian_man",
    },
    law = { sergeant = "law_sergeant", officer = "law_officer", [(getTextOrNull and getTextOrNull("IGUI_ALifeRU_cf56c2fe4d4dfb") or getText("IGUI_ALifeRU_cf56c2fe4d4dfb"))] = "law_officer",
        inspector = "law_officer", [(getTextOrNull and getTextOrNull("IGUI_ALifeRU_263ce81aca7c5a") or getText("IGUI_ALifeRU_263ce81aca7c5a"))] = "swat_lead", operator = "swat_operator",
        marksman = "swat_operator", clerk = "worker", leader = "law_sergeant" },
    military = { [(getTextOrNull and getTextOrNull("IGUI_ALifeRU_3441521c90d0a5") or getText("IGUI_ALifeRU_3441521c90d0a5"))] = "soldier_nco", marksman = "soldier", medic = "soldier", driver = "soldier",
        orderly = "soldier", sergeant = "soldier_nco", leader = "soldier_nco" },
    elite = { [(getTextOrNull and getTextOrNull("IGUI_ALifeRU_b97e7564b00a3a") or getText("IGUI_ALifeRU_b97e7564b00a3a"))] = "elite_operator", sniper = "elite_operator", operator = "elite_operator", leader = "elite_operator" },
    rescue = { driver = "rescue_firefighter", volunteer = "rescue_firefighter", orderly = "rescue_medical",
        coordinator = "worker", [(getTextOrNull and getTextOrNull("IGUI_ALifeRU_98e12d84bed306") or getText("IGUI_ALifeRU_98e12d84bed306"))] = "worker", cashier = "worker" },
    raider = { [(getTextOrNull and getTextOrNull("IGUI_ALifeRU_d71faa6fae4d98") or getText("IGUI_ALifeRU_d71faa6fae4d98"))] = "raider_boss", ringmaster = "raider_boss", [(getTextOrNull and getTextOrNull("IGUI_ALifeRU_01fcf353ffe111") or getText("IGUI_ALifeRU_01fcf353ffe111"))] = "raider_boss",
        [(getTextOrNull and getTextOrNull("IGUI_ALifeRU_024d672c20d7aa") or getText("IGUI_ALifeRU_024d672c20d7aa"))] = "raider_boss", [(getTextOrNull and getTextOrNull("IGUI_ALifeRU_0a06fcb414c0b6") or getText("IGUI_ALifeRU_0a06fcb414c0b6"))] = "raider_boss", chieftain = "raider_boss",
        [(getTextOrNull and getTextOrNull("IGUI_ALifeRU_046f27c7672983") or getText("IGUI_ALifeRU_046f27c7672983"))] = "raider_boss", warlord = "raider_boss", guard = "raider", gunner = "raider",
        marksman = "raider", lookout = "raider", bruiser = "raider", fighter = "raider", bookie = "raider",
        collector = "raider", predator = "raider", stalker = "raider", leader = "raider_boss" },
    gang = { soldier = "gang_member", lookout = "gang_member", leader = "gang_boss" },
    club = { leader = "biker_boss" },
    crime = { boss = "crime_member", [(getTextOrNull and getTextOrNull("IGUI_ALifeRU_0281eff77d9dd6") or getText("IGUI_ALifeRU_0281eff77d9dd6"))] = "crime_member", associate = "crime_member", leader = "crime_member" },
    family = { hand = "family_youth", kin = "family_woman", [(getTextOrNull and getTextOrNull("IGUI_ALifeRU_fb99f784804c2c") or getText("IGUI_ALifeRU_fb99f784804c2c"))] = "worker", picker = "worker",
        [(getTextOrNull and getTextOrNull("IGUI_ALifeRU_0c22d07d0170c3") or getText("IGUI_ALifeRU_0c22d07d0170c3"))] = "worker", [(getTextOrNull and getTextOrNull("IGUI_ALifeRU_78096df6474be8") or getText("IGUI_ALifeRU_78096df6474be8"))] = "worker", [(getTextOrNull and getTextOrNull("IGUI_ALifeRU_6bc8690935d47c") or getText("IGUI_ALifeRU_6bc8690935d47c"))] = "worker",
        auctioneer = "worker", [(getTextOrNull and getTextOrNull("IGUI_ALifeRU_284c196dff440d") or getText("IGUI_ALifeRU_284c196dff440d"))] = "family_man", grower = "family_man", owner = "family_man",
        chief = "rescue_firefighter", volunteer = "rescue_firefighter", [(getTextOrNull and getTextOrNull("IGUI_ALifeRU_2bd77e09b111b0") or getText("IGUI_ALifeRU_2bd77e09b111b0"))] = "militia",
        member = "militia", neighbour = "family_man", assistant = "rescue_medical", driver = "worker",
        [(getTextOrNull and getTextOrNull("IGUI_ALifeRU_a1b9aac0436e87") or getText("IGUI_ALifeRU_a1b9aac0436e87"))] = "worker", dj = "worker", engineer = "worker" },
    worker = { owner = "worker", leader = "worker" },
    civilian = { leader = "civilian_loner" },
    prison = { leader = "prisoner" },
}

Roles.blocDefaults = {
    law = { "law_officer", "law_officer" }, military = { "soldier", "soldier" },
    elite = { "elite_operator", "elite_operator" }, rescue = { "rescue_medical", "rescue_medical" },
    family = { "family_man", "family_woman" }, worker = { "worker", "worker" },
    civilian = { "civilian_man", "civilian_woman" }, crime = { "crime_member", "crime_member" },
    club = { "biker", "biker" }, gang = { "gang_member", "gang_member" },
    raider = { "raider", "raider" }, prison = { "prisoner", "prisoner" },
}

Roles.stockFactions = {
    alife_police = "law_officer", alife_fire = "rescue_firefighter", alife_guard = "soldier",
    alife_cordon = "soldier", alife_riverside = "civilian_man",
    alife_drifters = "outlaw", alife_blacktop = "raider", alife_ashguard = "mercenary",
    alife_kettle = "worker",
}

Roles.archetypes = { deserter = "deserter", militia = "militia", elite_sf = "elite_operator",
    elite_delta = "elite_delta", escapee = "prisoner", jail_raider = "prisoner", inmate = "prisoner" }

Roles.femaleOf = { family_man = "family_woman", civilian_man = "civilian_woman" }

function Roles.get(id)
    return Roles.definitions[tostring(id or "")]
end

local function trim(value)
    return (string.gsub(tostring(value or ""), "^%s*(.-)%s*$", "%1"))
end

function Roles.titleOf(name)
    name = trim(name)
    local after = string.match(name, "%s%-%s(.+)$")
    return string.lower(trim(after or name))
end

function Roles.archetypeOf(tags)
    local index = 0
    for tag in string.gmatch(tostring(tags or ""), "[^,]+") do
        index = index + 1
        if index == 2 then return string.lower(trim(tag)) end
    end
    return nil
end

function Roles.pick(facts)
    facts = type(facts) == "table" and facts or {}
    local female = facts.female == true
    local explicit = trim(facts.explicit)
    if explicit ~= "" and Roles.definitions[explicit] ~= nil then return explicit, Roles.definitions[explicit], "explicit" end
    local arch = Roles.archetypeOf(facts.tags)
    local chosen = arch and Roles.archetypes[arch] or nil
    local source = chosen ~= nil and "archetype" or nil
    local bloc = facts.bloc and string.lower(trim(facts.bloc)) or nil
    if chosen == nil then
        for _, from in ipairs({ facts.name, facts.role }) do
            local title = Roles.titleOf(from)
            if title ~= "" then
                local byBloc = bloc and Roles.titles[bloc] or nil
                chosen = byBloc and byBloc[title] or Roles.titles["*"][title]
                if chosen ~= nil then source = "title"; break end
            end
        end
    end
    if chosen == nil and facts.factionId ~= nil then
        chosen = Roles.stockFactions[tostring(facts.factionId)]
        if chosen ~= nil then source = "stock" end
    end
    if chosen == nil and bloc ~= nil and Roles.blocDefaults[bloc] ~= nil then
        chosen = Roles.blocDefaults[bloc][female and 2 or 1]
        source = "bloc"
    end

    if chosen == nil then chosen, source = facts.friendly == false and "outlaw" or "civilian_man", "fallback" end
    if female and Roles.femaleOf[chosen] ~= nil then chosen = Roles.femaleOf[chosen] end
    return chosen, Roles.definitions[chosen], source
end

Roles.seasonedTitles = { veteran = true }

function Roles.seasonedTitle(facts)
    if type(facts) ~= "table" then return false end
    for _, from in ipairs({ facts.name, facts.role }) do
        if Roles.seasonedTitles[Roles.titleOf(from)] == true then return true end
    end
    return false
end

Roles.seasonedAfterDay = 30
function Roles.temperamentFor(roleId, rank, day, seasonedTitle)
    local definition = Roles.definitions[tostring(roleId or "")]
    local temperament = definition and definition.temperament or "fresh"
    if temperament == "fresh" and string.lower(tostring(rank or "")) == "veteran" then temperament = "seasoned" end
    if temperament == "fresh" and seasonedTitle == true then temperament = "seasoned" end
    if temperament == "fresh" and (tonumber(day) or 0) >= Roles.seasonedAfterDay then temperament = "seasoned" end
    return temperament
end

function Roles.factsFor(record)
    local facts = {}
    if type(record) ~= "table" then return facts end
    local memory = type(record.memory) == "table" and record.memory or {}
    facts.factionId = record.factionId
    local catalog = ProjectALife.Catalog
    local profile = catalog ~= nil and type(catalog.npc) == "function" and catalog.npc(record.profileId) or nil
    local general = type(profile) == "table" and type(profile.general) == "table" and profile.general or {}
    facts.explicit = general.dialogueRole
    facts.name = general.name
    facts.role = general.role
    facts.tags = general.tags
    facts.rank = general.rank
    facts.female = general.female == true or general.female == "true" or memory.female == true
    local faction = catalog ~= nil and type(catalog.faction) == "function" and catalog.faction(record.factionId) or nil
    if type(faction) == "table" then
        facts.bloc = type(faction.relations) == "table" and faction.relations.bloc or nil
        facts.friendly = type(faction.spawn) == "table" and faction.spawn.peaceable == true or nil
    end
    return facts
end

Roles.trainedRegisters = { law = true, swat = true, military = true, elite = true }
Roles.trainedRoles = { deserter = true, militia = true }
Roles.roughRegisters = { outlaw = true, raider = true, gang = true, club = true, crime = true, prison = true }

function Roles.callStyle(record, day)
    if type(record) ~= "table" then return "plain" end
    local ok, who = pcall(Roles.describe, record, day)
    if not ok or type(who) ~= "table" then return "plain" end
    if Roles.trainedRegisters[who.register] == true or Roles.trainedRoles[who.role] == true then return "trained" end
    if Roles.roughRegisters[who.register] == true then return "rough" end
    return "plain"
end

function Roles.describe(record, day)
    local memory = type(record) == "table" and type(record.memory) == "table" and record.memory or {}
    local facts = Roles.factsFor(record)
    local roleId = memory.dialogueRole
    local source = "memory"
    if Roles.definitions[tostring(roleId or "")] == nil then
        local _picked
        roleId, _picked, source = Roles.pick(facts)
    end
    local definition = Roles.definitions[roleId]
    return {
        source = source,
        factionId = facts.factionId,
        role = roleId,
        register = definition.register,
        temperament = Roles.temperamentFor(roleId, facts.rank, day, Roles.seasonedTitle(facts)),
        sex = facts.female and "f" or "m",
        label = definition.label,
        voice = facts.female and definition.female or definition.male,
    }
end

return Roles
