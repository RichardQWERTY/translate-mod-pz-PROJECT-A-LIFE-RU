ProjectALife = ProjectALife or {}
require "ProjectALife/Talk/ALifeTalkIntents"

local Intents = ProjectALife.TalkIntents

local Rows = {
    defs = {},
    metrics = { rows = 0 },
}
ProjectALife.PartyRows = Rows

function Rows.show(row)
    return function(view)
        local party = view.party == true
        if row.needParty == true and not party then return false end
        if row.hideParty == true and party then return false end
        if row.needTask == true and view.partyTask ~= true then return false end
        if row.hideTask == true and view.partyTask == true then return false end
        return true
    end
end

function Rows.add(row)
    row.show = Rows.show(row)
    Rows.defs[#Rows.defs + 1] = row
    if Intents.addChoice(row) then Rows.metrics.rows = Rows.metrics.rows + 1 end
end

Rows.add({ id = "PARTY_JOIN", text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_8b5db986c08c4a") or getText("IGUI_ALifeRU_8b5db986c08c4a")), words = "can i join you", topic = "Personal",
    hideParty = true, stances = { friendly = true, neutral = true },
    tip = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4db2b2aacd8ec1") or getText("IGUI_ALifeRU_4db2b2aacd8ec1")) })
Rows.add({ id = "PARTY_LEAVE", text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4689e5a3e3bd70") or getText("IGUI_ALifeRU_4689e5a3e3bd70")), words = "i am leaving the group", topic = "Personal",
    needParty = true, tip = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_d1cad57bf39f59") or getText("IGUI_ALifeRU_d1cad57bf39f59")) })
Rows.add({ id = "PARTY_TASK_ASK", text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_df67005abd604d") or getText("IGUI_ALifeRU_df67005abd604d")), words = "what should i do", topic = "Personal",
    needParty = true, hideTask = true, tip = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_57a0d7d25dc97f") or getText("IGUI_ALifeRU_57a0d7d25dc97f")) })
Rows.add({ id = "PARTY_TASK_REMIND", text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_53b83401f2052b") or getText("IGUI_ALifeRU_53b83401f2052b")), words = "what was the job", topic = "Personal",
    needParty = true, needTask = true, tip = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_d67052308d9556") or getText("IGUI_ALifeRU_d67052308d9556")) })
Rows.add({ id = "PARTY_TASK_DONE", text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_26b15e16fe5120") or getText("IGUI_ALifeRU_26b15e16fe5120")), words = "the job is done", topic = "Personal",
    needParty = true, needTask = true, tip = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_a0e1eef390e3e5") or getText("IGUI_ALifeRU_a0e1eef390e3e5")) })
Rows.add({ id = "PARTY_STORY", text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_1a802497838142") or getText("IGUI_ALifeRU_1a802497838142")), words = "tell us a story", topic = "Personal",
    stances = { friendly = true, neutral = true }, tip = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_369e6fcffe7526") or getText("IGUI_ALifeRU_369e6fcffe7526")) })

return Rows
