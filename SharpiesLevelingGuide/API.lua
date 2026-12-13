-- ============================================================================
-- Sharpie's Leveling Guide — API.lua
-- A small read-only interface for other addons (the SGJ XP bar uses it when both are loaded).
-- Nothing here changes the guide. Every call is safe before the guide has a chapter loaded.
-- Copyright (c) 2026 SuperSharpie. All Rights Reserved.
-- ============================================================================

local _, SLG = ...
local API = {}
_G.SharpiesLevelingGuideAPI = API

local function Guide()
    local E = SLG.Engine
    local g = E and E.currentGuide
    if g and g.steps and #g.steps > 0 then return E, g end
end

function API.IsReady()
    return Guide() ~= nil
end

-- Quest IDs the next `maxSteps` steps hand in (from the current step on, not yet handed in), in order.
function API.GetUpcomingTurnins(maxSteps)
    local E, g = Guide()
    local out = {}
    if not E then return out end
    local last = math.min(#g.steps, E.stepIdx + (maxSteps or 10) - 1)
    local seen = {}
    for i = E.stepIdx, last do
        local st = g.steps[i]
        if st and E.IsStepEligible and not E:IsStepEligible(st) then st = nil end -- other class/race steps
        for _, act in ipairs(st and st.actions or {}) do
            if act.type == "turnin" and act.qid and not seen[act.qid] and not SLG.IsQuestCompleted(act.qid) then
                seen[act.qid] = true
                out[#out + 1] = act.qid
            end
        end
    end
    return out
end

-- The guide's next XP check ("reach level 12 before moving on") still ahead in this chapter:
-- { level = 12, xp = 0, stepsAway = 3, text = "Reach Level 12" } or nil
function API.GetXPGoal()
    local E, g = Guide()
    if not E then return nil end
    for i = E.stepIdx, #g.steps do
        local st = g.steps[i]
        for _, act in ipairs(st and st.actions or {}) do
            if act.type == "xp" then
                local done = E:EvalAction(act, i)
                if not done then
                    return { level = act.level or 1, xp = act.xp or 0, stepsAway = i - E.stepIdx,
                        text = act.text or ("Reach Level " .. tostring(act.level or 1)) }
                end
            end
        end
    end
    return nil
end

-- Where you are in the chapter: { name, step, steps, stepsLeft, turninsLeft, secondsPerStep (nil until measured) }
function API.GetChapterProgress()
    local E, g = Guide()
    if not E then return nil end
    local turnins = 0
    for i = E.stepIdx, #g.steps do
        local st = g.steps[i]
        if E.IsStepEligible and not E:IsStepEligible(st) then st = nil end -- other class/race steps
        for _, act in ipairs(st and st.actions or {}) do
            if act.type == "turnin" and act.qid and not SLG.IsQuestCompleted(act.qid) then turnins = turnins + 1 end
        end
    end
    return {
        name = g.name,
        step = E.stepIdx,
        steps = #g.steps,
        stepsLeft = math.max(0, #g.steps - E.stepIdx + 1),
        turninsLeft = turnins,
        secondsPerStep = E.GetStepPace and E:GetStepPace() or nil,
    }
end

-- Start an upgrade run: the guide walks the reward quest's chain (earliest quest still needed first), then
-- returns to the chapter it left. itemName / itemID only label it. Returns true, or false and a reason.
function API.StartUpgradeRun(questID, itemName, itemID)
    if not SLG.StartUpgradeRunFromAPI then return false, "not ready" end
    return SLG.StartUpgradeRunFromAPI(questID, itemName, itemID)
end

-- The running upgrade run's reward quest ID, or nil.
function API.GetUpgradeRun()
    local spec = SLG_CharDB and SLG_CharDB.upgradeRun
    return spec and spec.qid or nil
end

-- Tell the XP bar (or anyone listening) that the guide moved on
function SLG.NotifyGuideChanged()
    local f = _G.SGJ_XP_OnGuideChanged
    if type(f) == "function" then pcall(f) end
end
