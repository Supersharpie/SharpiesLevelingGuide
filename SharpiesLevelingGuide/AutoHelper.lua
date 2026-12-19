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

-- A class trainer visit ("[Priest Trainer — L4-6 Northshire] Visit ..."): a note step for this class with the trainer
-- as its target. At one of these the auto-trainer buys your class spells in the order TrainData.lua gives.
local function IsTrainerStep(step)
    if not (step and step.target and step.classMask) then return false end
    if step.actions and #step.actions > 0 then return false end
    local n = step.notes and step.notes[1]
    return type(n) == "string" and n:find("Trainer", 1, true) ~= nil
end

-- Collect all quest IDs & train actions relevant to the active step + active stickies + next 2 steps for this
-- character. trainers = { [lower trainer name] = step index } for class trainer visits among those steps.
local function GetRelevantQuests()
    local accepts, turnins, spells, trainers = {}, {}, {}, {}
    local g = SLG.Engine and SLG.Engine.currentGuide
    if not g then return accepts, turnins, spells, trainers end

    local function scan(step, i)
        if not step then return end
        if i and IsTrainerStep(step) then trainers[string.lower(step.target)] = i end
        if not step.actions then return end
        for _, act in ipairs(step.actions) do
            if act.type == "accept" and act.qid then accepts[act.qid] = true end
            if act.type == "turnin" and act.qid then turnins[act.qid] = true end
            if act.type == "train" and act.spellId then spells[act.spellId] = act.text or true end
        end
    end

    -- other classes' steps are skipped, so count only the steps this character sees
    local idx, seen = SLG.Engine.stepIdx or 1, 0
    for i = idx, #g.steps do
        local st = g.steps[i]
        if SLG.Engine:IsStepEligible(st) then
            scan(st, i)
            seen = seen + 1
            if seen >= 3 then break end
        end
    end
    for _, st in ipairs(SLG.Engine.activeStickies or {}) do scan(st.step) end
    return accepts, turnins, spells, trainers
end

-- The step index of the trainer visit for the NPC you are talking to, if the guide is sending you to them.
local function TrainerStepForNpc(trainers)
    local name = UnitName and UnitName("npc")
    if type(name) ~= "string" or name == "" then return nil end
    return trainers[string.lower(name)]
end

-- True when the active step wants a Hearthstone bind, or one of the next 2 eligible steps targets this NPC to bind.
local function HasRelevantHomeStep()
    local E = SLG.Engine
    local g = E and E.currentGuide
    if not (g and g.steps) then return false end
    local npcLow = UnitName and UnitName("npc")
    npcLow = (type(npcLow) == "string" and npcLow ~= "") and string.lower(npcLow) or nil
    local idx, seen = E.stepIdx or 1, 0
    for i = idx, #g.steps do
        local st = g.steps[i]
        if E:IsStepEligible(st) then
            seen = seen + 1
            if st.actions then
                for _, a in ipairs(st.actions) do
                    if a.type == "home" and not E:EvalActionRaw(a, i) then
                        if seen == 1 then return true end
                        if npcLow and st.target and string.lower(st.target) == npcLow then return true end
                    end
                end
            end
            if seen >= 3 then break end
        end
    end
    return false
end

-- Accept the innkeeper's "make this inn your home" box. The game ignores an accept sent while the
-- box is still opening, so it goes out a frame later. The box stays up until the inn is really set
-- (HEARTHSTONE_BOUND), so it can still be clicked if that fails.
function AutoHelper:ConfirmBind()
    local PIM = C_PlayerInteractionManager
    local binder = Enum and Enum.PlayerInteractionType and Enum.PlayerInteractionType.Binder
    self._binding = true
    local function accept()
        if not self._binding then return end
        if PIM and PIM.ConfirmationInteraction and binder then
            pcall(PIM.ConfirmationInteraction, binder)
        elseif ConfirmBinder then
            ConfirmBinder()
        end
    end
    if C_Timer and C_Timer.After then C_Timer.After(0, accept) else accept() end
end

function AutoHelper:OnBound()
    if not self._binding then return end
    self._binding = nil
    local PIM = C_PlayerInteractionManager
    local binder = Enum and Enum.PlayerInteractionType and Enum.PlayerInteractionType.Binder
    if PIM and PIM.ClearInteraction and binder then pcall(PIM.ClearInteraction, binder) end
    if StaticPopup_Hide then pcall(StaticPopup_Hide, "CONFIRM_BINDER") end
