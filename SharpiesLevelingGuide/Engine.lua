-- ============================================================================
-- Sharpie's Leveling Guide — Engine.lua
-- Event-driven step tracker, sticky background goals, proximity alerts & XP/hr!
-- Copyright (c) 2026 SuperSharpie. All Rights Reserved.
-- ============================================================================

local _, SLG = ...
local Engine = {}
SLG.Engine = Engine

Engine.currentGuide = nil
Engine.stepIdx = 1
Engine.activeStickies = {}   -- currently active #completewith background steps
Engine.castSeen = {}         -- [stepIdx] = true when cast/hs observed
Engine.deathSeen = {}        -- [stepIdx] = true when deathskip observed
Engine.manualBrowse = false  -- true when user stepped back with < so events don't snap forward
Engine.browseStepWasDone = false
Engine.lastXP = 0
Engine.lastLevel = 1

function Engine:Init()
    self.lastXP = UnitXP("player") or 0
    self.lastXPMax = UnitXPMax("player") or 0
    self.lastLevel = UnitLevel("player") or 1
    -- XP/hr covers this login only: GetTime() is time since the computer started, so a saved start time breaks after a
    -- relog or reboot
    self.sessionStart = GetTime()
    self.sessionXP = 0

    -- Restore this character's saved guide (only if eligible for this character's faction/class!)
    local savedId = SLG_CharDB.currentGuideId
    local savedGuide = savedId and SLG.GuidesById[savedId]
    if savedGuide and SLG:IsGuideEligible(savedGuide) then
        self:LoadGuide(savedGuide.id, true)
    elseif #SLG.Guides > 0 then
        self:LoadBestGuideForLevel(UnitLevel("player") or 1)
    end

    local f = CreateFrame("Frame")
    local events = {
        "QUEST_LOG_UPDATE", "QUEST_TURNED_IN", "QUEST_ACCEPTED",
        "BAG_UPDATE_DELAYED", "PLAYER_XP_UPDATE", "PLAYER_LEVEL_UP",
        "LEARNED_SPELL_IN_TAB", "SPELLS_CHANGED",
        "SKILL_LINES_CHANGED", "CHAT_MSG_SKILL", "TRADE_SKILL_UPDATE", "TRADE_SKILL_LIST_UPDATE", "TRADE_SKILL_DATA_SOURCE_CHANGED",
        "AUCTION_HOUSE_SHOW", "AUCTION_HOUSE_CLOSED",
        "COMMODITY_SEARCH_RESULTS_UPDATED", "ITEM_SEARCH_RESULTS_UPDATED", "AUCTION_HOUSE_BROWSE_RESULTS_UPDATED",
        "ZONE_CHANGED", "ZONE_CHANGED_NEW_AREA", "ZONE_CHANGED_INDOORS",
        "HEARTHSTONE_BOUND", "TAXIMAP_OPENED", "UI_INFO_MESSAGE",
        "PLAYER_ALIVE", "PLAYER_UNGHOST",
    }
    for _, ev in ipairs(events) do
        pcall(f.RegisterEvent, f, ev)
    end
    -- Only listen to player's own spellcasts (never every nearby player/mob in cities!)
    if f.RegisterUnitEvent then
        pcall(f.RegisterUnitEvent, f, "UNIT_SPELLCAST_SUCCEEDED", "player")
    else
        pcall(f.RegisterEvent, f, "UNIT_SPELLCAST_SUCCEEDED")
    end
    f:SetScript("OnEvent", function(_, event, arg1, arg2, arg3)
        self:OnEvent(event, arg1, arg2, arg3)
    end)
    self.eventFrame = f
end

local RACE_STARTER_ZONE = {
    Human    = "comp_a_z_elwynn_forest",
    Dwarf    = "comp_a_z_dun_morogh",
    Gnome    = "comp_a_z_dun_morogh",
    NightElf = "comp_a_z_teldrassil",
    HighElf  = "comp_a_z_zephras_isle",
    Orc      = "comp_h_z_durotar",
    Troll    = "comp_h_z_durotar",
    Scourge  = "comp_h_z_tirisfal_glades",
    Tauren   = "comp_h_z_mulgore",
}

local ALLY_RACE_STARTER = {
    Human    = "ally_01_12_elwynn",
    Dwarf    = "ally_01_12_dun_morogh",
    Gnome    = "ally_01_12_dun_morogh",
    NightElf = "ally_01_12_teldrassil",
    HighElf  = "ally_01_12_zephras",
}

local HORDE_RACE_STARTER = {
    Orc     = "horde_01_12_durotar",
    Troll   = "horde_01_12_durotar",
    Tauren  = "horde_01_12_mulgore",
    Scourge = "horde_01_12_tirisfal",
}

