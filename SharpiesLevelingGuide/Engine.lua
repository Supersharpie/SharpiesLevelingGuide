-- ============================================================================
-- Sharpie's Leveling Guide — Engine.lua
-- Event-driven step tracker, sticky background goals, proximity alerts & XP/hr!
-- Copyright (c) 2026 SuperSharpie. All Rights Reserved.
-- ============================================================================

local _, SLG = ...
local Engine = {}
SLG.Engine = Engine
local HasMountOrRiding
local RIDING_SPELL_SET = {
    [33388] = true, [33391] = true, [6743] = true, [824] = true,
    [825] = true, [826] = true, [828] = true, [10907] = true,
    [18995] = true, [10861] = true, [10906] = true, [10908] = true, [18996] = true,
}

-- The chapter after g: nextGuideByClass (class token -> chapter name) overrides nextGuide for that class.
function SLG:NextGuideName(g)
    if not g then return nil end
    local byClass = g.nextGuideByClass
    if byClass then
        local _, cls = UnitClass("player")
        if cls and byClass[cls] then return byClass[cls] end
    end
    return g.nextGuide
end

Engine.currentGuide = nil
Engine.stepIdx = 1
Engine.activeStickies = {}   -- currently active #completewith background steps
Engine.castSeen = {}         -- [stepIdx] = true when cast/hs observed
Engine.deathSeen = {}        -- [stepIdx] = true when deathskip observed
Engine.boundSeen = {}        -- [stepIdx] = true when HEARTHSTONE_BOUND observed in target zone
Engine.lookSeen = {}         -- [stepIdx] = true once the player has had a look around a "look" step's spot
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
    if SLG.UpgradeRun then SLG.UpgradeRun.Restore() end
    local savedId = SLG_CharDB.currentGuideId
    local savedGuide = savedId and SLG.GuidesById[savedId]
    if savedGuide and SLG:IsGuideEligible(savedGuide) then
        self:LoadGuide(savedGuide.id, true)
    elseif #SLG.Guides > 0 then
        self:LoadBestGuideForLevel(UnitLevel("player") or 1)
    end

    local f = CreateFrame("Frame")
    local events = {
        "QUEST_LOG_UPDATE", "QUEST_TURNED_IN", "QUEST_ACCEPTED", "QUEST_WATCH_UPDATE",
        "BAG_UPDATE_DELAYED", "PLAYER_XP_UPDATE", "PLAYER_LEVEL_UP",
        "LEARNED_SPELL_IN_TAB", "SPELLS_CHANGED",
        "SKILL_LINES_CHANGED", "CHAT_MSG_SKILL", "TRADE_SKILL_UPDATE", "TRADE_SKILL_LIST_UPDATE", "TRADE_SKILL_DATA_SOURCE_CHANGED",
        "AUCTION_HOUSE_SHOW", "AUCTION_HOUSE_CLOSED",
        "COMMODITY_SEARCH_RESULTS_UPDATED", "ITEM_SEARCH_RESULTS_UPDATED", "AUCTION_HOUSE_BROWSE_RESULTS_UPDATED",
        "ZONE_CHANGED", "ZONE_CHANGED_NEW_AREA", "ZONE_CHANGED_INDOORS",
        "HEARTHSTONE_BOUND", "TAXIMAP_OPENED", "PLAYER_CONTROL_GAINED", "UI_INFO_MESSAGE",
        "PLAYER_DEAD", "PLAYER_ALIVE", "PLAYER_UNGHOST",
        "PLAYER_EQUIPMENT_CHANGED", "CHARACTER_POINTS_CHANGED",
        "PLAYER_TALENT_UPDATE", "TRAIT_CONFIG_UPDATED",
    }
    for _, ev in ipairs(events) do
        pcall(f.RegisterEvent, f, ev)
    end
    -- Only listen to player's own spellcasts & stat changes (never nearby players/mobs in cities!)
    if f.RegisterUnitEvent then
        pcall(f.RegisterUnitEvent, f, "UNIT_SPELLCAST_SUCCEEDED", "player")
        pcall(f.RegisterUnitEvent, f, "UNIT_MAXPOWER", "player")
        pcall(f.RegisterUnitEvent, f, "UNIT_MAXHEALTH", "player")
    else
        pcall(f.RegisterEvent, f, "UNIT_SPELLCAST_SUCCEEDED")
        pcall(f.RegisterEvent, f, "UNIT_MAXPOWER")
        pcall(f.RegisterEvent, f, "UNIT_MAXHEALTH")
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
    Skyborne = "ally_01_12_zephras",
}

