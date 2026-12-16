ProjectALife = ProjectALife or {}
require "ProjectALife/Talk/ALifeTalkIntents"

local Intents = ProjectALife.TalkIntents

local Rows = { metrics = { rows = 0 } }
ProjectALife.HomeLeaveRows = Rows

function Rows.show(view)
    return type(view) == "table" and view.homeLeave == true
end

Rows.row = { id = "HOME_LEAVE", text = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_be577abeb1eb5d") or getText("IGUI_ALifeRU_be577abeb1eb5d")), words = "get out of my house", topic = "Personal",
    show = Rows.show, tip = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_2925ab433aa283") or getText("IGUI_ALifeRU_2925ab433aa283")) }

if Intents.addChoice(Rows.row, "FAREWELL") then Rows.metrics.rows = Rows.metrics.rows + 1 end

return Rows