function Engine:LoadBestGuideForLevel(lvl)
    local pack = SLG:GetActivePack()
    local best = nil

    -- 1. Universal Alliance / Horde 1-60 Questing Packs (all classes & races!)
    if pack == "alliance" or pack == "horde" then
        local starterMap = (pack == "alliance") and ALLY_RACE_STARTER or HORDE_RACE_STARTER
        if lvl < 12 and UnitRace then
            local _, raceFile = UnitRace("player")
            local sid = raceFile and starterMap[raceFile]
            local sg = sid and SLG.GuidesById[sid]
            if sg and SLG:IsGuideEligible(sg) then best = sg end
        end
        if not best then
            for _, g in ipairs(SLG.Guides) do
                if g.pack == pack and SLG:IsGuideEligible(g) and not g.isStarter and not g.optional and g.minLevel and g.maxLevel then
                    if lvl >= g.minLevel and lvl < g.maxLevel then
                        best = g
                        break
                    end
                end
            end
        end
        if not best then
            for _, g in ipairs(SLG.Guides) do
                if g.pack == pack and SLG:IsGuideEligible(g) and not g.optional then
                    best = g
                    if lvl < (g.minLevel or 1) then
                        break
                    end
                end
            end
        end
    end

    -- 2. If this character is on the AoE Mage leveling pack AND eligible (Alliance Mage), pick their bracket!
    if not best and pack == "leveling" then
        for _, g in ipairs(SLG.Guides) do
            if g.pack == "leveling" and SLG:IsGuideEligible(g) and not g.optional and g.minLevel and g.maxLevel then
                if lvl >= g.minLevel and lvl < g.maxLevel then
                    best = g
                    break
                end
            end
        end
        if not best then
            for _, g in ipairs(SLG.Guides) do
                if g.pack == "leveling" and SLG:IsGuideEligible(g) and not g.optional then
                    best = g
                    break
                end
            end
        end
    end

    -- 2. Completionist (default for all non-Mage / Horde characters, or any toon who chose Completionist):
    --    a) Prefer the zone the character is currently standing in (if it has quests available at this level)
    --    b) For low-level starters (<=12), pick their race's home starting zone
    --    c) Otherwise pick the highest-ranked open-world zone for their current level!
    if not best and SLG.Completionist then
        local curZone = string.lower((GetRealZoneText and GetRealZoneText()) or (GetZoneText and GetZoneText()) or "")
        if curZone ~= "" then
            for _, g in ipairs(SLG.Completionist.Guides) do
                if g.category == "openworld" and SLG.Completionist:IsGuideVisible(g) and string.lower(g.name or "") == curZone then
                    local _, _, ready = SLG.Completionist:GetZoneProgress(g, lvl)
                    if ready > 0 then best = g; break end
                end
            end
        end
        if not best and lvl <= 12 and UnitRace then
            local _, raceFile = UnitRace("player")
            local startId = raceFile and RACE_STARTER_ZONE[raceFile]
            local sg = startId and SLG.GuidesById[startId]
            if sg and SLG:IsGuideEligible(sg) then best = sg end
        end
        if not best then
            local recs = SLG.Completionist:GetRecommendedZonesForLevel(lvl)
            if recs and recs[1] then best = recs[1].guide end
        end
        if not best then
            for _, g in ipairs(SLG.Completionist.Guides) do
                if SLG:IsGuideEligible(g) then best = g; break end
            end
        end
    end

    best = best or SLG.Guides[1]
    if best then self:LoadGuide(best.id, true) end
end

