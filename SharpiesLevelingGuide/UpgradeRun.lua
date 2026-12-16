-- ============================================================================
-- Sharpie's Leveling Guide — UpgradeRun.lua
-- Upgrade runs: a short guide built on the spot for one gear-reward quest. It walks the quest's chain from the
-- first quest still needed to the reward hand-in, then goes back to the chapter you left, at the same step.
-- The chain comes from QuestieDB (read at run time, nothing copied); quest givers, hand-ins and objective spots come
-- from the guide's own chapters (hand-written steps first) and Completionist data.
-- Copyright (c) 2026 SuperSharpie. All Rights Reserved.
-- ============================================================================

local _, SLG = ...
local Run = {}
SLG.UpgradeRun = Run

local RUN_ID = "upgrade_run"
local MAX_CHAIN = 30

-- ----------------------------------------------------------------------------
-- QuestieDB (optional)
-- ----------------------------------------------------------------------------
local function QuestTable()
    local lib = SLG.LibQuestieDB
    local db = type(lib) == "table" and lib.Quest
    if type(db) == "table" and type(db.Get) == "function" then return db end
    return nil
end

local function QGet(qid, key)
    local db = QuestTable()
    if not db then return nil end
    local ok, v = pcall(db.Get, qid, key)
    if ok then return v end
end

local function Done(qid) return SLG.IsQuestCompleted(qid) end

-- ----------------------------------------------------------------------------
-- Quest data indexes (built once, on first use)
-- ----------------------------------------------------------------------------
local compByQid, handByQid

local function CompIndex()
    if compByQid then return compByQid end
    compByQid = {}
    local C = SLG.Completionist
    for _, g in ipairs(C and C.Guides or {}) do
        for _, q in ipairs(g.quests or {}) do
            if q[1] and not compByQid[q[1]] and C:IsQuestEligible(q) then compByQid[q[1]] = q end
        end
    end
    return compByQid
end

-- [qid][accept|complete|turnin] = { step, step, ... } from the hand-written chapters (first one wins per objective)
local function HandIndex()
    if handByQid then return handByQid end
    handByQid = {}
    for _, g in ipairs(SLG.Guides or {}) do
        local p = g.pack
        if p ~= "completionist" and p ~= "professions" and p ~= "upgrade" and not g.buildSteps and SLG:IsGuideEligible(g) then
            for _, st in ipairs(g.steps or {}) do
                for _, act in ipairs(st.actions or {}) do
                    local t = act.type
                    if act.qid and (t == "accept" or t == "complete" or t == "turnin") then
                        local byType = handByQid[act.qid] or {}
                        handByQid[act.qid] = byType
                        local list = byType[t] or {}
                        byType[t] = list
                        local key = (t == "complete") and (act.idx or 1) or 1
                        if not list[key] then list[key] = st end
                    end
                end
            end
        end
    end
    return handByQid
end

-- ----------------------------------------------------------------------------
-- The chain: every quest still needed before the reward quest, earliest first
-- ----------------------------------------------------------------------------
local function PickSingle(list)
    -- any one of these is enough: a done one means nothing is missing; else the first this character can take
    for _, p in ipairs(list) do if Done(p) then return nil end end
    local comp = CompIndex()
    for _, p in ipairs(list) do if comp[p] then return p end end
    return list[1]
end