local HORDE_RACE_STARTER = {
    Orc     = "horde_01_12_durotar",
    Troll   = "horde_01_12_durotar",
    Tauren  = "horde_01_12_mulgore",
    Scourge = "horde_01_12_tirisfal",
    Skyborne = "horde_01_12_zephras",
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
                    best = g -- the last chapter at 60
                    if lvl < (g.minLevel or 1) then break end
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
            if raceFile == "Skyborne" then
                startId = SLG:GetPlayerFaction() == "Horde" and "comp_h_z_zephras_isle" or "comp_a_z_zephras_isle"
            end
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
        if prev.pack ~= "professions" and prev.pack ~= "upgrade" then
            SLG_CharDB.lastQuestGuideId = prev.id
        end
    end
    SLG_CharDB.lastGuideByPack = SLG_CharDB.lastGuideByPack or {}
    if guide.pack then
        SLG_CharDB.lastGuideByPack[guide.pack] = guide.id
    end
    if guide.pack ~= "professions" and guide.pack ~= "upgrade" then
        SLG_CharDB.lastQuestGuideId = guide.id
    end

    if guide.buildSteps and (not guide.steps or #guide.steps == 0 or guide._dirty or guide.isDynamicProf) then
        guide.steps = guide:buildSteps() or {}
        guide._dirty = nil
        guide._labelPos = nil
    end
    if SLG.Professions and SLG.Professions.PointTrainers then SLG.Professions:PointTrainers(guide) end
    self._lastPinKey = nil
    self.currentGuide = guide
    SLG_CharDB.currentGuideId = guide.id
    if guide.pack then SLG:SetActivePack(guide.pack) end
    self.castSeen = {}
    self.deathSeen = {}
    self.boundSeen = {}
    self.lookSeen = {}
    self._lookStep, self._lookSecs = nil, nil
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
    if cur.pack == "upgrade" then
        targetId = cur.returnTo or SLG_CharDB.lastQuestGuideId
    elseif cur.pack == "professions" then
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
    self.boundSeen = {}
    self.lookSeen = {}
    self._lookStep, self._lookSecs = nil, nil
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
-- Landed? Some flight masters stand outside the town they are named after (Lakeshire's is south of
-- the bridge), so a "fly" step also counts as done next to the destination's flight master, or
-- anywhere in its zone once the step has been up for a few seconds. Never while still in the air.
-- ============================================================================
local FLY_NEAR = 200 -- yards
function Engine:AtFlightDest(target, zone, stepIdx)
    local data = _G.SLG_NAV_TRAVEL
    if target == "" or not data or not data.nodes then return false end
    if UnitOnTaxi and UnitOnTaxi("player") then return false end
    local g = self.currentGuide
    if not g or self.paceKey ~= g.id .. ":" .. tostring(stepIdx) then return false end -- the current step only
    local settled = GetTime() - (self.paceSince or 0) >= 5
    local fac = (UnitFactionGroup and UnitFactionGroup("player") == "Horde") and "H" or "A"
    local cont, px, py
    if SLG.MapData then cont, px, py = SLG.MapData:GetPlayerWorldPos() end
    for _, n in pairs(data.nodes) do
        local town, area = string.match(string.lower(n[1]), "^([^,]+),%s*(.+)$")
        if (n[5] == "B" or n[5] == fac) and town and string.find(town, target, 1, true) then
            if cont == n[2] and px and py then
                local dx, dy = px - n[3], py - n[4]
                if dx * dx + dy * dy <= FLY_NEAR * FLY_NEAR then return true end
            end
            -- A city's own zone text already matched above: the land around it is not the city.
            local city = target == "stormwind" or target == "ironforge" or target == "undercity"
                or target == "orgrimmar" or target == "thunder bluff" or target == "darnassus"
            if settled and not city and zone ~= "" and string.find(zone, area, 1, true) then return true end
        end
    end
    return false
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

-- Inn sub-names that GetBindLocation() can return instead of the town name
local HOME_BIND_ALIASES = {
    ["menethil"]      = { "deepwater tavern", "menethil" },
    ["goldshire"]     = { "lion's pride", "goldshire" },
    ["lakeshire"]     = { "lakeshire" },
    ["darkshire"]     = { "scarlet raven", "darkshire" },
    ["ironforge"]     = { "ironforge", "the commons", "commons" },
    ["stormwind"]     = { "stormwind", "gilded rose", "trade district" },
    ["thelsamar"]     = { "thelsamar", "stoutlager" },
    ["kharanos"]      = { "kharanos", "thunderbrew" },
    ["brill"]         = { "brill", "gallows' end" },
    ["booty bay"]     = { "booty bay", "salty sailor" },
}

local function BindMatchesTarget(bindLower, targetLower)
    if not bindLower or bindLower == "" or not targetLower or targetLower == "" then return false end
    if string.find(bindLower, targetLower, 1, true) ~= nil then return true end
    for key, aliases in pairs(HOME_BIND_ALIASES) do
        if string.find(targetLower, key, 1, true) then
            for _, alias in ipairs(aliases) do
                if string.find(bindLower, alias, 1, true) ~= nil then return true end
            end
        end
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
        -- startsQuest: the item is used up when its quest is accepted, so having the quest counts too
        local qDone = act.qid and (SLG.IsQuestCompleted(act.qid) or (act.startsQuest and SLG:IsOnQuest(act.qid)))
        local skillPassed = false
        if act.untilSkill and act.prof then
            local cur = SLG:GetProfessionSkill(act.prof)
            if cur >= act.untilSkill then skillPassed = true end
        end
        local done = qDone or skillPassed or (have >= need)
        if act.startsQuest and qDone then have = need end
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
            or (act.spellId and RIDING_SPELL_SET[act.spellId] and HasMountOrRiding and HasMountOrRiding())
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
        local bind = string.lower((GetBindLocation and GetBindLocation()) or "")
        local target = string.lower(act.location or "")
        local done = (self.boundSeen and self.boundSeen[stepIdx] and true)
            or BindMatchesTarget(bind, target)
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
        if not done and t == "fly" then done = self:AtFlightDest(target, z, stepIdx) end
        return done, act.text or ((t == "fly" and "Fly to " or "Travel to ") .. (act.dest or ""))
    elseif t == "cast" or t == "hs" then
        local done = self.castSeen[stepIdx] and true or false
        if not done and act.dest then
            local z = string.lower(GetZoneText() or "")
            local sz = string.lower(GetSubZoneText() or "")
            local d = string.lower(act.dest)
            if string.find(z, d, 1, true) or string.find(sz, d, 1, true) then done = true end
        end
        local label = act.text or (t == "hs" and "Use Hearthstone" or "Cast spell")
        if t == "hs" and not done and act.dest and GetBindLocation then
            local bindRaw = GetBindLocation() or ""
            if bindRaw ~= "" and not BindMatchesTarget(string.lower(bindRaw), string.lower(act.dest)) then
                label = label .. " |cffffcc44(bound to " .. bindRaw .. ")|r"
            end
        end
        return done, label
    elseif t == "look" then
        -- a rare or roaming mob: done once the player has looked around there, has its item, or has the quest
        local done = self.lookSeen[stepIdx] or (act.itemId and (SLG.GetItemCount(act.itemId) or 0) > 0)
            or (act.qid and (SLG:IsOnQuest(act.qid) or SLG.IsQuestCompleted(act.qid)))
        return done and true or false, act.text or "Look around here"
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
    -- needQuest: on top of the rule below, this quest (or each in the list) must be finished first
    if type(step.needQuest) == "table" then
        for _, q in ipairs(step.needQuest) do
            if not SLG.IsQuestCompleted(q) then return false end
        end
    elseif step.needQuest and not SLG.IsQuestCompleted(step.needQuest) then return false end
    -- Item-started side chains: shown only once the item has dropped (ifItem) or the quest
    -- they hang off is in the log or done (ifQuest), so a rare drop never blocks the route.
    -- ifItems = { {id, count}, ... }: all of them, in full (quests that ask for bought goods).
    if step.ifItem or step.ifItems or step.ifQuest then
        local held = false
        if step.ifQuest and (SLG:IsOnQuest(step.ifQuest) or SLG.IsQuestCompleted(step.ifQuest)) then
            held = true
        end
        if not held and step.ifItem and (SLG.GetItemCount(step.ifItem) or 0) > 0 then
            held = true
        end
        if not held and step.ifItems then
            held = true
            for _, it in ipairs(step.ifItems) do
                if (SLG.GetItemCount(it[1]) or 0) < it[2] then held = false; break end
            end
        end
        if not held then
            for _, act in ipairs(step.actions or {}) do
                if act.qid and (SLG:IsOnQuest(act.qid) or SLG.IsQuestCompleted(act.qid)) then
                    held = true
                    break
                end
            end
        end
        if not held then return false end
    end
    -- ifSkill = { 356, 1 }: a quest that needs a profession rank (skill line ID, rank), shown only with that rank
    -- (or once its quest is in the log or done), so a character without it never stalls there.
    -- The ID works in every client language; a name ("Fishing") is still read the old way.
    if step.ifSkill then
        local want, cur = step.ifSkill[1], 0
        if type(want) == "number" then
            cur = SLG.GetProfessionSkillByLine and SLG:GetProfessionSkillByLine(want) or 0
        else
            cur = SLG.GetProfessionSkill and SLG:GetProfessionSkill(want) or 0
        end
        if (cur or 0) < (step.ifSkill[2] or 1) then
            local holding = false
            for _, act in ipairs(step.actions or {}) do
                if act.qid and (SLG:IsOnQuest(act.qid) or SLG.IsQuestCompleted(act.qid)) then holding = true; break end
            end
            if not holding then return false end
        end
    end
    if step.dungeon then
        if not (SLG.IncludeDungeons and SLG:IncludeDungeons()) then
            -- Never hide a dungeon objective/turn-in if the player already accepted that quest!
            local holding = false
            for _, act in ipairs(step.actions or {}) do
                if act.qid and (act.type == "complete" or act.type == "turnin") and SLG:IsOnQuest(act.qid) then
                    holding = true
                    break
                end
            end
            if not holding then return false end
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

-- "look" steps: checked once a second, and only while one is the current step. Done after a short stay at
-- the spot (time in combat doesn't count, so there is time to kill and loot), or when the player leaves it.
local LOOK_NEAR, LOOK_AREA, LOOK_SECS = 40, 150, 45 -- yards to arrive, yards to stay, seconds
function Engine:CheckLookStep()
    local idx = self.stepIdx
    local step = self.currentGuide and self.currentGuide.steps[idx]
    local act = step and step.actions and step.actions[1]
    if not act or act.type ~= "look" or self.lookSeen[idx] then return end
    local wp = step.waypoints and step.waypoints[1]
    if not wp or (UnitOnTaxi and UnitOnTaxi("player")) or (UnitIsDeadOrGhost and UnitIsDeadOrGhost("player")) then return end
    local dist, _, sameCont = SLG.MapData:GetVectorToWaypoint(wp.zone, wp.x, wp.y)
    if not dist then return end
    if self._lookStep ~= step then self._lookStep, self._lookSecs = step, nil end
    local here = sameCont and dist <= LOOK_AREA
    if not self._lookSecs then
        if sameCont and dist <= LOOK_NEAR then self._lookSecs = 0 end
        return
    end
    if here and not (UnitAffectingCombat and UnitAffectingCombat("player")) then self._lookSecs = self._lookSecs + 1 end
    if not here or self._lookSecs >= LOOK_SECS then
        self._lookStep, self._lookSecs = nil, nil
        self.lookSeen[idx] = true
        self:ScheduleEventEvaluate()
    end
end

function Engine:WatchLookStep()
    local step = self.currentGuide and self.currentGuide.steps[self.stepIdx]
    local act = step and step.actions and step.actions[1]
    local want = act and act.type == "look" and not self.lookSeen[self.stepIdx]
    if want and not self._lookTicker and C_Timer and C_Timer.NewTicker then
        self._lookTicker = C_Timer.NewTicker(1, function() self:CheckLookStep() end)
    elseif not want and self._lookTicker then
        self._lookTicker:Cancel()
        self._lookTicker = nil
    end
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
    -- While running back as a ghost (unless this step is an intentional deathskip),
    -- point the compass arrow and walking route directly at the player's corpse!
    if UnitIsGhost and UnitIsGhost("player") then
        local isDeathSkip = false
        for aIdx, act in ipairs(step.actions or {}) do
            if act.type == "deathskip" then
                local done = self:EvalAction(act, self.stepIdx, aIdx)
                if not done then isDeathSkip = true; break end
            end
        end
        if not isDeathSkip and SLG.MapData and SLG.MapData.GetCorpseWaypoint then
            local cwp = SLG.MapData:GetCorpseWaypoint()
            if cwp then
                if SLG.Arrow then
                    SLG.Arrow:SetTarget(cwp, "Corpse Run", 1, 1, nil)
                end
                return
            end
        end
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
    local label = viaLabel or (openAct and openAct.at and openLabel) or step.target or openLabel or (step.actions and step.actions[1] and step.actions[1].text)
        or (wp and wp.zone) or ""
    local prox = self:CheckNearbyUpcomingStep()
    if SLG.Arrow then
        SLG.Arrow:SetTarget(wp, label, cIdx, cTotal, prox)
    end
end

local TRANSITION_TYPES = {
    fly = true, zone = true, hs = true, home = true, fp = true, deathskip = true,
}
local ZONE_CHANGE_TYPES = {
    fly = true, zone = true, hs = true, deathskip = true,
}

local function IsPureTransitionStep(step)
    if not step or not step.actions or #step.actions == 0 then return false end
    for _, act in ipairs(step.actions) do
        if not TRANSITION_TYPES[act.type] then return false end
    end
    return true
end

local function IsZoneChangeStep(step)
    if not step or not step.actions or #step.actions == 0 then return false end
    for _, act in ipairs(step.actions) do
        if ZONE_CHANGE_TYPES[act.type] then return true end
    end
    return false
end

-- Auto-skip stale travel/bind/FP steps (e.g. joining a chapter mid-level on an existing toon)
-- ONLY when every concrete step in the upcoming zone-visit block is already genuinely complete.
-- Never skips chapter-ending travel steps (requires at least one concrete step ahead).
function Engine:IsStaleTransitionStep(guide, idx)
    local step = guide and guide.steps and guide.steps[idx]
    if not IsPureTransitionStep(step) then return false end
    local foundConcrete = false
    for j = idx + 1, #guide.steps do
        local nxt = guide.steps[j]
        if nxt and not nxt.stickyUntil and self:IsStepEligible(nxt) then
            if IsPureTransitionStep(nxt) then
                if foundConcrete and IsZoneChangeStep(nxt) then break end
            elseif nxt.actions and #nxt.actions > 0 then
                foundConcrete = true
                if not self:IsStepReallyComplete(guide, j) then
                    return false
                end
            end
        end
    end
    return foundConcrete
end

function Engine:Evaluate(autoAdvance)
    local g = self.currentGuide
    if not g or #g.steps == 0 then return end

    -- Skip over sticky-only steps automatically (they render in the Sticky Panel!)
    -- and auto-advance completed steps (plus stale travel steps whose upcoming block is already done)!
    if autoAdvance then
        local guard = 0
        local maxGuard = #g.steps + 10
        while self.stepIdx <= #g.steps and guard < maxGuard do
            guard = guard + 1
            local st = g.steps[self.stepIdx]
            if st.stickyUntil then
                self.stepIdx = self.stepIdx + 1
            elseif self:IsStepComplete(g, self.stepIdx) or self:IsStaleTransitionStep(g, self.stepIdx) then
                self.stepIdx = self.stepIdx + 1
            else
                break
            end
        end
        if self.stepIdx > #g.steps then
            -- An upgrade run that's done goes back to the chapter it came from
            if g.pack == "upgrade" and SLG.UpgradeRun then
                SLG.UpgradeRun.Stop(true)
                return
            end
            -- Chapter complete! Auto-chain if #next is defined
            local nextName = SLG:NextGuideName(g)
            if nextName and SLG.GuidesByName[nextName] then
                SLG:Print("Chapter complete! Advancing to |cff00ff00" .. nextName .. "|r")
                self:LoadGuide(nextName, false)
                return
            else
                self.stepIdx = #g.steps
            end
        end
        SLG_CharDB.stepByGuide[g.id] = self.stepIdx
    end

    self:ComputeStickies()
    self:WatchLookStep()
    self:RefreshDynamicWaypoint()
    if SLG.Pins then
        local ghostTag = (UnitIsGhost and UnitIsGhost("player")) and ":G" or ""
        local pinKey = g.id .. ":" .. tostring(self.stepIdx) .. ":" .. tostring(self._openActIdx or 0) .. ghostTag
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
    elseif g.pack == "upgrade" and SLG.UpgradeRun then
        SLG.UpgradeRun.Stop(true)
        return
    elseif SLG:NextGuideName(g) and SLG.GuidesByName[SLG:NextGuideName(g)] then
        self:LoadGuide(SLG:NextGuideName(g), false)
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
    if loc.trainerKey and SLG.Professions then SLG.Professions.trainerPick[loc.trainerKey] = loc.npc .. ":" .. loc.zone end
    if loc.note1 and st.notes then st.notes[1] = loc.note1 end    -- the HUD names the trainer you picked
    if loc.route then
        st.waypoints = loc.route
        if SLG_CharDB.visitedCamps and SLG_CharDB.visitedCamps[g.id] then
            SLG_CharDB.visitedCamps[g.id][stepIdx] = nil
        end
    else
        st.waypoints = { { zone = loc.zone, x = loc.x, y = loc.y, radius = loc.radius } }
    end
    st._selectedLocKey = loc.key or ((loc.npc or "farm") .. ":" .. loc.zone)
    self._lastPinKey = nil
    self:RefreshDynamicWaypoint()
    if SLG.Pins then
        SLG.Pins:Rebuild()
        SLG.Pins:SetGameWaypoint(st.waypoints[1], true)
    end
    if SLG.UI then SLG.UI:Refresh() end
    if loc.route then
        SLG:Print(string.format("Pool route: |cff00ccff%d pools|r in %s.", #loc.route, loc.zone))
        return
    end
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
    elseif event == "QUEST_TURNED_IN" then
        local qid = tonumber(arg1)
        if qid then
            SLG.sessionCompleted = SLG.sessionCompleted or {}
            SLG.sessionCompleted[qid] = true
        end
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
    elseif event == "HEARTHSTONE_BOUND" then
        local g = self.currentGuide
        if g and g.steps then
            local bindLow = string.lower((GetBindLocation and GetBindLocation()) or "")
            local curZone = string.lower((GetRealZoneText and GetRealZoneText()) or (GetZoneText and GetZoneText()) or "")
            local idx, seen = self.stepIdx or 1, 0
            for i = idx, #g.steps do
                local st = g.steps[i]
                if self:IsStepEligible(st) then
                    seen = seen + 1
                    if st.actions then
                        local wpZone = st.waypoints and st.waypoints[1] and string.lower(st.waypoints[1].zone or "") or ""
                        for _, act in ipairs(st.actions) do
                            if act.type == "home" then
                                local locLow = string.lower(act.location or "")
                                if BindMatchesTarget(bindLow, locLow)
                                    or (wpZone ~= "" and curZone ~= "" and wpZone == curZone) then
                                    self.boundSeen[i] = true
                                end
                            end
                        end
                    end
                    if seen >= 3 then break end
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
    elseif (event == "LEARNED_SPELL_IN_TAB" or event == "SPELLS_CHANGED")
        and self.currentGuide and self.currentGuide.isDynamicProf and SLG.Professions
        and SLG.Professions.RecipeSignature
        and SLG.Professions:RecipeSignature(self.currentGuide) ~= self.currentGuide._recipeSig then
        -- a vendor recipe was just learned: drop its buy step and re-rank the bracket
        SLG.Professions:RefreshAll(false)
        return
    elseif event == "SKILL_LINES_CHANGED" or event == "CHAT_MSG_SKILL" then
        if self.currentGuide and self.currentGuide.isDynamicProf and SLG.Professions then
            local liveSkill = SLG:GetProfessionSkill(self.currentGuide.profName)
            if liveSkill ~= self.currentGuide._compiledSkill then
                SLG.Professions:RefreshAll(false)
                return
            end
        end
        self._lastPinKey = nil    -- ifSkill steps may have just opened: redraw the next-step pins
        if SLG.UI and SLG.UI.menu and SLG.UI.menu:IsShown() and SLG:GetActivePack() == "professions" then
            SLG.UI:RebuildChapterList()
        end
    elseif event == "PLAYER_CONTROL_GAINED" then
        -- Landed from a flight; the game can still report "on taxi" for a moment
        if C_Timer and C_Timer.After then C_Timer.After(0.5, function() self:ScheduleEventEvaluate() end) end
        return
    elseif event == "ZONE_CHANGED_NEW_AREA" then
        if self.currentGuide and self.currentGuide.isDynamicProf and SLG.Professions and SLG.MapData then
            local _, _, _, pMapID = SLG.MapData:GetPlayerWorldPos()
            if pMapID and pMapID ~= self.currentGuide._compiledMapId then
                SLG.Professions:RefreshAll(false)
                return
            end
        elseif SLG.Professions and SLG.Professions:PointTrainers(self.currentGuide) then
            self._lastPinKey = nil
        end
        if SLG.UI and SLG.UI.Refresh then SLG.UI:Refresh() end -- weapon master tip follows the city you are in
    elseif event == "PLAYER_EQUIPMENT_CHANGED" or event == "UNIT_MAXPOWER" or event == "UNIT_MAXHEALTH"
        or event == "CHARACTER_POINTS_CHANGED" or event == "PLAYER_TALENT_UPDATE" or event == "TRAIT_CONFIG_UPDATED" then
        if (event == "UNIT_MAXPOWER" or event == "UNIT_MAXHEALTH") and arg1 and arg1 ~= "player" then
            return
        end
        local g = self.currentGuide
        local step = g and g.steps and g.steps[self.stepIdx]
        if not (step and (step.mobMinLvl or step.aoeCheck)) then
            return
        end
        if SLG.UI and SLG.UI.Refresh then
            SLG.UI:Refresh()
        end
        return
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

-- ============================================================================
-- AoE Mage Camp Readiness Check (Level, Mana, HP, Gear Slots, Frost SP & Kit)
-- ============================================================================
local function FmtComma(n)
    n = math.floor((tonumber(n) or 0) + 0.5)
    local s = tostring(n)
    local k
    while true do
        s, k = string.gsub(s, "^(-?%d+)(%d%d%d)", "%1,%2")
        if k == 0 then break end
    end
    return s
end

local function NormName(s)
    if type(s) ~= "string" then return "" end
    return (string.gsub(string.lower(s), "%s+", ""))
end

-- Safe talent rank reader: supports WoW Forever C_Traits tree AND Classic Era GetTalentInfo.
-- Returns integer rank (0..N), or nil if the talent API isn't readable yet.
function SLG:GetTalentRank(talentName)
    if not talentName or talentName == "" then return nil end
    local want = NormName(talentName)

    -- 1. WoW Forever Trait Tree (C_Traits)
    if C_Traits and C_Traits.GetConfigInfo and C_Traits.GetTreeNodes and C_Traits.GetNodeInfo then
        local configID
        local spec = C_SpecializationInfo
        if spec and spec.GetActiveSpecGroup and spec.GetCombatConfigIDForSpecGroup then
            local okG, grp = pcall(spec.GetActiveSpecGroup)
            if okG and grp then
                local okC, cid = pcall(spec.GetCombatConfigIDForSpecGroup, grp)
                if okC and cid then configID = cid end
            end
        end
        if not configID and C_ClassTalents and C_ClassTalents.GetActiveConfigID then
            local okC, cid = pcall(C_ClassTalents.GetActiveConfigID)
            if okC and cid then configID = cid end
        end
        if configID then
            local okInfo, info = pcall(C_Traits.GetConfigInfo, configID)
            local treeID = okInfo and info and info.treeIDs and info.treeIDs[1]
            if treeID then
                local okN, nodes = pcall(C_Traits.GetTreeNodes, treeID)
                if okN and type(nodes) == "table" and #nodes > 0 then
                    local scanned = false
                    for _, nodeID in ipairs(nodes) do
                        local okI, node = pcall(C_Traits.GetNodeInfo, configID, nodeID)
                        if okI and type(node) == "table" and node.ID and node.ID ~= 0 then
                            local entryID = (node.activeEntry and node.activeEntry.entryID) or (node.entryIDs and node.entryIDs[1])
                            if entryID then
                                local okE, entry = pcall(C_Traits.GetEntryInfo, configID, entryID)
                                local defID = okE and entry and entry.definitionID
                                if defID then
                                    local okD, def = pcall(C_Traits.GetDefinitionInfo, defID)
                                    if okD and def then
                                        local n = def.overrideName
                                        if (not n or n == "") and def.spellID and SLG.GetSpellInfo then
                                            n = SLG.GetSpellInfo(def.spellID)
                                        end
                                        if n and n ~= "" then
                                            scanned = true
                                            if NormName(n) == want then
                                                return tonumber(node.activeRank) or tonumber(node.ranksPurchased) or 0
                                            end
                                        end
                                    end
                                end
                            end
                        end
                    end
                    if scanned then return 0 end
                end
            end
        end
    end

    -- 2. Classic Era / TBC GetTalentInfo(tab, i) fallback
    if GetNumTalentTabs and GetNumTalents and GetTalentInfo then
        local okTabs, numTabs = pcall(GetNumTalentTabs)
        if okTabs and type(numTabs) == "number" and numTabs > 0 then
            local scanned = false
            for tab = 1, numTabs do
                local okCnt, numTal = pcall(GetNumTalents, tab)
                if okCnt and type(numTal) == "number" then
                    for i = 1, numTal do
                        local okT, n, _, _, _, rank = pcall(GetTalentInfo, tab, i)
                        if okT and type(n) == "string" and n ~= "" then
                            scanned = true
                            if NormName(n) == want then
                                return tonumber(rank) or 0
                            end
                        end
                    end
                end
            end
            if scanned then return 0 end
        end
    end

    return nil
end

local function AnySpellKnown(ids)
    for _, id in ipairs(ids) do
        if SLG.IsSpellKnown(id) then return true end
    end
    return false
end

local RIDING_SPELLS = { 33388, 33391, 6743, 824, 825, 826, 828, 10907, 18995, 10861, 10906, 10908, 18996 }
local BLIZZARD_SPELLS = { 10, 6141, 8427, 10185, 10186, 10187 }
local COC_SPELLS = { 120, 8492, 10159, 10160, 10161 }
local ICE_BARRIER_SPELLS = { 11426, 13031, 13032, 13033 }

-- This character knows riding (not just a mount in the account's collection).
function SLG:KnowsRiding()
    local r = self.GetProfessionSkill and self:GetProfessionSkill("Riding")
    return (r and r >= 75) or AnySpellKnown(RIDING_SPELLS)
end

HasMountOrRiding = function()
    if SLG.GetProfessionSkill then
        local r = SLG:GetProfessionSkill("Riding")
        if r and r >= 75 then return true end
    end
    if AnySpellKnown(RIDING_SPELLS) then return true end
    if C_MountJournal and C_MountJournal.GetMountIDs and C_MountJournal.GetMountInfoByID then
        local ok, ids = pcall(C_MountJournal.GetMountIDs)
        if ok and type(ids) == "table" then
            for _, mid in ipairs(ids) do
                local okI, _, _, _, _, _, _, _, _, _, _, isCollected = pcall(C_MountJournal.GetMountInfoByID, mid)
                if okI and isCollected then return true end
            end
        end
    end
    if GetNumCompanions then
        local ok, n = pcall(GetNumCompanions, "MOUNT")
        if ok and type(n) == "number" and n > 0 then return true end
    end
    return false
end

-- Calibrated AoE Mage Mana & Health baselines by camp top mob level (mobMaxLvl).
-- Covers a full Blizzard pull cycle: Frost Nova + Blink + 3-4 Blizzards + 2nd Nova / CoC / Ice Barrier.
-- Health is what the camp's normal pull needs to be safe (3 mobs to L25, 4 to L32, 5 after).
local function AoETargetsForLevel(campLvl, wantBlizz)
    if not wantBlizz or campLvl <= 20 then return 1050, 550
    elseif campLvl <= 22 then return 1600, 900
    elseif campLvl <= 25 then return 1900, 1000
    elseif campLvl <= 28 then return 2100, 1100
    elseif campLvl <= 32 then return 2450, 1250
    elseif campLvl <= 35 then return 2750, 1700
    elseif campLvl <= 38 then return 3150, 1800
    elseif campLvl <= 42 then return 3550, 1850
    elseif campLvl <= 46 then return 3900, 2000
    elseif campLvl <= 51 then return 4300, 2150
    else return 4800, 2450 end
end

local AOE_GEAR_SLOTS = {
    { id = 5,  name = "Chest",     minLvl = 1  },
    { id = 7,  name = "Legs",      minLvl = 1  },
    { id = 8,  name = "Feet",      minLvl = 1  },
    { id = 10, name = "Hands",     minLvl = 1  },
    { id = 6,  name = "Waist",     minLvl = 1  },
    { id = 9,  name = "Wrist",     minLvl = 1  },
    { id = 15, name = "Back",      minLvl = 10 },
    { id = 16, name = "Weapon",    minLvl = 1  },
    { id = 18, name = "Wand",      minLvl = 14 },
    { id = 3,  name = "Shoulders", minLvl = 20 },
    { id = 1,  name = "Head",      minLvl = 24 },
    { id = 11, name = "Ring 1",    minLvl = 24 },
    { id = 12, name = "Ring 2",    minLvl = 26 },
    { id = 2,  name = "Neck",      minLvl = 26 },
    { id = 13, name = "Trinket 1", minLvl = 38 },
    { id = 14, name = "Trinket 2", minLvl = 42 },
}

local SEV_RANK = { green = 1, yellow = 2, red = 3 }
local function BumpSev(cur, nxt)
    return (SEV_RANK[nxt] or 1) > (SEV_RANK[cur] or 1) and nxt or cur
end

function SLG:EvaluateAoEReadiness(step, guide)
    if not step or (not step.mobMinLvl and not step.aoeCheck) then return nil end

    local plvl = (UnitLevel and UnitLevel("player")) or 1
    local mobLo = step.mobMinLvl or plvl
    local mobHi = step.mobMaxLvl or mobLo
    local isAoEGuide = (guide and guide.group == "Sharpie's Forever AoE Mage") or (step.aoeCheck == true)

    -- Non-AoE chapters: keep clean level-only resist alert when under-leveled
    if not isAoEGuide then
        if plvl + 2 < mobLo then
            return {
                severity = "red",
                isAoE = false,
                header = string.format("UNDER-LEVELED (L%d vs L%d-%d mobs)", plvl, mobLo, mobHi),
                detail = "Spells & attacks will be heavily resisted here. Grind the current camp first.",
                rows = {
                    { label = "Level", value = string.format("L%d (Camp: L%d-%d)", plvl, mobLo, mobHi), sev = "red" },
                },
            }
        end
        return nil
    end

    local sev = "green"
    local issues = {}
    local rows = {}
    local classFile = nil
    if UnitClass then
        local _, cf = UnitClass("player")
        classFile = cf
    end
    local isMage = (classFile == nil or classFile == "MAGE")

    -- 1. Level check
    local lvlSev = "green"
    if plvl + 2 < mobLo then
        lvlSev = "red"
        table.insert(issues, string.format("L%d vs L%d-%d mobs (high resists!)", plvl, mobLo, mobHi))
    elseif plvl < mobLo then
        lvlSev = "yellow"
        table.insert(issues, string.format("L%d vs L%d-%d mobs", plvl, mobLo, mobHi))
    end
    sev = BumpSev(sev, lvlSev)
    table.insert(rows, {
        label = "Level",
        value = string.format("L%d (Camp: L%d-%d)", plvl, mobLo, mobHi),
        sev = lvlSev,
    })

    -- 2. Max Mana & Max Health checks (gear stat check calibrated to camp top mob level)
    local campLvl = mobHi
    local wantBlizz = isMage and (campLvl >= 22) and (step.aoeBlizzard ~= false)
    local defMana, defHP = AoETargetsForLevel(campLvl, wantBlizz)
    local targetMana = step.aoeMana or defMana
    local targetHP = step.aoeHP or defHP
    local safeNum = SLG.SafeNumber or function(v) return type(v) == "number" and v or nil end
    local cache = self._lastAoEStats
    if not cache then cache = {}; self._lastAoEStats = cache end

    local rawMana = (UnitPowerMax and safeNum(UnitPowerMax("player", 0))) or (UnitManaMax and safeNum(UnitManaMax("player")))
    if rawMana and rawMana > 0 then cache.maxMana = rawMana end
    local maxMana = rawMana or cache.maxMana or 0

    local rawHP = UnitHealthMax and safeNum(UnitHealthMax("player"))
    if rawHP and rawHP > 0 then cache.maxHP = rawHP end
    local maxHP = rawHP or cache.maxHP or 0

    local manaSev = "green"
    if isMage and maxMana > 0 then
        if maxMana < targetMana * 0.78 then
            manaSev = "red"
            table.insert(issues, string.format("Mana %s/%s (will OOM!)", FmtComma(maxMana), FmtComma(targetMana)))
        elseif maxMana < targetMana then
            manaSev = "yellow"
            table.insert(issues, string.format("Mana %s/%s (tight)", FmtComma(maxMana), FmtComma(targetMana)))
        end
        sev = BumpSev(sev, manaSev)
        table.insert(rows, {
            label = "Max Mana",
            value = string.format("%s / %s for full AoE", FmtComma(maxMana), FmtComma(targetMana)),
            sev = manaSev,
        })
    end

    local hpSev = "green"
    if maxHP > 0 then
        if maxHP < targetHP * 0.76 then
            hpSev = "red"
            table.insert(issues, string.format("HP %s/%s (squishy!)", FmtComma(maxHP), FmtComma(targetHP)))
        elseif maxHP < targetHP then
            hpSev = "yellow"
            table.insert(issues, string.format("HP %s/%s", FmtComma(maxHP), FmtComma(targetHP)))
        end
        sev = BumpSev(sev, hpSev)
        table.insert(rows, {
            label = "Max Health",
            value = string.format("%s / %s target", FmtComma(maxHP), FmtComma(targetHP)),
            sev = hpSev,
        })
    end

    -- 3. Frost Spell Power + Equipped Gear Slot audit
    local frostSP = cache.frostSP or 0
    if isMage and GetSpellBonusDamage then
        local okSP, rawSP = pcall(GetSpellBonusDamage, 5) -- 5 = Frost school
        local sp = okSP and safeNum(rawSP) or nil
        if sp then
            frostSP = sp > 0 and math.floor(sp + 0.5) or 0
            cache.frostSP = frostSP
        end
    end
    if isMage and frostSP > 0 then
        table.insert(rows, { label = "Frost Spell Power", value = "+" .. tostring(frostSP), sev = "green" })
    elseif isMage and mobLo >= 22 then
        table.insert(rows, { label = "Frost Spell Power", value = "+0 (Icicle Rod / Frost greens help!)", sev = "yellow" })
    end

    local emptySlots, weakSlots = {}, {}
    if GetInventoryItemLink and SLG.GetItemInfo then
        local mhLink = GetInventoryItemLink("player", 16)
        local mhIs2H = false
        if mhLink then
            local _, _, _, _, _, _, _, _, equipLoc = SLG.GetItemInfo(mhLink)
            if equipLoc == "INVTYPE_2HWEAPON" then mhIs2H = true end
        end
        local slotsToCheck = {}
        for _, s in ipairs(AOE_GEAR_SLOTS) do
            if mobLo >= s.minLvl then
                table.insert(slotsToCheck, s)
            end
        end
        if mhLink and not mhIs2H and mobLo >= 18 then
            table.insert(slotsToCheck, { id = 17, name = "Off-Hand", minLvl = 18 })
        end

        for _, s in ipairs(slotsToCheck) do
            local link = GetInventoryItemLink("player", s.id)
            if not link then
                table.insert(emptySlots, s.name)
            else
                local _, _, quality, itemLevel = SLG.GetItemInfo(link)
                if quality then
                    if quality <= 1 and mobLo >= 20 then
                        table.insert(weakSlots, s.name .. " (White)")
                    elseif itemLevel and itemLevel > 0 then
                        local maxGap = (quality >= 3) and 20 or 14
                        if itemLevel + maxGap < mobLo then
                            table.insert(weakSlots, string.format("%s (iLvl %d)", s.name, itemLevel))
                        end
                    end
                end
            end
        end
    end

    local totalWeak = #emptySlots + #weakSlots
    local gearSev = "green"
    if #emptySlots >= 2 or totalWeak >= 4 then
        gearSev = "red"
    elseif #emptySlots >= 1 or #weakSlots >= 2 then
        gearSev = "yellow"
    end
    sev = BumpSev(sev, gearSev)

    local slotSummaryNames = {}
    for i = 1, math.min(2, #emptySlots) do
        table.insert(slotSummaryNames, emptySlots[i] .. " empty")
    end
    for i = 1, math.min(2 - #slotSummaryNames, #weakSlots) do
        local short = string.match(weakSlots[i], "^([^%(]+)") or weakSlots[i]
        table.insert(slotSummaryNames, (string.gsub(short, "%s+$", "")))
    end
    if gearSev ~= "green" then
        local label = (totalWeak == 1) and "1 weak/empty slot" or (tostring(totalWeak) .. " weak/empty slots")
        if #slotSummaryNames > 0 then
            label = label .. " (" .. table.concat(slotSummaryNames, ", ") .. ")"
        end
        table.insert(issues, label)
        local detailParts = {}
        for _, n in ipairs(emptySlots) do table.insert(detailParts, n .. " (Empty)") end
        for _, n in ipairs(weakSlots) do table.insert(detailParts, n) end
        table.insert(rows, { label = "Gear Slots", value = table.concat(detailParts, ", "), sev = gearSev })
    else
        table.insert(rows, { label = "Gear Slots", value = "Equipped gear looks solid", sev = "green" })
    end

    -- 4. Mage AoE Kit & Talent Checks
    local impBlizzRank = nil
    if isMage then
        if wantBlizz then
            local hasBlizz = AnySpellKnown(BLIZZARD_SPELLS)
            if not hasBlizz then
                sev = BumpSev(sev, "red")
                table.insert(issues, "Train Blizzard!")
                table.insert(rows, { label = "Blizzard", value = "Not learned (visit Mage trainer!)", sev = "red" })
            else
                table.insert(rows, { label = "Blizzard", value = "Learned", sev = "green" })
            end

            impBlizzRank = self:GetTalentRank("Improved Blizzard")
            if impBlizzRank ~= nil then
                local needRank = 3
                local ibSev = "green"
                if impBlizzRank == 0 then
                    ibSev = "red"
                    table.insert(issues, "Imp. Blizzard 0/3!")
                elseif impBlizzRank < needRank then
                    ibSev = "yellow"
                    table.insert(issues, string.format("Imp. Blizzard %d/3", impBlizzRank))
                end
                sev = BumpSev(sev, ibSev)
                table.insert(rows, {
                    label = "Improved Blizzard",
                    value = string.format("%d/3 (need 3/3 for full pulls)", impBlizzRank),
                    sev = ibSev,
                })
            elseif plvl < 22 then
                -- Even if talent API isn't loaded yet, L21 cannot have 3/3 Imp. Blizzard
                sev = BumpSev(sev, "yellow")
                table.insert(issues, "L21 (<3/3 Imp. Blizzard)")
                table.insert(rows, {
                    label = "Improved Blizzard",
                    value = "Full 3/3 unlocks at Level 22",
                    sev = "yellow",
                })
            end
        end

        if campLvl >= 27 then
            local hasCoC = AnySpellKnown(COC_SPELLS)
            if not hasCoC then
                sev = BumpSev(sev, "yellow")
                table.insert(issues, "Train Cone of Cold")
                table.insert(rows, { label = "Cone of Cold", value = "Not learned (L26 Mage trainer)", sev = "yellow" })
            else
                table.insert(rows, { label = "Cone of Cold", value = "Learned", sev = "green" })
            end
        end

        if step.aoeIceBarrier or campLvl >= 42 then
            local hasIB = AnySpellKnown(ICE_BARRIER_SPELLS)
            if not hasIB then
                local ibs = step.aoeIceBarrier and "red" or "yellow"
                sev = BumpSev(sev, ibs)
                table.insert(issues, step.aoeIceBarrier and "Need Ice Barrier!" or "No Ice Barrier")
                table.insert(rows, { label = "Ice Barrier", value = "Not learned (L40 Frost talent)", sev = ibs })
            else
                table.insert(rows, { label = "Ice Barrier", value = "Learned", sev = "green" })
            end
        end
    end

    -- 5. Mount check for L40+ mount-gather camps
    if step.aoeMount then
        local hasMount = HasMountOrRiding()
        if not hasMount then
            local mSev = step.aoeMountHard and "red" or "yellow"
            sev = BumpSev(sev, mSev)
            table.insert(issues, step.aoeMountHard and "Need Mount!" or "No Mount")
            table.insert(rows, { label = "Mount", value = step.aoeMountHard and "Required for mount-run pulls!" or "Not detected (gather on foot)", sev = mSev })
        else
            table.insert(rows, { label = "Mount", value = "Ready", sev = "green" })
        end
    end

    -- 6. Build compact display text + tailored upgrade advice
    local hasSGJ = (_G.MSC and _G.MSC.ToggleMainMenu) and true or false
    local header, detail, tip
    if sev == "green" then
        local parts = { string.format("L%d", plvl) }
        if isMage and maxMana > 0 then table.insert(parts, FmtComma(maxMana) .. " Mana") end
        if maxHP > 0 then table.insert(parts, FmtComma(maxHP) .. " HP") end
        if frostSP > 0 then table.insert(parts, "+" .. tostring(frostSP) .. " Frost SP") end
        if impBlizzRank and impBlizzRank >= 2 then table.insert(parts, string.format("Imp. Blizz %d/3", impBlizzRank)) end
        header = "AoE READY"
        detail = table.concat(parts, " · ")
    elseif sev == "yellow" then
        header = "AoE CHECK — TIGHT (small pulls)"
        detail = table.concat(issues, " · ")
        if lvlSev ~= "green" then
            tip = string.format("Keep pulls to 2-3 mobs until L%d.", mobLo)
        elseif manaSev ~= "green" or gearSev ~= "green" then
            tip = hasSGJ
                and "Walk back after Nova (skip Blink), craft Tailoring greens, or click to check Gear Judge."
                or "Walk back after Nova (skip Blink) & grab Int/Sta Eagle greens or Tailoring upgrades."
        else
            tip = "Keep pulls small until you train the missing AoE spell/talent."
        end
    else
        header = "AoE CHECK — NOT READY"
        detail = table.concat(issues, " · ")
        if lvlSev == "red" then
            tip = string.format("Grind an earlier camp first — L%d-%d mobs will resist your AoE.", mobLo, mobHi)
        elseif step.aoeMountHard and not HasMountOrRiding() then
            tip = "Get your 60% Mount + Ice Barrier before attempting this solo farm."
        else
            tip = hasSGJ
                and "Pull 2-3 mobs single-target first or click here to find upgrades in Gear Judge."
                or "Pull 2-3 mobs single-target & upgrade weak Int/Sta gear before big AoE pulls."
        end
    end

    return {
        severity = sev,
        isAoE = true,
        header = header,
        detail = detail,
        tip = tip,
        rows = rows,
        canOpenSGJ = hasSGJ,
    }
end