function Engine:LoadGuide(guideId, keepStep)
    local guide = SLG.GuidesById[guideId] or SLG.GuidesByName[guideId]
    if not guide then return end

    -- Remember previous guide & per-pack active guide so swapping between Leveling <-> Professions is 1 click!
    local prev = self.currentGuide
    if prev and prev.id ~= guide.id then
        SLG_CharDB.lastGuideId = prev.id
        if prev.pack ~= "professions" then
            SLG_CharDB.lastQuestGuideId = prev.id
        end
    end
    SLG_CharDB.lastGuideByPack = SLG_CharDB.lastGuideByPack or {}
    if guide.pack then
        SLG_CharDB.lastGuideByPack[guide.pack] = guide.id
    end
    if guide.pack ~= "professions" then
        SLG_CharDB.lastQuestGuideId = guide.id
    end

    if guide.buildSteps and (not guide.steps or #guide.steps == 0 or guide._dirty or guide.isDynamicProf) then
        guide.steps = guide:buildSteps() or {}
        guide._dirty = nil
        guide._labelPos = nil
    end
    self._lastPinKey = nil
    self.currentGuide = guide
    SLG_CharDB.currentGuideId = guide.id
    if guide.pack then SLG:SetActivePack(guide.pack) end
    self.castSeen = {}
    self.deathSeen = {}
    self.manualBrowse = false
    self.browseStepWasDone = false

    if keepStep and SLG_CharDB.stepByGuide[guide.id] then
        self.stepIdx = math.max(1, math.min(math.max(1, #guide.steps), SLG_CharDB.stepByGuide[guide.id]))
    else
        self.stepIdx = 1
        SLG_CharDB.stepByGuide[guide.id] = 1
    end

    self:Evaluate(true)
end

function Engine:GetSwapTarget()
    local cur = self.currentGuide
    if not cur then return nil end
    local targetId = nil
    if cur.pack == "professions" then
        targetId = SLG_CharDB.lastQuestGuideId or SLG_CharDB.lastGuideId
    else
        local lastProf = SLG_CharDB.lastGuideByPack and SLG_CharDB.lastGuideByPack["professions"]
        if lastProf and lastProf ~= cur.id then
            targetId = lastProf
        elseif SLG_CharDB.lastGuideId and SLG_CharDB.lastGuideId ~= cur.id then
            targetId = SLG_CharDB.lastGuideId
        end
    end
    if not targetId or targetId == cur.id then return nil end
    local g = SLG.GuidesById[targetId]
    if not g or not SLG:IsGuideEligible(g) then return nil end
    return g, (SLG_CharDB.stepByGuide and SLG_CharDB.stepByGuide[g.id]) or 1
end

function Engine:SwapBackGuide()
    local target = self:GetSwapTarget()
    if not target then
        SLG:Print("No previous guide to swap back to yet.")
        return
    end
    self:LoadGuide(target.id, true)
    if SLG.UI and SLG.UI.menu and SLG.UI.menu:IsShown() then
        SLG.UI:RebuildChapterList()
    end
end

function Engine:ResetCurrentGuide()
    if not self.currentGuide then return end
    local gid = self.currentGuide.id
    SLG_CharDB.stepByGuide[gid] = 1
    SLG_CharDB.manualDone[gid] = {}
    SLG_CharDB.manualActions = SLG_CharDB.manualActions or {}
    SLG_CharDB.manualActions[gid] = {}
    SLG_CharDB.visitedCamps[gid] = {}
    if SLG_CharDB.visitedPath then SLG_CharDB.visitedPath[gid] = {} end
    self.stepIdx = 1
    self.castSeen = {}
    self.deathSeen = {}
    self.manualBrowse = false
    self.browseStepWasDone = false
    self:Evaluate(true)
    SLG:Print("Reset chapter: |cffffff00" .. self.currentGuide.name .. "|r")
end

-- ============================================================================
-- Where an objective happens: the step's own act.at, or ObjectiveSpots.lua (1-3 spawns: the nearest)
-- ============================================================================
function SLG.SpotFor(act)
    if not act then return nil end
    if act.at and act.at.zone then return act.at end
    if act.type ~= "complete" or not act.qid then return nil end
    local Q = SLG.ObjectiveSpots and SLG.ObjectiveSpots[act.qid]
    local L = Q and Q[act.idx or 1]
    if not L or #L == 0 then return nil end
    if #L == 1 then return L[1] end
    local best, bd
    for _, p in ipairs(L) do
        local d, _, same = SLG.MapData:GetVectorToWaypoint(p.zone, p.x, p.y)
        if same and d and (not bd or d < bd) then best, bd = p, d end
    end
    return best or L[1]
end

-- ============================================================================
-- Single Action Evaluation
-- ============================================================================
local function AnyAltDone(altDone)
    if not altDone then return false end
    for _, qid in ipairs(altDone) do
        if SLG.IsQuestCompleted(qid) then return true end
    end
    return false
end

function Engine:IsActionManuallyDone(guideId, stepIdx, actIdx)
    if not guideId or not stepIdx or not actIdx then return false end
    local ma = SLG_CharDB.manualActions and SLG_CharDB.manualActions[guideId]
    local sa = ma and ma[stepIdx]
    return (sa and sa[actIdx]) and true or false
end

function Engine:EvalActionRaw(act, stepIdx)
    local t = act.type
    if t == "accept" then
        local done = SLG:IsOnQuest(act.qid) or SLG.IsQuestCompleted(act.qid) or AnyAltDone(act.altDone)
        return done, act.text or ("Accept quest " .. tostring(act.qid))
    elseif t == "turnin" then
        local done = SLG.IsQuestCompleted(act.qid) or AnyAltDone(act.altDone)
        return done, act.text or ("Turn in quest " .. tostring(act.qid))
    elseif t == "complete" then
        if AnyAltDone(act.altDone) then
            return true, act.text or "Completed (alternate/breadcrumb)"
        end
        local done, cur, req, liveText = SLG:GetQuestObjectiveState(act.qid, act.idx or 1)
        local label = (liveText and liveText ~= "") and liveText or (act.text or ("Objective " .. tostring(act.qid)))
        if not done and cur and req and req > 1 and not string.find(label, "/") then
            label = string.format("%s (%d/%d)", label, cur, req)
        end
        return done, label
    elseif t == "collect" then
        local have = SLG.GetItemCount(act.itemId, act.includeBank and true or false) or 0
        local need = act.count or 1
        local qDone = act.qid and SLG.IsQuestCompleted(act.qid)
        local skillPassed = false
        if act.untilSkill and act.prof then
            local cur = SLG:GetProfessionSkill(act.prof)
            if cur >= act.untilSkill then skillPassed = true end
        end
        local done = qDone or skillPassed or (have >= need)
        local label = string.format("%s (%d/%d)", act.text or ("Item " .. tostring(act.itemId)), math.min(have, need), need)
        return done, label
    elseif t == "skill" then
        local cur, maxRank = SLG:GetProfessionSkill(act.prof)
        local done
        local label
        if act.maxRank then
            done = (maxRank >= act.maxRank)
            label = act.text or string.format("Train %s (cap %d)", act.prof or "Profession", act.maxRank)
            if not done then
                label = string.format("%s (%d/%d cap)", label, maxRank, act.maxRank)
            end
        else
            local need = act.level or 1
            done = (cur >= need)
            label = act.text or string.format("Reach %s %d", act.prof or "Profession", need)
            if not done then
                label = string.format("%s (%d/%d)", label, cur, need)
            end
        end
        return done, label
    elseif t == "train" then
        local done = SLG.IsSpellKnown(act.spellId)
        return done, act.text or ("Train spell " .. tostring(act.spellId))
    elseif t == "xp" then
        local lvl = UnitLevel("player") or 1
        local xp = UnitXP("player") or 0
        local reqLvl = act.level or 1
        local reqXP = act.xp or 0
        local done = (lvl > reqLvl) or (lvl == reqLvl and xp >= reqXP)
        local label = act.text or ("Reach Level " .. tostring(reqLvl))
        if not done and lvl == reqLvl and reqXP > 0 then
            label = string.format("%s (%d / %d XP)", label, xp, reqXP)
        end
        return done, label
    elseif t == "home" then
        local bind = string.lower(GetBindLocation() or "")
        local target = string.lower(act.location or "")
        local done = (target ~= "" and string.find(bind, target, 1, true) ~= nil)
        return done, act.text or ("Set Hearthstone to " .. (act.location or "Inn"))
    elseif t == "fp" then
        local key = string.lower(act.node or "")
        local done = (SLG_CharDB.fps and SLG_CharDB.fps[key]) and true or false
        return done, act.text or ("Unlock Flight Path: " .. (act.node or ""))
    elseif t == "fly" or t == "zone" then
        local z = string.lower(GetZoneText() or "")
        local sz = string.lower(GetSubZoneText() or "")
        local target = string.lower(act.dest or "")
        local done = (target ~= "" and (string.find(z, target, 1, true) ~= nil or string.find(sz, target, 1, true) ~= nil))
        return done, act.text or ((t == "fly" and "Fly to " or "Travel to ") .. (act.dest or ""))
    elseif t == "cast" or t == "hs" then
        local done = self.castSeen[stepIdx] and true or false
        if not done and act.dest then
            local z = string.lower(GetZoneText() or "")
            local sz = string.lower(GetSubZoneText() or "")
            local d = string.lower(act.dest)
            if string.find(z, d, 1, true) or string.find(sz, d, 1, true) then done = true end
        end
        return done, act.text or (t == "hs" and "Use Hearthstone" or "Cast spell")
    elseif t == "deathskip" then
        local done = self.deathSeen[stepIdx] and true or false
        if not done and act.dest then
            local z = string.lower(GetZoneText() or "")
            local sz = string.lower(GetSubZoneText() or "")
            local d = string.lower(act.dest)
            if string.find(z, d, 1, true) or string.find(sz, d, 1, true) then done = true end
        end
        return done, act.text or "Death-skip to graveyard"
    end
    return false, act.text or ""
end

function Engine:EvalAction(act, stepIdx, actIdx)
    local realDone, label = self:EvalActionRaw(act, stepIdx)
    local g = self.currentGuide
    local manual = (g and actIdx) and self:IsActionManuallyDone(g.id, stepIdx, actIdx) or false
    return (realDone or manual), label, realDone, manual
end

function Engine:ToggleActionDone(stepIdx, actIdx)
    local g = self.currentGuide
    if not g or not stepIdx or not actIdx then return end
    local step = g.steps and g.steps[stepIdx]
    local act = step and step.actions and step.actions[actIdx]
    if not act then return end

    local realDone = self:EvalActionRaw(act, stepIdx)
    local gid = g.id
    SLG_CharDB.manualActions = SLG_CharDB.manualActions or {}
    SLG_CharDB.manualActions[gid] = SLG_CharDB.manualActions[gid] or {}
    SLG_CharDB.manualActions[gid][stepIdx] = SLG_CharDB.manualActions[gid][stepIdx] or {}
    local sa = SLG_CharDB.manualActions[gid][stepIdx]

    if sa[actIdx] then
        -- Uncheck manually checked action
        sa[actIdx] = nil
        if act.type == "fp" and act.node and SLG_CharDB.fps then
            SLG_CharDB.fps[string.lower(act.node)] = nil
        elseif act.type == "cast" or act.type == "hs" then
            self.castSeen[stepIdx] = nil
        elseif act.type == "deathskip" then
            self.deathSeen[stepIdx] = nil
        end
        if SLG_CharDB.manualDone[gid] then
            SLG_CharDB.manualDone[gid][stepIdx] = nil
        end
        self:Evaluate(false)
        return
    end

    if realDone then
        -- Already genuinely completed in-game
        return
    end

    -- Mark this action checked off!
    sa[actIdx] = true
    if act.type == "fp" and act.node then
        SLG_CharDB.fps = SLG_CharDB.fps or {}
        SLG_CharDB.fps[string.lower(act.node)] = true
    elseif act.type == "cast" or act.type == "hs" then
        self.castSeen[stepIdx] = true
    elseif act.type == "deathskip" then
        self.deathSeen[stepIdx] = true
    end

    -- If checking this action completed the current step, clear manualBrowse and auto-advance cleanly!
    if stepIdx == self.stepIdx and self:IsStepComplete(g, stepIdx) then
        self.manualBrowse = false
        self.browseStepWasDone = false
        self:Evaluate(true)
    else
        self:Evaluate(false)
    end
end

function Engine:IsStepEligible(step)
    if not step then return false end
    if step.faction and step.faction ~= SLG:GetPlayerFaction() then
        return false
    end
    if step.classMask and step.classMask ~= 0 then
        local cBit = SLG:GetPlayerClassBit()
        if cBit ~= 0 and not SLG.HasBitOverlap(step.classMask, cBit) then
            return false
        end
    end
    if step.raceMask and step.raceMask ~= 0 then
        local rBit = SLG:GetPlayerRaceBit()
        if rBit ~= 0 and not SLG.HasBitOverlap(step.raceMask, rBit) then
            return false
        end
    end
    return true
end

function Engine:GetVisibleStepProgress()
    local g = self.currentGuide
    if not g or not g.steps then return 1, 1 end
    local curVis, totVis = 0, 0
    for i, st in ipairs(g.steps) do
        if not st.stickyUntil and self:IsStepEligible(st) then
            totVis = totVis + 1
            if i <= (self.stepIdx or 1) then
                curVis = totVis
            end
        end
    end
    if totVis == 0 then return 1, #g.steps end
    return math.max(1, curVis), totVis
end

function Engine:IsStepReallyComplete(guide, idx)
    local step = guide.steps[idx]
    if not step then return true end
    if not self:IsStepEligible(step) then return true end
    if not step.actions or #step.actions == 0 then
        return false -- Pure note/manual step: advances via click or Next button
    end
    for _, act in ipairs(step.actions) do
        local done = self:EvalActionRaw(act, idx)
        if not done then return false end
    end
    return true
end

function Engine:IsStepComplete(guide, idx)
    local step = guide.steps[idx]
    if not step then return true end
    if not self:IsStepEligible(step) then return true end
    local gid = guide.id
    if SLG_CharDB.manualDone[gid] and SLG_CharDB.manualDone[gid][idx] then
        -- Never keep a step manually skipped if the player actively picked up one of its quests!
        local activeQuest = false
        for _, act in ipairs(step.actions or {}) do
            if (act.type == "complete" or act.type == "turnin") and act.qid
                and SLG:IsOnQuest(act.qid) and not SLG.IsQuestCompleted(act.qid) then
                activeQuest = true
                break
            end
        end
        if activeQuest then
            SLG_CharDB.manualDone[gid][idx] = nil
        else
            return true
        end
    end
    if not step.actions or #step.actions == 0 then
        return false
    end
    for aIdx, act in ipairs(step.actions) do
        local done = self:EvalAction(act, idx, aIdx)
        if not done then return false end
    end
    return true
end

function Engine:ClearManualSkipForQuest(qid)
    local g = self.currentGuide
    if not g or not qid then return end
    local md = SLG_CharDB.manualDone and SLG_CharDB.manualDone[g.id]
    local ma = SLG_CharDB.manualActions and SLG_CharDB.manualActions[g.id]
    if not md and not ma then return end
    for i, st in ipairs(g.steps) do
        if st.actions then
            for aIdx, act in ipairs(st.actions) do
                if act.qid == qid then
                    if md then md[i] = nil end
                    if ma and ma[i] then ma[i][aIdx] = nil end
                end
            end
        end
    end
end

-- Compute active sticky (#completewith) steps that span the current step index
function Engine:ComputeStickies()
    local stickies = {}
    local g = self.currentGuide
    if not g then return stickies end

    -- Cache label -> step index once per guide (avoids scanning every step on every event!)
    local labelPos = g._labelPos
    if not labelPos then
        labelPos = {}
        for i, st in ipairs(g.steps) do
            if st.label then labelPos[st.label] = i end
        end
        g._labelPos = labelPos
    end

    for i = 1, self.stepIdx - 1 do
        local st = g.steps[i]
        if st.stickyUntil and self:IsStepEligible(st) then
            local endIdx = (st.stickyUntil == "next") and (i + 1) or (labelPos[st.stickyUntil] or (#g.steps + 1))
            if self.stepIdx <= endIdx and not self:IsStepComplete(g, i) then
                table.insert(stickies, { idx = i, step = st })
            end
        end
    end
    self.activeStickies = stickies
    return stickies
end

-- Check if the NEXT 1-click object/turnin step is already within proximityAlertYd!
function Engine:CheckNearbyUpcomingStep()
    local g = self.currentGuide
    if not g then return nil end
    local radius = SLG_DB.proximityAlertYd or 95
    local curStep = g.steps[self.stepIdx]
    local curWp = curStep and curStep.waypoints and curStep.waypoints[1]
    for offset = 1, 2 do
        local nIdx = self.stepIdx + offset
        local nStep = g.steps[nIdx]
        if nStep and not nStep.stickyUntil and nStep.waypoints and #nStep.waypoints == 1 and not self:IsStepComplete(g, nIdx) then
            local wp = nStep.waypoints[1]
            local sameSpot = curWp and curWp.zone == wp.zone
                and math.abs((curWp.x or 0) - (wp.x or 0)) < 0.5
                and math.abs((curWp.y or 0) - (wp.y or 0)) < 0.5
            if not sameSpot then
                local dist, _, sameCont = SLG.MapData:GetVectorToWaypoint(wp.zone, wp.x, wp.y)
                if sameCont and dist and dist <= radius then
                    local hint = nStep.target or (nStep.actions and nStep.actions[1] and nStep.actions[1].text) or "Next Step"
                    return string.format("Nearby: %s (%d yd)", hint, math.floor(dist + 0.5))
                end
            end
        end
    end
    return nil
end

function Engine:RefreshDynamicWaypoint()
    local g = self.currentGuide
    if not g then return end
    local step = g.steps[self.stepIdx]
    if not step then
        if SLG.Arrow then SLG.Arrow:SetTarget(nil) end
        return
    end
    -- the next objective still open: its name labels the arrow, and its own spot (act.at) leads when it has one
    local openAct, openLabel, openIdx
    for aIdx, act in ipairs(step.actions or {}) do
        local done, lbl = self:EvalAction(act, self.stepIdx, aIdx)
        if not done then openAct, openLabel, openIdx = act, lbl, aIdx; break end
    end
    self._openActIdx = openIdx or 0
    local wp, cIdx, cTotal, _, viaLabel
    local spot = SLG.SpotFor(openAct)
    if spot then
        wp, cIdx, cTotal = spot, 1, 1
    else
        wp, cIdx, cTotal, _, viaLabel = SLG.MapData:SelectBestWaypoint(g.id, self.stepIdx, step)
    end
    local label = viaLabel or step.target or openLabel or (step.actions and step.actions[1] and step.actions[1].text)
        or (wp and wp.zone) or ""
    local prox = self:CheckNearbyUpcomingStep()
    if SLG.Arrow then
        SLG.Arrow:SetTarget(wp, label, cIdx, cTotal, prox)
    end
end

function Engine:Evaluate(autoAdvance)
    local g = self.currentGuide
    if not g or #g.steps == 0 then return end

    -- Skip over sticky-only steps automatically (they render in the Sticky Panel!)
    -- and auto-advance completed steps!
    if autoAdvance then
        local guard = 0
        local maxGuard = #g.steps + 10
        while self.stepIdx <= #g.steps and guard < maxGuard do
            guard = guard + 1
            local st = g.steps[self.stepIdx]
            if st.stickyUntil then
                self.stepIdx = self.stepIdx + 1
            elseif self:IsStepComplete(g, self.stepIdx) then
                self.stepIdx = self.stepIdx + 1
            else
                break
            end
        end
        if self.stepIdx > #g.steps then
            -- Chapter complete! Auto-chain if #next is defined
            if g.nextGuide and SLG.GuidesByName[g.nextGuide] then
                SLG:Print("Chapter complete! Advancing to |cff00ff00" .. g.nextGuide .. "|r")
                self:LoadGuide(g.nextGuide, false)
                return
            else
                self.stepIdx = #g.steps
            end
        end
        SLG_CharDB.stepByGuide[g.id] = self.stepIdx
    end

    self:ComputeStickies()
    self:RefreshDynamicWaypoint()
    if SLG.Pins then
        local pinKey = g.id .. ":" .. tostring(self.stepIdx) .. ":" .. tostring(self._openActIdx or 0)
        if pinKey ~= self._lastPinKey then
            self._lastPinKey = pinKey
            SLG.Pins:Rebuild()
        end
    end
    if SLG.UI then SLG.UI:Refresh() end
    if SLG.ItemBar then SLG.ItemBar:Refresh() end
    self:NoteStepChange()
end

-- Pace: how long steps take this login (for "time to the end of the chapter"). A step that took over
-- 15 minutes was a break, not a step, and is left out.
local PACE_KEEP, PACE_MAX_GAP = 20, 900
function Engine:NoteStepChange()
    local g = self.currentGuide
    local key = g and (g.id .. ":" .. tostring(self.stepIdx))
    if key == self.paceKey then return end
    local now = GetTime()
    if self.paceKey and self.paceSince then
        local secs = now - self.paceSince
        if secs > 2 and secs < PACE_MAX_GAP then
            self.paceTimes = self.paceTimes or {}
            table.insert(self.paceTimes, secs)
            if #self.paceTimes > PACE_KEEP then table.remove(self.paceTimes, 1) end
        end
    end
    self.paceKey, self.paceSince = key, now
    if SLG.NotifyGuideChanged then SLG.NotifyGuideChanged() end
end

-- average seconds per step this login, once at least 3 steps were timed
function Engine:GetStepPace()
    local t = self.paceTimes
    if not t or #t < 3 then return nil end
    local sum = 0
    for _, v in ipairs(t) do sum = sum + v end
    return sum / #t
end

function Engine:AdvanceStep(markManual)
    local g = self.currentGuide
    if not g then return end

    -- When stepping back with < to review earlier steps, > steps forward ONE eligible step at a time
    -- until we reach the active incomplete frontier (then resumes normal auto-advance!).
    if self.manualBrowse then
        local nxt = self.stepIdx + 1
        while nxt <= #g.steps and g.steps[nxt] and (g.steps[nxt].stickyUntil or not self:IsStepEligible(g.steps[nxt])) do
            nxt = nxt + 1
        end
        if nxt <= #g.steps then
            self.stepIdx = nxt
            SLG_CharDB.stepByGuide[g.id] = nxt
            if not self:IsStepComplete(g, nxt) then
                self.manualBrowse = false
                self.browseStepWasDone = false
                self:Evaluate(true)
            else
                self.browseStepWasDone = true
                self:Evaluate(false)
            end
            return
        else
            self.manualBrowse = false
            self.browseStepWasDone = false
        end
    end

    if markManual then
        SLG_CharDB.manualDone[g.id] = SLG_CharDB.manualDone[g.id] or {}
        SLG_CharDB.manualDone[g.id][self.stepIdx] = true
    end
    if self.stepIdx < #g.steps then
        self.stepIdx = self.stepIdx + 1
        SLG_CharDB.stepByGuide[g.id] = self.stepIdx
    elseif g.nextGuide and SLG.GuidesByName[g.nextGuide] then
        self:LoadGuide(g.nextGuide, false)
        return
    end
    self:Evaluate(true)
end

function Engine:PreviousStep()
    local g = self.currentGuide
    if not g then return end
    if self.stepIdx > 1 then
        local prev = self.stepIdx - 1
        while prev > 1 and g.steps[prev] and (g.steps[prev].stickyUntil or not self:IsStepEligible(g.steps[prev])) do
            prev = prev - 1
        end
        -- Do not land on a leading sticky-only or ineligible step
        if g.steps[prev] and (g.steps[prev].stickyUntil or not self:IsStepEligible(g.steps[prev])) then
            return
        end
        -- Clear manual skip on the step we went back to so missed quests are live again!
        if SLG_CharDB.manualDone[g.id] then
            SLG_CharDB.manualDone[g.id][prev] = nil
        end
        self.stepIdx = prev
        SLG_CharDB.stepByGuide[g.id] = prev
        -- Only pin (manualBrowse) if the step is ACTUALLY already completed in-game.
        -- If it's an uncompleted/missed quest, stay LIVE so picking it up auto-advances immediately!
        local reallyDone = self:IsStepReallyComplete(g, prev)
        self.manualBrowse = reallyDone
        self.browseStepWasDone = reallyDone
    end
    self:Evaluate(false)
end

function Engine:ResumeFrontier()
    local g = self.currentGuide
    if not g then return end
    self.manualBrowse = false
    self.browseStepWasDone = false
    -- Advance from current step to the very next uncompleted step (never skipping active quests!)
    local nxt = self.stepIdx + 1
    while nxt <= #g.steps do
        local st = g.steps[nxt]
        if st and not st.stickyUntil and self:IsStepEligible(st) and not self:IsStepComplete(g, nxt) then
            self.stepIdx = nxt
            SLG_CharDB.stepByGuide[g.id] = nxt
            self:Evaluate(true)
            return
        end
        nxt = nxt + 1
    end
    self:Evaluate(true)
end

function Engine:SelectStepLocation(stepIdx, loc)
    local g = self.currentGuide
    if not g or not stepIdx or not loc or not loc.zone then return end
    local st = g.steps and g.steps[stepIdx]
    if not st then return end
    st.target = loc.npc
    st.waypoints = { { zone = loc.zone, x = loc.x, y = loc.y, radius = loc.radius } }
    st._selectedLocKey = (loc.npc or "farm") .. ":" .. loc.zone
    self._lastPinKey = nil
    self:RefreshDynamicWaypoint()
    if SLG.Pins then
        SLG.Pins:Rebuild()
        SLG.Pins:SetGameWaypoint(st.waypoints[1], true)
    end
    if SLG.UI then SLG.UI:Refresh() end
    local who = loc.npc and (loc.npc .. " in " .. loc.zone) or loc.zone
    SLG:Print(string.format("Pinned route to |cff00ccff%s|r (%.1f, %.1f).", who, loc.x or 0, loc.y or 0))
end

function Engine:JumpToStep(idx)
    local g = self.currentGuide
    if not g or not idx or idx < 1 or idx > #g.steps then return end
    local st = g.steps[idx]
    if not st or st.stickyUntil or not self:IsStepEligible(st) then return end
    if SLG_CharDB.manualDone and SLG_CharDB.manualDone[g.id] then
        SLG_CharDB.manualDone[g.id][idx] = nil
    end
    self.stepIdx = idx
    SLG_CharDB.stepByGuide[g.id] = idx
    local reallyDone = self:IsStepReallyComplete(g, idx)
    self.manualBrowse = reallyDone
    self.browseStepWasDone = reallyDone
    self:Evaluate(false)
end

function Engine:GetXPRateText()
    -- just the value: the HUD footer adds the "XP/hr" label and the colours
    local xph
    -- the SGJ XP bar's session rate when it is loaded, so the two never disagree
    local fromBar = _G.SGJ_XP_GetXPPerHour
    if type(fromBar) == "function" then
        local ok, v = pcall(fromBar)
        if ok and type(v) == "number" then xph = math.floor(v) end
    end
    if not xph then
        local elapsed = math.max(1, GetTime() - (self.sessionStart or GetTime()))
        local gained = self.sessionXP or 0
        if elapsed < 30 or gained <= 0 then
            return "--"
        end
        xph = math.floor((gained / elapsed) * 3600)
    end
    if xph <= 0 then return "--" end
    if xph >= 1000 then
        return string.format("%.1fk", xph / 1000)
    end
    return tostring(xph)
end

function Engine:StepNeedsXP()
    local g = self.currentGuide
    local step = g and g.steps and g.steps[self.stepIdx]
    if step and step.actions then
        for _, act in ipairs(step.actions) do
            if act.type == "xp" then return true end
        end
    end
    for _, entry in ipairs(self.activeStickies or {}) do
        for _, act in ipairs(entry.step.actions or {}) do
            if act.type == "xp" then return true end
        end
    end
    return false
end

function Engine:FlushEventEvaluate()
    self._evalPending = nil
    if self.manualBrowse then
        local g = self.currentGuide
        if g and not self.browseStepWasDone and self:IsStepComplete(g, self.stepIdx) then
            self.manualBrowse = false
            self:Evaluate(true)
        else
            self:Evaluate(false)
        end
    else
        self:Evaluate(true)
    end
end

function Engine:ScheduleEventEvaluate()
    if C_Timer and C_Timer.After then
        if self._evalPending then return end
        self._evalPending = true
        C_Timer.After(0.05, function() self:FlushEventEvaluate() end)
    else
        self:FlushEventEvaluate()
    end
end

function Engine:OnEvent(event, arg1, arg2, arg3)
    -- Ignore non-player spellcasts immediately (avoids rebuilding HUD/pins on every nearby city/combat cast!)
    if event == "UNIT_SPELLCAST_SUCCEEDED" and arg1 ~= "player" then
        return
    end

    if event == "QUEST_ACCEPTED" then
        -- Classic passes (questLogIndex, questId) or (questId): un-skip any steps for the quest just picked up!
        local qid = tonumber(arg2) or tonumber(arg1)
        if qid then self:ClearManualSkipForQuest(qid) end
    elseif event == "PLAYER_XP_UPDATE" or event == "PLAYER_LEVEL_UP" then
        local curXP = UnitXP("player") or 0
        local curLvl = UnitLevel("player") or 1
        local delta = 0
        if curXP < (self.lastXP or 0) then
            -- the bar wrapped (level up): the rest of the old level's bar, plus what is already on the new one. Keyed on the
            -- XP drop, not the level, so it counts once even when UnitLevel updates an event later.
            delta = math.max(0, (self.lastXPMax or 0) - (self.lastXP or 0)) + curXP
        elseif curXP > self.lastXP then
            delta = curXP - self.lastXP
        end
        if delta > 0 then
            self.sessionXP = (self.sessionXP or 0) + delta
        end
        self.lastXP = curXP
        self.lastXPMax = UnitXPMax("player") or self.lastXPMax
        self.lastLevel = curLvl
        -- Fast path: on routine mob-kill XP ticks without an XP step, only refresh XP/hr in the HUD footer!
        if event == "PLAYER_XP_UPDATE" and not self:StepNeedsXP() then
            if SLG.UI then SLG.UI:UpdateHeader() end
            return
        end
    elseif event == "TAXIMAP_OPENED" then
        -- Record ONLY genuinely unlocked & usable flight master nodes ("CURRENT" or "REACHABLE").
        -- Undiscovered nodes return "NONE", "DISTANT", or "UNREACHABLE" and must NEVER be counted!
        if NumTaxiNodes and TaxiNodeName and TaxiNodeGetType then
            SLG_CharDB.fps = SLG_CharDB.fps or {}
            local changed = false
            for i = 1, NumTaxiNodes() do
                local name = TaxiNodeName(i)
                local nt = TaxiNodeGetType(i)
                if name then
                    local short = string.lower(string.match(name, "^([^,]+)") or name)
                    local full = string.lower(name)
                    if nt == "CURRENT" or nt == "REACHABLE" then
                        if not SLG_CharDB.fps[short] or not SLG_CharDB.fps[full] then changed = true end
                        SLG_CharDB.fps[short] = true
                        SLG_CharDB.fps[full] = true
                    elseif nt == "NONE" or nt == "UNREACHABLE" then
                        if SLG_CharDB.fps[short] or SLG_CharDB.fps[full] then changed = true end
                        SLG_CharDB.fps[short] = nil
                        SLG_CharDB.fps[full] = nil
                    end
                end
            end
            if changed and SLG.Nav and SLG.Arrow and SLG.Arrow.currentTarget then
                SLG.Nav:Plan(SLG.Arrow.currentTarget)
            end
        end
    elseif event == "UI_INFO_MESSAGE" then
        local msg = type(arg2) == "string" and arg2 or (type(arg1) == "string" and arg1 or "")
        local low = string.lower(msg)
        local matchFP = (ERR_NEWTAXIPATH and msg == ERR_NEWTAXIPATH) or string.find(low, "flight path discovered", 1, true)
        if matchFP then
            local g = self.currentGuide
            local step = g and g.steps[self.stepIdx]
            if step and step.actions then
                for _, act in ipairs(step.actions) do
                    if act.type == "fp" and act.node then
                        SLG_CharDB.fps = SLG_CharDB.fps or {}
                        SLG_CharDB.fps[string.lower(act.node)] = true
                    end
                end
            end
        end
    elseif event == "UNIT_SPELLCAST_SUCCEEDED" and arg1 == "player" then
        local spellId = arg3
        local g = self.currentGuide
        local step = g and g.steps[self.stepIdx]
        if step and step.actions then
            for _, act in ipairs(step.actions) do
                if (act.type == "cast" and act.spellId == spellId) or (act.type == "hs" and spellId == 8690) then
                    self.castSeen[self.stepIdx] = true
                end
            end
        end
    elseif event == "AUCTION_HOUSE_SHOW" then
        SLG._ahOpen = true
        return
    elseif event == "COMMODITY_SEARCH_RESULTS_UPDATED" or event == "ITEM_SEARCH_RESULTS_UPDATED" or event == "AUCTION_HOUSE_BROWSE_RESULTS_UPDATED" then
        if SLG.Professions and SLG.Professions.CaptureLiveAHResults then
            SLG.Professions:CaptureLiveAHResults(event, arg1)
        end
        return
    elseif event == "AUCTION_HOUSE_CLOSED" then
        SLG._ahOpen = false
        if self.currentGuide and self.currentGuide.isDynamicProf and SLG.Professions then
            SLG.Professions:RefreshAll(false)
            return
        end
    elseif event == "BAG_UPDATE_DELAYED" then
        if self.currentGuide and self.currentGuide.isDynamicProf and SLG.Professions
            and SLG.Professions:IsLevelingMode()
            and SLG.Professions:CheckBagCraftableChanged(self.currentGuide, self.stepIdx) then
            SLG.Professions:RefreshAll(false)
            return
        end
    elseif event == "SKILL_LINES_CHANGED" or event == "CHAT_MSG_SKILL" then
        if self.currentGuide and self.currentGuide.isDynamicProf and SLG.Professions then
            local liveSkill = SLG:GetProfessionSkill(self.currentGuide.profName)
            if liveSkill ~= self.currentGuide._compiledSkill then
                SLG.Professions:RefreshAll(false)
                return
            end
        end
        if SLG.UI and SLG.UI.menu and SLG.UI.menu:IsShown() and SLG:GetActivePack() == "professions" then
            SLG.UI:RebuildChapterList()
        end
    elseif event == "ZONE_CHANGED_NEW_AREA" then
        if self.currentGuide and self.currentGuide.isDynamicProf and SLG.Professions and SLG.MapData then
            local _, _, _, pMapID = SLG.MapData:GetPlayerWorldPos()
            if pMapID and pMapID ~= self.currentGuide._compiledMapId then
                SLG.Professions:RefreshAll(false)
                return
            end
        end
    elseif event == "PLAYER_ALIVE" or event == "PLAYER_UNGHOST" then
        if not UnitIsDeadOrGhost("player") then
            local g = self.currentGuide
            local step = g and g.steps[self.stepIdx]
            if step and step.actions then
                for _, act in ipairs(step.actions) do
                    if act.type == "deathskip" then
                        self.deathSeen[self.stepIdx] = true
                    end
                end
            end
        end
    end

    self:ScheduleEventEvaluate()
end