end

-- Unpack GetTrainerServiceInfo(i) across both WoW Forever 16001 (name, status, _, _, subText)
-- and Classic Era 1.15 (name, subText, category).
local function ParseTrainerService(i)
    local r1, r2, r3, r4, r5 = GetTrainerServiceInfo(i)
    if r2 == "available" or r2 == "unavailable" or r2 == "used" or r2 == "header" then
        return r1, r5, r2
    end
    return r1, r2, r3
end

-- Extract (spellName, rankText) from guide action text like "Train Conjure Water (Rank 3)"
local function ParseTrainActionText(text)
    if type(text) ~= "string" then return nil, nil end
    local body = text:match("^[Tt]rain%s+(.+)$") or text
    body = body:match("^%s*(.-)%s*$")
    local base, rank = body:match("^(.-)%s*%((Rank%s+%d+)%)%s*$")
    if base then
        return base:match("^%s*(.-)%s*$"), rank
    end
    return body, nil
end

local function IsRealNpcTrainer()
    if C_Trainer and C_Trainer.GetTrainerType and C_Trainer.GetTrainerType() == 3 then
        return false -- Pet trainer (training points, not class spells)
    end
    if UnitExists and not UnitExists("npc") then
        return false -- Beast Training frame (no NPC)
    end
    return true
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
                local ok, res = pcall(sgj.ScoreItem, link) -- a Gear Judge error mustn't stop the turn-in
                if ok and type(res) == "table" and res.upgradePct and res.upgradePct > bestPct then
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
        "TRAINER_SHOW", "TRAINER_UPDATE", "TRAINER_CLOSED",
        "TAXIMAP_OPENED", "CONFIRM_BINDER", "HEARTHSTONE_BOUND",
    }
    for _, ev in ipairs(events) do
        pcall(f.RegisterEvent, f, ev)
    end
    f:SetScript("OnEvent", function(_, event)
        self:OnEvent(event)
    end)
    self.frame = f
end