function Run.BuildChain(targetQid)
    local order, seen = {}, {}
    local function Visit(qid, depth)
        if not qid or qid <= 0 or seen[qid] or depth > MAX_CHAIN or #order >= MAX_CHAIN then return end
        seen[qid] = true
        if Done(qid) then return end
        local single = QGet(qid, "preQuestSingle")
        if type(single) == "table" and #single > 0 then Visit(PickSingle(single), depth + 1) end
        local group = QGet(qid, "preQuestGroup")
        if type(group) == "table" then
            for _, p in ipairs(group) do if p > 0 then Visit(p, depth + 1) end end
        end
        order[#order + 1] = qid
    end
    Visit(targetQid, 0)
    return order
end

-- ----------------------------------------------------------------------------
-- Steps for one quest
-- ----------------------------------------------------------------------------
local function QuestName(qid)
    local q = CompIndex()[qid]
    if q and q[2] then return q[2] end
    local n = QGet(qid, "name")
    if type(n) == "string" then return n end
    return "Quest " .. tostring(qid)
end

local function QuestLevels(qid)
    local q = CompIndex()[qid]
    local level = q and q[3]
    local req = q and SLG.Completionist:GetQuestReqLevel(q)
    if not level then level = QGet(qid, "questLevel") end
    if not req or req <= 0 then req = QGet(qid, "requiredLevel") end
    return tonumber(level) or 0, tonumber(req) or 0
end

local function Wp(z, x, y)
    if not z or not x or not y or (x == 0 and y == 0) then return nil end
    return { zone = z, x = x, y = y }
end

-- A hand-written step cut down to this quest's actions of one type.
local function FromHand(st, qid, t, fallbackNote)
    local acts, other = {}, false
    for _, act in ipairs(st.actions or {}) do
        if act.qid == qid and act.type == t then acts[#acts + 1] = act else other = true end
    end
    if #acts == 0 then return nil end
    local notes = st.notes
    if other then
        notes = st.target and { (t == "turnin" and "Turn in to " or "Talk to ") .. "|cSLG_NPC_" .. st.target .. "|r:" }
            or { fallbackNote }
    end
    return { notes = notes, actions = acts, waypoints = st.waypoints, target = st.target, useItemId = st.useItemId }
end

local function AddQuestSteps(steps, qid, isTarget, itemName)
    local q = CompIndex()[qid]
    local hand = HandIndex()[qid] or {}
    local name = QuestName(qid)
    local level, req = QuestLevels(qid)
    local meta = q and q[9]

    -- level gate (once per new level: later quests of the chain usually share it)
    if req > 0 and req > (UnitLevel("player") or 1) and req > (steps._gate or 0) then
        steps._gate = req
        steps[#steps + 1] = {
            notes = { string.format("|cSLG_OBJ_%s|r needs level %d.", name, req) },
            actions = { { type = "xp", level = req, text = "Reach Level " .. req } },
        }
    end

    -- accept
    local acc = hand.accept and FromHand(hand.accept[1], qid, "accept", "Accept |cSLG_OBJ_" .. name .. "|r:")
    if not acc then
        local s = q and q[5] or {}
        local kind = s[5] or "npc"
        local who = s[1]
        local note
        if kind == "item" then note = "Loot and use |cSLG_LOOT_" .. (who or "the quest item") .. "|r to start:"
        elseif kind == "obj" then note = "Click |cSLG_OBJ_" .. (who or "the quest object") .. "|r:"
        elseif who then note = "Talk to |cSLG_NPC_" .. who .. "|r" .. (s[2] and (" (" .. s[2] .. ")") or "") .. ":"
        else note = "Pick up |cSLG_OBJ_" .. name .. "|r:" end
        local wp = Wp(s[2], s[3], s[4])
        acc = {
            notes = { note },
            actions = { { type = "accept", qid = qid, text = string.format("Accept |cSLG_OBJ_%s|r (L%d)", name, level), altDone = meta and meta.ex } },
            waypoints = wp and { wp } or nil,
            target = (kind == "npc") and who or nil,
        }
    end
    steps[#steps + 1] = acc

    -- objectives
    local handObj = hand.complete
    if handObj and next(handObj) then
        local idxs = {}
        for idx in pairs(handObj) do idxs[#idxs + 1] = idx end
        table.sort(idxs)
        local lastSt
        for _, idx in ipairs(idxs) do
            local st = handObj[idx]
            if st ~= lastSt then
                local cut = FromHand(st, qid, "complete", "Complete |cSLG_OBJ_" .. name .. "|r:")
                if cut then steps[#steps + 1] = cut end
                lastSt = st
            end
        end
    elseif q then
        local objText, objWps = q[8], q[7]
        local oc = (meta and meta.oc) or 0
        if oc > 0 or (objWps and #objWps > 0) then
            local wps = {}
            for _, pt in ipairs(objWps or {}) do
                local wp = Wp(pt[1], pt[2], pt[3])
                if wp then wps[#wps + 1] = wp end
            end
            local head = string.format("Complete |cSLG_OBJ_%s|r (L%d)", name, level)
            if objText and objText ~= "" then head = head .. ": " .. objText end
            local acts = {}
            local count = math.max(1, oc)
            for idx = 1, count do
                acts[#acts + 1] = {
                    type = "complete", qid = qid, idx = idx,
                    text = (count == 1 and objText and objText ~= "") and objText or (name .. " (Obj " .. idx .. ")"),
                    altDone = meta and meta.ex,
                }
            end
            steps[#steps + 1] = { notes = { head }, actions = acts, waypoints = (#wps > 0) and wps or nil, useItemId = meta and meta.si }
        end
    end

    -- hand-in
    local tin = hand.turnin and FromHand(hand.turnin[1], qid, "turnin", "Turn in |cSLG_OBJ_" .. name .. "|r:")
    if not tin then
        local e = q and q[6] or {}
        local kind = e[5] or "npc"
        local who = e[1]
        local note
        if kind == "obj" then note = "Turn in at |cSLG_OBJ_" .. (who or "the quest object") .. "|r:"
        elseif who then note = "Turn in to |cSLG_NPC_" .. who .. "|r" .. (e[2] and (" (" .. e[2] .. ")") or "") .. ":"
        else note = "Turn in |cSLG_OBJ_" .. name .. "|r:" end
        local wp = Wp(e[2], e[3], e[4])
        tin = {
            notes = { note },
            actions = { { type = "turnin", qid = qid, text = "Turn in |cSLG_OBJ_" .. name .. "|r", altDone = meta and meta.ex } },
            waypoints = wp and { wp } or nil,
            target = (kind == "npc") and who or nil,
        }
    end
    if isTarget and itemName then
        local notes = {}
        for _, n in ipairs(tin.notes or {}) do notes[#notes + 1] = n end
        notes[#notes + 1] = "Reward: |cSLG_LOOT_" .. itemName .. "|r"
        tin = { notes = notes, actions = tin.actions, waypoints = tin.waypoints, target = tin.target, useItemId = tin.useItemId }
    end
    steps[#steps + 1] = tin
end

-- ----------------------------------------------------------------------------
-- The run's guide
-- ----------------------------------------------------------------------------
local function BuildSteps(g)
    local spec = g.spec
    local steps = {}
    local chain = spec.chain or {}
    local intro = string.format("|cSLG_OBJ_Upgrade run: %s|r · %d quest%s. You go back to your chapter when it's done.",
        spec.itemName or QuestName(spec.qid), #chain, #chain == 1 and "" or "s")
    if not spec.questie then
        intro = intro .. " |cSLG_WARN_Install QuestieDB to include earlier quests in the chain.|r"
    end
    steps[1] = { stickyUntil = "next", notes = { intro }, actions = {} }
    for _, qid in ipairs(chain) do
        AddQuestSteps(steps, qid, qid == spec.qid, spec.itemName)
    end
    steps._gate = nil
    return steps
end

local function MakeGuide(spec)
    local back = spec.returnTo and SLG.GuidesById[spec.returnTo]
    local g = {
        id = RUN_ID,
        name = "Upgrade: " .. (spec.itemName or QuestName(spec.qid)),
        pack = "upgrade",
        group = "Upgrade run",
        subgroup = "Upgrade run",
        spec = spec,
        returnTo = back and back.id or nil,
        steps = {},
        buildSteps = BuildSteps,
        _dirty = true,
    }
    SLG.GuidesById[RUN_ID] = g
    SLG.GuidesByName[g.name] = g
    return g
end

local function Forget()
    local old = SLG.GuidesById[RUN_ID]
    if old then
        SLG.GuidesById[RUN_ID] = nil
        if old.name then SLG.GuidesByName[old.name] = nil end
    end
    SLG_CharDB.upgradeRun = nil
    if SLG_CharDB.stepByGuide then SLG_CharDB.stepByGuide[RUN_ID] = nil end
    -- A new run builds new steps under the same id: drop every per-step tick of the old one.
    if SLG_CharDB.manualDone then SLG_CharDB.manualDone[RUN_ID] = nil end
    if SLG_CharDB.manualActions then SLG_CharDB.manualActions[RUN_ID] = nil end
    if SLG_CharDB.visitedCamps then SLG_CharDB.visitedCamps[RUN_ID] = nil end
    if SLG_CharDB.visitedPath then SLG_CharDB.visitedPath[RUN_ID] = nil end
    if SLG_CharDB.lastGuideId == RUN_ID then SLG_CharDB.lastGuideId = nil end
    if SLG_CharDB.lastGuideByPack then SLG_CharDB.lastGuideByPack.upgrade = nil end
end

-- Start a run for one reward quest. itemName / itemID are shown only. Returns true, or false and a reason.
function Run.Start(qid, itemName, itemID)
    qid = tonumber(qid)
    if not qid or not SLG.Engine then return false, "no quest" end
    if Done(qid) then
        SLG:Print("You've already done that quest.")
        return false, "done"
    end
    local cur = SLG.Engine.currentGuide
    local returnTo
    if cur and cur.id == RUN_ID then
        returnTo = cur.returnTo
    elseif cur then
        returnTo = cur.id
    end
    Forget()
    local chain = Run.BuildChain(qid)
    if #chain == 0 then chain = { qid } end
    local spec = {
        qid = qid, itemName = itemName, itemID = itemID, chain = chain, returnTo = returnTo,
        questie = QuestTable() ~= nil,
    }
    SLG_CharDB.upgradeRun = spec
    local g = MakeGuide(spec)
    SLG.Engine:LoadGuide(g.id, false)
    if SLG_DB and not SLG_DB.showHUD then
        SLG_DB.showHUD = true
        if SLG.UI and SLG.UI.RefreshVisibility then SLG.UI:RefreshVisibility() end
    end
    SLG:Print(string.format("Upgrade run: %s (%d quest%s).", itemName or QuestName(qid), #chain, #chain == 1 and "" or "s"))
    return true
end

-- Leave the run and go back to the chapter it came from (also called when the run is finished).
function Run.Stop(finished)
    local g = SLG.GuidesById[RUN_ID]
    local back = g and g.returnTo
    local wasCurrent = SLG.Engine and SLG.Engine.currentGuide and SLG.Engine.currentGuide.id == RUN_ID
    local item = g and g.spec and g.spec.itemName
    Forget()
    if finished then SLG:Print("Upgrade run done" .. (item and (": " .. item) or "") .. ". Back to your chapter.") end
    if wasCurrent then
        if back and SLG.GuidesById[back] then
            SLG.Engine:LoadGuide(back, true)
        else
            -- Loading the run made "upgrade" the active pack; no chapter matches it, which fell through
            -- to Completionist. Back to your faction's default pack instead.
            if SLG_CharDB and SLG_CharDB.activePack == "upgrade" then SLG_CharDB.activePack = nil end
            SLG.Engine:LoadBestGuideForLevel(UnitLevel("player") or 1)
        end
        if SLG.UI and SLG.UI.menu and SLG.UI.menu:IsShown() and SLG.UI.RebuildChapterList then SLG.UI:RebuildChapterList() end
    end
end

function Run.IsActive() return SLG.GuidesById[RUN_ID] ~= nil end
function Run.IsRunGuide(g) return g and g.id == RUN_ID end

-- At login, before the engine restores the saved guide: put a saved run back.
function Run.Restore()
    local spec = SLG_CharDB and SLG_CharDB.upgradeRun
    if type(spec) ~= "table" or not spec.qid or type(spec.chain) ~= "table" then return end
    if Done(spec.qid) then Forget(); return end
    MakeGuide(spec)
end

-- ----------------------------------------------------------------------------
-- Public entry point for other addons (the Gear Judge Roadmap's "Guide me")
-- ----------------------------------------------------------------------------
function SLG.StartUpgradeRunFromAPI(qid, itemName, itemID)
    if not SLG.Engine or (not SLG.Engine.currentGuide and #SLG.Guides == 0) then return false, "not ready" end
    return Run.Start(qid, itemName, itemID)
end
