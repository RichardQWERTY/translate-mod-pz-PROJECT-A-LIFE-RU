require "ProjectALife/Talk/ALifeTreeServer"
require "ProjectALife/Core/ALifeExperiments"
require "ProjectALife/Talk/ALifeDialogueData"
require "ProjectALife/Missions/ALifeTaskBoardText"

ProjectALife = ProjectALife or {}

-- Tasks tab opener (row task_tab_opener): the NPC speaks before the task list.
-- Kinds: check (a hand-in is ready), ask (offers exist), none (nothing to offer).
local O = { sessions = {}, metrics = { asked = 0, check = 0, ask = 0, none = 0, accepted = 0, declined = 0, refused = 0, silent = 0 } }
ProjectALife.TreeOpener = O

O.TREE = "@opener"
O.labels = { check = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_419dfe2489c7a7") or getText("IGUI_ALifeRU_419dfe2489c7a7")), ask = (getTextOrNull and getTextOrNull("IGUI_ALifeRU_30c51ab8e53b1a") or getText("IGUI_ALifeRU_30c51ab8e53b1a")), no = "Not now" }
-- text-owned pools, used first when present
O.pools = { check = "TASK_TAB_CHECK", ask = "TASK_TAB_ASK", none = "TASK_TAB_NONE" }
-- plain phrases, not bare "work" ("that won't work" is no ask)
O.askWords = { (getTextOrNull and getTextOrNull("IGUI_ALifeRU_fabb0a8270e87e") or getText("IGUI_ALifeRU_fabb0a8270e87e")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_dd863a0a78928d") or getText("IGUI_ALifeRU_dd863a0a78928d")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_48c90f64b1c412") or getText("IGUI_ALifeRU_48c90f64b1c412")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_61a1b1706a31ee") or getText("IGUI_ALifeRU_61a1b1706a31ee")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_4655a7871f3b59") or getText("IGUI_ALifeRU_4655a7871f3b59")), (getTextOrNull and getTextOrNull("IGUI_ALifeRU_3376a0d9f5e31e") or getText("IGUI_ALifeRU_3376a0d9f5e31e")),
    (getTextOrNull and getTextOrNull("IGUI_ALifeRU_20741672b2e776") or getText("IGUI_ALifeRU_20741672b2e776")), "reliable", "interested" }
-- stances that read OFFER_HELP as friendly; any other stance keeps its own lines or stays silent
O.warm = { friendly = true, neutral = true }
O.pruneCap = 256
O.boardKinds = { medicine = "fetch_medicine", deliver = "deliver_message", fetch_item = "hunt_food",
    find_person = "find_missing", kill_zeds = "hunt_pack", clear_house = "clear_house" }
O.askLead = { Did = true, Have = true, Any = true, Got = true, Found = true, Is = true, Are = true }

function O.on()
    local lab = ProjectALife.Experiments
    return lab ~= nil and type(lab.enabled) == "function" and lab.enabled("task_tab_opener") == true
end

function O.mine(args)
    return type(args) == "table" and (args.opener ~= nil or args.tree == O.TREE)
end

function O.kind(offer)
    local rows = type(offer) == "table" and offer.Tasks or nil
    local open = false
    for _, row in ipairs(type(rows) == "table" and rows or {}) do
        if type(row) == "table" then
            if row.handIn == true then return "check", row end
            if row.locked ~= true and row.id ~= "task_status" then open = true end
        end
    end
    if open then return "ask", nil end
    return "none", nil
end

function O.data()
    local data = ProjectALife.DialogueData
    if data == nil or type(data.load) ~= "function" then return nil end
    data.load()
    return data
end

function O.pool(name)
    local data = O.data()
    if data == nil or name == nil then return nil end
    local list = type(data.replies) == "table" and data.replies[name] or nil
    if type(list) ~= "table" and type(data.barks) == "table" then list = data.barks[name] end
    if type(list) ~= "table" or #list == 0 then return nil end
    return list
end

function O.declineRecords()
    local data = O.data()
    local list = data ~= nil and type(data.noPools) == "table" and data.noPools.HELP_THEM or nil
    if type(list) ~= "table" then return nil end
    return list
end

function O.asks(text)
    local low = string.lower(tostring(text or ""))
    for _, word in ipairs(O.askWords) do
        if string.find(low, word, 1, true) ~= nil then return true end
    end
    return false
end