-- Build exact wanted spell-name -> { rankLower or false, ... } table from current guide train actions
local function BuildWantedSpells(trainSpells)
    local getSubtext = (C_Spell and C_Spell.GetSpellSubtext) or GetSpellSubtext
    local wanted = {}
    local function addWanted(name, rank)
        if not name or name == "" then return end
        local key = string.lower(name)
        local list = wanted[key]
        if not list then list = {}; wanted[key] = list end
        local r = (rank and rank ~= "") and string.lower(rank) or false
        for _, existing in ipairs(list) do
            if existing == r then return end
        end
        list[#list + 1] = r
    end
    for wantedId, actText in pairs(trainSpells) do
        local wName = SLG.GetSpellInfo and SLG.GetSpellInfo(wantedId)
        local apiRank = getSubtext and getSubtext(wantedId)
        local txtName, txtRank = ParseTrainActionText(actText)
        local rank = (apiRank and apiRank ~= "") and apiRank or txtRank
        if wName then addWanted(wName, rank) end
        if txtName then addWanted(txtName, txtRank or apiRank) end
    end
    return wanted
end

-- What to buy at a class trainer visit (lists: TrainData.lua)
local KEY, NORMAL, LATER, SITUATIONAL = 1, 2, 3, 4
local RIDING_COST = 100 * 10000

-- 1, 2 or 3 for the talent tree with most points; nil with no talents, a tie or an unreadable tree.
local function MainTree(talents)
    if not (C_Traits and C_Traits.GetConfigInfo and C_Traits.GetTreeNodes and C_Traits.GetNodeInfo) then return nil end
    local configID
    local spec = C_SpecializationInfo
    if spec and spec.GetActiveSpecGroup and spec.GetCombatConfigIDForSpecGroup then
        local okG, grp = pcall(spec.GetActiveSpecGroup)
        local okC, cid = false, nil
        if okG and grp then okC, cid = pcall(spec.GetCombatConfigIDForSpecGroup, grp) end
        if okC then configID = cid end
    end
    if not configID and C_ClassTalents and C_ClassTalents.GetActiveConfigID then
        local okC, cid = pcall(C_ClassTalents.GetActiveConfigID)
        if okC then configID = cid end
    end
    if not configID then return nil end
    local okI, info = pcall(C_Traits.GetConfigInfo, configID)
    local treeID = okI and info and info.treeIDs and info.treeIDs[1]
    local okN, nodes = false, nil
    if treeID then okN, nodes = pcall(C_Traits.GetTreeNodes, treeID) end
    if not okN or type(nodes) ~= "table" then return nil end

    local treeOf, points = {}, { 0, 0, 0 }
    for t = 1, 3 do
        for _, id in ipairs(talents[t]) do treeOf[id] = t end
    end
    for _, nodeID in ipairs(nodes) do
        local ok, node = pcall(C_Traits.GetNodeInfo, configID, nodeID)
        local rank = ok and type(node) == "table" and (tonumber(node.activeRank) or tonumber(node.ranksPurchased)) or 0
        if rank > 0 then
            local entryID = (node.activeEntry and node.activeEntry.entryID) or (node.entryIDs and node.entryIDs[1])
            local okE, entry = false, nil
            if entryID then okE, entry = pcall(C_Traits.GetEntryInfo, configID, entryID) end
            local okD, def = false, nil
            if okE and entry and entry.definitionID then okD, def = pcall(C_Traits.GetDefinitionInfo, entry.definitionID) end
            local t = okD and def and treeOf[def.spellID]
            if t then points[t] = points[t] + rank end
        end
    end
    local best = 1
    for t = 2, 3 do if points[t] > points[best] then best = t end end
    for t = 1, 3 do
        if t ~= best and points[t] == points[best] then return nil end
    end
    return best
end

-- Read once per trainer visit. Spells are found by ID, or by the client's own spell name and rank when the trainer
-- gives no ID.
local function BuildTrainPlan()
    local _, class = UnitClass("player")
    local data = SLG.TrainData and SLG.TrainData[class]
    if not data then return nil end
    local plan = { byId = {}, byName = {}, tree = MainTree(data.talents) }
    for _, row in ipairs(data.spells) do
        plan.byId[row[1]] = row
        local name = SLG.GetSpellInfo and SLG.GetSpellInfo(row[1])
        if name and name ~= "" then
            name = string.lower(name)
            plan.byName[name] = plan.byName[name] or {}
            plan.byName[name][row[2]] = row
        end
    end
    local level = UnitLevel and UnitLevel("player") or 1
    plan.saveRiding = SLG_DB.trainSaveRiding and level >= 30 and class ~= "PALADIN" and class ~= "WARLOCK"
        and not SLG:KnowsRiding()
    return plan
end

-- The spell's group, and its score when it is one to buy first.
local function SpellGroup(plan, spellId, name, subText)
    if not plan then return NORMAL, 0 end
    local row = spellId and plan.byId[spellId]
    if not row then
        local ranks = plan.byName[string.lower(name)]
        row = ranks and (ranks[tonumber(string.match(subText or "", "%d+")) or 0] or ranks[0])
    end
    if not row then return NORMAL, 0 end
    if row[6] == 1 then return SLG_DB.trainSituational and LATER or SITUATIONAL, 0 end
    -- before you have talents: what it is worth to the tree that likes it most
    local score = plan.tree and row[2 + plan.tree] or math.max(row[3], row[4], row[5])
    if score > 0 then return KEY, score end
    return score == 0 and NORMAL or LATER, 0
end

-- The next spell to buy at a class trainer visit: key spells (best score first), then normal ones, then the
-- rest (cheapest first).
-- Also returns the names left out on purpose: situational ones, and ones held back for riding.
local function PickTrainerSpell(plan, num, money, asked)
    local best, bestKey, bestGroup, bestScore, bestCost
    local skipped, held, seen = {}, {}, {}
    for i = 1, num do
        local name, subText, category = ParseTrainerService(i)
        if category == "available" and name then
            local key = string.lower(name) .. "|" .. string.lower(subText or "")
            local cost, isProf
            if GetTrainerServiceCost then cost, isProf = GetTrainerServiceCost(i) end
            if not asked[key] and isProf ~= true then
                local known = type(cost) == "number"
                cost = known and cost or 0
                local group, score = SpellGroup(plan, GetTrainerServiceSpellID and GetTrainerServiceSpellID(i), name, subText)
                local list
                if group == SITUATIONAL then
                    list = skipped
                elseif cost <= money then
                    if group == LATER and plan and plan.saveRiding and money - cost < RIDING_COST then
                        list = held
                    elseif not best or group < bestGroup or (group == bestGroup
                        and (score > bestScore or (score == bestScore and cost < bestCost))) then
                        best, bestKey, bestGroup, bestScore, bestCost = i, key, group, score, cost
                    end
                end
                if list and not seen[name] then
                    seen[name] = true
                    list[#list + 1] = name
                end
            end
        end
    end
    return best, bestKey, skipped, held
end

-- Paced exact-spell auto-trainer (1 purchase per 0.16s so server list refreshes cleanly)
function AutoHelper:StepAutoTrain()
    if not self._trainOpen or not SLG_DB.autoTrain or (IsShiftKeyDown and IsShiftKeyDown()) then
        self._trainBusy = false
        return
    end
    if not (GetNumTrainerServices and GetTrainerServiceInfo and BuyTrainerService) or not IsRealNpcTrainer() then
        self._trainBusy = false
        return
    end
    local _, _, trainSpells, trainers = GetRelevantQuests()
    local trainAll = TrainerStepForNpc(trainers)
    if trainAll then self._trainerStep = trainAll end
    local num = GetNumTrainerServices() or 0
    if (not next(trainSpells) and not trainAll) or num <= 0 then
        self._trainBusy = false
        if (self._trainedCount or 0) > 0 then
            SLG:Print("Auto-trained |cff00ff00" .. self._trainedCount .. "|r spell(s).")
            self._trainedCount = 0
        end
        return
    end

    local wanted = BuildWantedSpells(trainSpells)
    local nameCount = {}
    for i = 1, num do
        local name, _, category = ParseTrainerService(i)
        if category == "available" and name then
            local lname = string.lower(name)
            nameCount[lname] = (nameCount[lname] or 0) + 1
        end
    end

    local money = GetMoney and GetMoney() or math.huge
    -- the last purchase may not have left the purse yet
    if self._trainMoneyLeft and self._trainMoneyLeft < money then money = self._trainMoneyLeft end
    local asked = self._trainAsked or {}
    self._trainAsked = asked

    local pickIdx, pickKey, skipped, held = nil, nil, nil, nil
    if trainAll then
        self._trainPlan = self._trainPlan or BuildTrainPlan()
        pickIdx, pickKey, skipped, held = PickTrainerSpell(self._trainPlan, num, money, asked)
    end
    for i = trainAll and 0 or num, 1, -1 do
        local name, subText, category = ParseTrainerService(i)
        if category == "available" and name then
            local sKey = string.lower(name) .. "|" .. string.lower(subText or "")
            if not asked[sKey] then
                local spellId = GetTrainerServiceSpellID and GetTrainerServiceSpellID(i)
                local match = spellId and trainSpells[spellId] and true or false
                if not match then
                    local lname = string.lower(name)
                    local ranks = wanted[lname]
                    if ranks then
                        local lsub = string.lower(subText or "")
                        for _, rank in ipairs(ranks) do
                            if rank then
                                if lsub == rank then match = true; break end
                            else
                                if lsub == "" or lsub == "rank 1" or nameCount[lname] == 1 then
                                    match = true; break
                                end
                            end
                        end
                    end
                end
                if match then
                    local cost, isProf
                    if GetTrainerServiceCost then cost, isProf = GetTrainerServiceCost(i) end
                    if isProf ~= true and (type(cost) ~= "number" or cost <= money) then
                        pickIdx, pickKey = i, sKey
                        break
                    end
                end
            end
        end
    end

    if not pickIdx then
        self._trainBusy = false
        if (self._trainedCount or 0) > 0 then
            SLG:Print("Auto-trained |cff00ff00" .. self._trainedCount .. "|r spell(s).")
            self._trainedCount = 0
        end
        if trainAll and not self._trainTold then
            if #skipped > 0 then
                self._trainTold = true
                SLG:Print("Situational spells left untrained: " .. table.concat(skipped, ", ") .. ".")
            end
            if #held > 0 then
                self._trainTold = true
                SLG:Print("Left for later to save 100 gold for riding: " .. table.concat(held, ", ") .. ".")
            end
        end
        return
    end

    asked[pickKey] = true
    local paid = GetTrainerServiceCost and GetTrainerServiceCost(pickIdx)
    if type(paid) == "number" then self._trainMoneyLeft = money - paid end
    self._trainedCount = (self._trainedCount or 0) + 1
    BuyTrainerService(pickIdx)

    if C_Timer and C_Timer.After then
        C_Timer.After(0.16, function()
            self:StepAutoTrain()
        end)
    else
        self:StepAutoTrain()
    end
end

function AutoHelper:OnEvent(event)
    if event == "TRAINER_CLOSED" then
        self._trainOpen = false
        self._trainBusy = false
        self._trainAsked = nil
        self._trainPlan = nil
        self._trainTold = nil
        self._trainMoneyLeft = nil
        self._trainedCount = 0
        -- the guide's trainer visit is done once you close that trainer
        local stepIdx = self._trainerStep
        self._trainerStep = nil
        local E = SLG.Engine
        if stepIdx and E and E.currentGuide and E.stepIdx == stepIdx then
            E:AdvanceStep(true)
        end
        return
    end
    if event == "HEARTHSTONE_BOUND" then
        self:OnBound()
        return
    end
    if IsShiftKeyDown and IsShiftKeyDown() then return end

    local accepts, turnins, trainSpells, trainers = GetRelevantQuests()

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
        -- Auto-open binder or trainer or flight master if active/upcoming step matches
        local g = SLG.Engine and SLG.Engine.currentGuide
        local step = g and g.steps[SLG.Engine.stepIdx]
        if C_GossipInfo and C_GossipInfo.GetOptions then
            -- once per step: if the inn didn't get set, the window stays open for you the next time
            local homeKey = g and (tostring(g.id) .. ":" .. tostring(SLG.Engine.stepIdx))
            local wantHome = SLG_DB.autoBind and homeKey ~= self._homeTried and HasRelevantHomeStep()
            local wantFly = false
            local wantTrain = SLG_DB.autoTrain and TrainerStepForNpc(trainers) == SLG.Engine.stepIdx
            if step and step.actions then
                for _, a in ipairs(step.actions) do
                    if a.type == "train" and SLG_DB.autoTrain then wantTrain = true end
                    if a.type == "fly" and SLG_DB.autoFly then wantFly = true end
                end
            end
            if wantHome or wantTrain or wantFly then
                for i, opt in ipairs(C_GossipInfo.GetOptions() or {}) do
                    local t = opt.type or ""
                    local ic = opt.icon
                    local nm = string.lower(opt.name or "")
                    -- 132052 = BinderGossipIcon (WoW 10.0+/Forever); 136458 = Innkeeper tracking icon fallback
                    local isBinder  = (t == "binder")  or (ic == 132052) or (ic == 136458)
                        or (string.find(nm, "make this inn your home", 1, true) ~= nil)
                    local isTrainer = (t == "trainer") or (ic == 132058)
                    local isTaxi    = (t == "taxi")    or (ic == 132057)
                    if wantHome and isBinder then self._homeTried = homeKey end
                    if (wantHome and isBinder) or (wantTrain and isTrainer) or (wantFly and isTaxi) then
                        C_GossipInfo.SelectOption(opt.gossipOptionID or i)
                        return
                    end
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
        self._trainOpen = true
        self._trainAsked = {}
        self._trainPlan = nil
        self._trainTold = nil
        self._trainMoneyLeft = nil
        self._trainedCount = 0
        self._trainerStep = TrainerStepForNpc(trainers)
        if not SLG_DB.autoTrain or not (next(trainSpells) or self._trainerStep) then return end
        if not self._trainBusy then
            self._trainBusy = true
            self:StepAutoTrain()
        end

    elseif event == "TRAINER_UPDATE" then
        if not self._trainOpen or not SLG_DB.autoTrain or not (next(trainSpells) or self._trainerStep) then return end
        if not self._trainBusy then
            self._trainBusy = true
            self:StepAutoTrain()
        end

    elseif event == "CONFIRM_BINDER" then
        if SLG_DB.autoBind and HasRelevantHomeStep() then
            self:ConfirmBind()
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
