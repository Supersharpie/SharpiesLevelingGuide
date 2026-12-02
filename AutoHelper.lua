-- ============================================================================
-- Sharpie's Leveling Guide — AutoHelper.lua
-- Guide-aware auto accept/turnin, SGJ gear-upgrade reward picker,
-- exact-spell auto-trainer (0 wasted silver!), auto-fly & auto-bind!
-- Hold SHIFT while talking to any NPC to bypass automation.
-- Copyright (c) 2026 SuperSharpie. All Rights Reserved.
-- ============================================================================

local _, SLG = ...
local AutoHelper = {}
SLG.AutoHelper = AutoHelper

-- Collect all quest IDs relevant to the active step + active stickies + next 2 steps
local function GetRelevantQuests()
    local accepts, turnins, spells = {}, {}, {}
    local g = SLG.Engine and SLG.Engine.currentGuide
    if not g then return accepts, turnins, spells end

    local function scan(step)
        if not step or not step.actions then return end
        for _, act in ipairs(step.actions) do
            if act.type == "accept" and act.qid then accepts[act.qid] = true end
            if act.type == "turnin" and act.qid then turnins[act.qid] = true end
            if act.type == "train" and act.spellId then spells[act.spellId] = true end
        end
    end

    local idx = SLG.Engine.stepIdx or 1
    for i = idx, math.min(#g.steps, idx + 2) do scan(g.steps[i]) end
    for _, st in ipairs(SLG.Engine.activeStickies or {}) do scan(st.step) end
    return accepts, turnins, spells
end

-- Score quest reward choices using Sharpie's Gear Judge Public API!
local function PickBestRewardChoice()
    local num = GetNumQuestChoices and GetNumQuestChoices() or 0
    if num <= 1 then return num == 1 and 1 or nil, nil end

    local sgj = _G.SharpiesGearJudgeAPI
    local bestIdx, bestPct = nil, -999999
    if sgj and sgj.IsReady and sgj.IsReady() then
        for i = 1, num do
            local link = GetQuestItemLink and GetQuestItemLink("choice", i)
            if link then
                local res = sgj.ScoreItem(link)
                if res and res.upgradePct and res.upgradePct > bestPct then
                    bestPct = res.upgradePct
                    bestIdx = i
                end
            end
        end
    end

    if bestIdx and bestPct > 0 then
        return bestIdx, string.format("+%.1f%% SGJ", bestPct)
    end
    -- Fallback: highest vendor sell price if no upgrade
    local maxPrice, priceIdx = -1, nil
    for i = 1, num do
        local link = GetQuestItemLink and GetQuestItemLink("choice", i)
        if link and SLG.GetItemInfo then
            local sell = select(11, SLG.GetItemInfo(link)) or 0
            if sell > maxPrice then maxPrice = sell; priceIdx = i end
        end
    end
    return priceIdx, nil
end

local function HighlightQuestRewardButtons()
    local num = GetNumQuestChoices and GetNumQuestChoices() or 0
    if num <= 1 then return end
    local bestIdx, badge = PickBestRewardChoice()
    for i = 1, num do
        local btn = _G["QuestInfoRewardsFrameQuestInfoItem" .. i]
        if btn then
            if not btn.slgBadge then
                local fs = btn:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
                fs:SetPoint("TOP", btn, "TOP", 0, 12)
                btn.slgBadge = fs
            end
            if i == bestIdx and badge then
                btn.slgBadge:SetText("|cff00ff66" .. badge .. "|r")
                btn.slgBadge:Show()
            else
                btn.slgBadge:Hide()
            end
        end
    end
end

function AutoHelper:Init()
    local f = CreateFrame("Frame")
    local events = {
        "GOSSIP_SHOW", "QUEST_GREETING", "QUEST_DETAIL",
        "QUEST_PROGRESS", "QUEST_COMPLETE",
        "TRAINER_SHOW", "TAXIMAP_OPENED", "CONFIRM_BINDER",
    }
    for _, ev in ipairs(events) do
        pcall(f.RegisterEvent, f, ev)
    end
    f:SetScript("OnEvent", function(_, event)
        self:OnEvent(event)
    end)
    self.frame = f
end

function AutoHelper:OnEvent(event)
    if IsShiftKeyDown and IsShiftKeyDown() then return end

    local accepts, turnins, trainSpells = GetRelevantQuests()

    if event == "GOSSIP_SHOW" then
        -- Auto-pick active/available quests in our guide!
        if C_GossipInfo and C_GossipInfo.GetActiveQuests then
            if SLG_DB.autoTurnIn then
                for _, q in ipairs(C_GossipInfo.GetActiveQuests() or {}) do
                    if q.isComplete and turnins[q.questID] then
                        C_GossipInfo.SelectActiveQuest(q.questID)
                        return
                    end
                end
            end
            if SLG_DB.autoAccept then
                for _, q in ipairs(C_GossipInfo.GetAvailableQuests() or {}) do
                    if accepts[q.questID] then
                        C_GossipInfo.SelectAvailableQuest(q.questID)
                        return
                    end
                end
            end
        end
        -- Auto-open binder or trainer or flight master if active step matches
        local g = SLG.Engine and SLG.Engine.currentGuide
        local step = g and g.steps[SLG.Engine.stepIdx]
        if step and step.actions and C_GossipInfo and C_GossipInfo.GetOptions then
            local wantHome, wantTrain, wantFly = false, false, false
            for _, a in ipairs(step.actions) do
                if a.type == "home" then wantHome = true end
                if a.type == "train" then wantTrain = true end
                if a.type == "fly" then wantFly = true end
            end
            for _, opt in ipairs(C_GossipInfo.GetOptions() or {}) do
                local t = opt.type or ""
                if (wantHome and t == "binder") or (wantTrain and t == "trainer") or (wantFly and t == "taxi") then
                    C_GossipInfo.SelectOption(opt.gossipOptionID)
                    return
                end
            end
        end

    elseif event == "QUEST_GREETING" then
        -- Only guide quests, like the gossip path above: a quest with no readable ID is left to the player.
        if SLG_DB.autoTurnIn and GetNumActiveQuests and GetActiveQuestID then
            for i = 1, GetNumActiveQuests() do
                local _, isComplete = GetActiveTitle(i)
                local qid = GetActiveQuestID(i)
                if isComplete and qid and turnins[qid] then
                    SelectActiveQuest(i)
                    return
                end
            end
        end
        if SLG_DB.autoAccept and GetNumAvailableQuests then
            for i = 1, GetNumAvailableQuests() do
                local qid = GetAvailableQuestInfo and select(5, GetAvailableQuestInfo(i))
                if qid and accepts[qid] then
                    SelectAvailableQuest(i)
                    return
                end
            end
        end

    elseif event == "QUEST_DETAIL" then
        local qid = GetQuestID and GetQuestID()
        if SLG_DB.autoAccept and qid and accepts[qid] then
            AcceptQuest()
        end

    elseif event == "QUEST_PROGRESS" then
        local qid = GetQuestID and GetQuestID()
        if SLG_DB.autoTurnIn and qid and turnins[qid] and IsQuestCompletable and IsQuestCompletable() then
            CompleteQuest()
        end

    elseif event == "QUEST_COMPLETE" then
        HighlightQuestRewardButtons()
        local qid = GetQuestID and GetQuestID()
        if not (SLG_DB.autoTurnIn and qid and turnins[qid]) then return end
        local numChoices = GetNumQuestChoices and GetNumQuestChoices() or 0
        if numChoices <= 1 then
            GetQuestReward(numChoices == 1 and 1 or nil)
        elseif SLG_DB.autoReward then
            local bestIdx, badge = PickBestRewardChoice()
            if bestIdx and badge then
                SLG:Print("SGJ auto-picked reward #" .. bestIdx .. " (" .. badge .. ")")
                GetQuestReward(bestIdx)
            end
        end

    elseif event == "TRAINER_SHOW" then
        if not SLG_DB.autoTrain or not next(trainSpells) then return end
        if not (GetNumTrainerServices and GetTrainerServiceInfo and BuyTrainerService) then return end
        -- Fallback when the trainer gives no spell ID: match the name AND the rank ("Frostbolt" alone matches every
        -- rank on offer). Without a rank for the wanted spell, buy only when exactly one service has that name.
        local getSubtext = (C_Spell and C_Spell.GetSpellSubtext) or GetSpellSubtext
        local wanted = {}   -- [name] = { rank or false, ... }
        for wantedId in pairs(trainSpells) do
            local wName = SLG.GetSpellInfo(wantedId)
            if wName then
                wanted[wName] = wanted[wName] or {}
                local rank = getSubtext and getSubtext(wantedId)
                table.insert(wanted[wName], (rank and rank ~= "") and rank or false)
            end
        end
        local nameCount = {}
        local num = GetNumTrainerServices()
        for i = 1, num do
            local name, _, category = GetTrainerServiceInfo(i)
            if category == "available" and name then nameCount[name] = (nameCount[name] or 0) + 1 end
        end
        -- Buy from the bottom up so a purchase that reshuffles the list can't shift services not yet checked.
        local trained = 0
        for i = num, 1, -1 do
            local name, subText, category = GetTrainerServiceInfo(i)
            if category == "available" then
                local spellId = GetTrainerServiceSpellID and GetTrainerServiceSpellID(i)
                local match = spellId and trainSpells[spellId]
                if not match and not spellId and name and wanted[name] then
                    for _, rank in ipairs(wanted[name]) do
                        if (rank and rank == subText) or (not rank and nameCount[name] == 1) then match = true; break end
                    end
                end
                if match then
                    BuyTrainerService(i)
                    trained = trained + 1
                end
            end
        end
        if trained > 0 then
            SLG:Print("Auto-trained |cff00ff00" .. trained .. "|r exact guide spell(s) — zero wasted silver!")
        end

    elseif event == "CONFIRM_BINDER" then
        local g = SLG.Engine and SLG.Engine.currentGuide
        local step = g and g.steps[SLG.Engine.stepIdx]
        if SLG_DB.autoBind and step and step.actions then
            for _, a in ipairs(step.actions) do
                if a.type == "home" and ConfirmBinder then
                    ConfirmBinder()
                    return
                end
            end
        end

    elseif event == "TAXIMAP_OPENED" then
        if not SLG_DB.autoFly then return end
        -- a planned journey's flight first
        local J = SLG.Nav and SLG.Nav.journey
        if J and J.flyTo and NumTaxiNodes then
            local want = string.lower(J.flyTo)
            for i = 1, NumTaxiNodes() do
                if TaxiNodeGetType(i) == "REACHABLE" and string.lower(TaxiNodeName(i) or "") == want then
                    TakeTaxiNode(i)
                    return
                end
            end
        end
        local g = SLG.Engine and SLG.Engine.currentGuide
        local step = g and g.steps[SLG.Engine.stepIdx]
        if not (step and step.actions) then return end
        for _, a in ipairs(step.actions) do
            if a.type == "fly" and a.dest and NumTaxiNodes then
                local want = string.lower(a.dest)
                for i = 1, NumTaxiNodes() do
                    if TaxiNodeGetType(i) == "REACHABLE" then
                        local nm = string.lower(TaxiNodeName(i) or "")
                        if string.find(nm, want, 1, true) then
                            TakeTaxiNode(i)
                            return
                        end
                    end
                end
            end
        end
    end
end