function O.askStance(stance)
    if O.warm[tostring(stance)] == true then return "friendly" end
    return stance
end

-- OFFER_HELP holds answers to "can I help": keep the ones for this stance that ask for work
function O.askRecords(stance)
    local out = {}
    for _, record in ipairs(O.pool("OFFER_HELP") or {}) do
        local gate = type(record) == "table" and record.g or nil
        local st = type(gate) == "table" and gate.st or nil
        if type(record) == "table" and type(record.t) == "string" and (st == nil or st[stance] == true) and O.asks(record.t) then
            out[#out + 1] = record
        end
    end
    return out
end

function O.isQuestion(line)
    if type(line) ~= "string" or string.find(line, "{", 1, true) ~= nil then return false end
    if string.find(line, "?", 1, true) ~= nil then return true end
    local first = string.match(line, "^(%a+)")
    return first ~= nil and O.askLead[first] == true
end

function O.questions(list)
    local out = {}
    for _, record in ipairs(type(list) == "table" and list or {}) do
        if type(record) == "table" and type(record.t) == "string" and string.find(record.t, "?", 1, true) ~= nil then out[#out + 1] = record end
    end
    return out
end

function O.taskId(env, row)
    local tasks = type(env.ctx) == "table" and env.ctx.tasks or nil
    local task = type(tasks) == "table" and tasks[1] or nil
    if type(task) == "table" and task.state == "done" and type(task.id) == "string" then return task.id end
    local tree = row ~= nil and ProjectALife.TreeRegistry.byId[tostring(row.id)] or nil
    local engine = ProjectALife.TreeEngine
    local need = tree ~= nil and engine ~= nil and type(engine.treeNeed) == "function" and engine.treeNeed(tree) or nil
    if type(need) == "table" and type(need.taskDone) == "string" then return need.taskDone end
    return nil
end

-- TaskBoardText nudge lines, question form only
function O.nudgeRecords(taskId)
    local board = ProjectALife.TaskBoardText
    local kind = taskId ~= nil and O.boardKinds[tostring(taskId)] or nil
    local set = kind ~= nil and board ~= nil and type(board.lines) == "table" and board.lines[kind] or nil
    local out = {}
    for _, line in ipairs(type(set) == "table" and type(set.nudge) == "table" and set.nudge or {}) do
        if O.isQuestion(line) then out[#out + 1] = { t = line } end
    end
    return out
end

function O.stanceOf(env)
    local talk = ProjectALife.Talk
    if talk ~= nil and type(talk.stance) == "function" then return talk.stance(env.record, env.player) or "neutral" end
    return "neutral"
end

-- corpus {name} is the player's name
function O.varsOf(env)
    local vars = {}
    if type(env.vars) == "table" and env.vars.playerName ~= nil then vars.name = env.vars.playerName end
    return vars
end

function O.say(env, records, stance, vars)
    local talk, speech = ProjectALife.Talk, ProjectALife.Speech
    if type(records) ~= "table" or #records == 0 or env.shell == nil then return nil end
    if talk == nil or type(talk.speak) ~= "function" or speech == nil or type(speech.contextFor) ~= "function" then return nil end
    local context = speech.contextFor(env.record, env.player)
    if type(context) ~= "table" then return nil end
    if stance ~= nil then context.stance = stance end
    local text = talk.speak(env.record, env.shell, env.player, records, context, vars)
    if type(text) == "string" and text ~= "" then return text end
    return nil
end

function O.line(env, kind, row)
    local stance, vars = O.stanceOf(env), O.varsOf(env)
    local text = O.say(env, O.pool(O.pools[kind]), stance, vars)
    if text == nil and kind == "check" then
        text = O.say(env, O.nudgeRecords(O.taskId(env, row)), stance, vars)
        local remind = O.pool("PARTY_TASK_REMIND")
        if text == nil then text = O.say(env, O.questions(remind), stance, vars) end
        if text == nil then text = O.say(env, remind, stance, vars) end
    elseif text == nil and kind == "ask" then
        local askStance = O.askStance(stance)
        text = O.say(env, O.askRecords(askStance), askStance, vars)
    elseif text == nil then
        text = O.say(env, O.pool("PARTY_TASK_NONE"), stance, vars)
    end
    if text == nil then O.metrics.silent = O.metrics.silent + 1 end
    return text
end

-- every opener reply is tagged, so a client can drop one that arrives after it moved on
function O.reply(player, args, payload)
    payload.opener = true
    return ProjectALife.TreeServer.reply(player, args, payload)
end

-- drop opener sessions older than sessionMs (walked away without an answer); at most pruneCap visits
function O.prune(now)
    local limit, gone, seen = ProjectALife.TreeServer.settings.sessionMs, {}, 0
    for id, session in pairs(O.sessions) do
        seen = seen + 1
        if seen > O.pruneCap then break end
        if type(session) ~= "table" or now - (tonumber(session.at) or 0) > limit then gone[#gone + 1] = id end
    end
    for _, id in ipairs(gone) do O.sessions[id] = nil end
    return #gone
end

function O.open(player, args, env, id, uid, now)
    local S = ProjectALife.TreeServer
    O.prune(now)
    local offer = S.offerFor(uid, player, true)
    local kind, row = O.kind(offer)
    O.metrics.asked = O.metrics.asked + 1
    O.metrics[kind] = O.metrics[kind] + 1
    local text = O.line(env, kind, row)
    if kind == "none" then
        O.sessions[id] = nil
        return O.reply(player, args, { ok = true, text = text, ended = true, openerDone = true, kind = kind, offer = offer })
    end
    O.sessions[id] = { tree = O.TREE, kind = kind, at = now }
    local first = O.labels.ask
    if kind == "check" then first = O.labels.check end
    return O.reply(player, args, { ok = true, text = text, kind = kind,
        choices = { { i = 1, text = first }, { i = 2, text = O.labels.no } } })
end

function O.answer(player, args, env, uid, session, choice)
    local S = ProjectALife.TreeServer
    if choice == 1 then
        O.metrics.accepted = O.metrics.accepted + 1
        return O.reply(player, args, { ok = true, ended = true, openerDone = true, kind = session.kind,
            offer = S.offerFor(uid, player, true) })
    end
    if choice ~= 2 then
        O.metrics.refused = O.metrics.refused + 1
        return O.reply(player, args, { ok = false, reason = "bad_choice", ended = true })
    end
    O.metrics.declined = O.metrics.declined + 1
    local text = O.say(env, O.declineRecords(), O.stanceOf(env), O.varsOf(env))
    return O.reply(player, args, { ok = true, text = text, ended = true, declined = true, kind = session.kind })
end

-- same gates as TreeServer.handle; opener state lives in O.sessions, tree sessions are untouched
function O.serve(player, args)
    local S = ProjectALife.TreeServer
    if not S.on() or not S.authority() then return false end
    local key = S.keyOf(player)
    if key == nil then return false end
    local now = S.now()
    if now - (S.lastAt[key] or -math.huge) < S.settings.intervalMs then
        return O.reply(player, args,{ ok = false, reason = "rate_limited" })
    end
    S.lastAt[key] = now
    local uid = tostring(args.uid or "")
    if uid == "" or #uid > 160 then return false end
    ProjectALife.TreeRegistry.ensure()
    local id = S.sessionKey(key, uid)
    local record, shell = S.listener(player, uid)
    if record == nil then
        O.sessions[id] = nil
        return O.reply(player, args,{ ok = false, reason = "gone", ended = true })
    end
    S.keepalive(player, uid, args.sessionId)
    if not O.on() or args.cancel == true then
        O.sessions[id] = nil
        return O.reply(player, args,{ ok = true, ended = true, openerDone = true, offer = S.offerFor(uid, player, true) })
    end
    local env = S.build(record, shell, player)
    env.key = key
    S.hold(env)
    if args.choice == nil then return O.open(player, args, env, id, uid, now) end
    local session = O.sessions[id]
    if session ~= nil and now - (tonumber(session.at) or 0) > S.settings.sessionMs then session = nil end
    O.sessions[id] = nil
    if session == nil then
        O.metrics.refused = O.metrics.refused + 1
        return O.reply(player, args,{ ok = false, reason = "no_session", ended = true })
    end
    return O.answer(player, args, env, uid, session, math.floor(tonumber(args.choice) or 0))
end

function O.handle(player, args)
    if O.mine(args) then return O.serve(player, args) end
    return O.baseHandle(player, args)
end

function O.install()
    local S = ProjectALife.TreeServer
    if O.installed == true or type(S) ~= "table" or type(S.handle) ~= "function" then return end
    O.installed = true
    O.baseHandle = S.handle
    S.handle = O.handle
end

O.install()

return O
