-- ============================================================================
-- Sharpie's Leveling Guide — ItemBar.lua
-- Floating, movable Quest Item Bar that automatically appears when you're in
-- a usable quest item's step area (or carrying an active usable quest item).
-- Copyright (c) 2026 SuperSharpie. All Rights Reserved.
-- ============================================================================

local _, SLG = ...
local ItemBar = {}
SLG.ItemBar = ItemBar

local MAX_SLOTS = 6
local SLOT_SIZE = 36
local SLOT_GAP  = 5
local BAR_PAD   = 6
local HDR_H     = 15
local PROX_YD   = 180

local GetContainerNumSlots = (C_Container and C_Container.GetContainerNumSlots) or _G.GetContainerNumSlots
local GetContainerItemID   = (C_Container and C_Container.GetContainerItemID)   or _G.GetContainerItemID
local GetContainerItemInfo = (C_Container and C_Container.GetContainerItemInfo) or _G.GetContainerItemInfo
local GetContainerItemQuestInfo = (C_Container and C_Container.GetContainerItemQuestInfo) or _G.GetContainerItemQuestInfo
local GetContainerItemCooldown  = (C_Container and C_Container.GetContainerItemCooldown)  or _G.GetContainerItemCooldown

local function GetItemSpellSafe(itemId)
    if C_Item and C_Item.GetItemSpell then
        local ok, name = pcall(C_Item.GetItemSpell, itemId)
        if ok and name and name ~= "" then return name end
    end
    if _G.GetItemSpell then
        local ok, name = pcall(_G.GetItemSpell, itemId)
        if ok and name and name ~= "" then return name end
    end
    return nil
end

local function GetItemIconSafe(itemId)
    if C_Item and C_Item.GetItemIconByID then
        local ok, tex = pcall(C_Item.GetItemIconByID, itemId)
        if ok and tex then return tex end
    end
    if _G.GetItemIcon then
        local ok, tex = pcall(_G.GetItemIcon, itemId)
        if ok and tex then return tex end
    end
    return "Interface\\Icons\\INV_Misc_QuestionMark"
end

local function GetItemCooldownSafe(itemId)
    if C_Item and C_Item.GetItemCooldown then
        local ok, s, d, en = pcall(C_Item.GetItemCooldown, itemId)
        if ok and s then return s, d or 0, en or 1 end
    end
    if _G.GetItemCooldown then
        local ok, s, d, en = pcall(_G.GetItemCooldown, itemId)
        if ok and s then return s, d or 0, en or 1 end
    end
    return 0, 0, 0
end

local function NormalizeZone(z)
    return string.lower((z or ""):gsub("^%s+", ""):gsub("%s+$", ""))
end

local function IsSameZone(zoneA, zoneB)
    local a, b = NormalizeZone(zoneA), NormalizeZone(zoneB)
    if a == "" or b == "" then return false end
    return a == b or string.find(a, b, 1, true) ~= nil or string.find(b, a, 1, true) ~= nil
end

-- Check whether the player is in the step's usable zone or within proximity of any of its waypoints
local function IsInStepArea(step, allowSameZone, proxYd)
    if not step or not step.waypoints or #step.waypoints == 0 then
        return true
    end
    local curZone = (GetRealZoneText and GetRealZoneText()) or (GetZoneText and GetZoneText()) or ""
    local curSub  = (GetSubZoneText and GetSubZoneText()) or ""
    for _, wp in ipairs(step.waypoints) do
        if wp.zone then
            if SLG.MapData and SLG.MapData.GetVectorToWaypoint and wp.x and wp.y then
                local dist, _, sameCont = SLG.MapData:GetVectorToWaypoint(wp.zone, wp.x, wp.y)
                if sameCont and dist and dist <= (proxYd or PROX_YD) then
                    return true
                end
            end
            if allowSameZone and (IsSameZone(curZone, wp.zone) or IsSameZone(curSub, wp.zone)) then
                return true
            end
        end
    end
    return false
end

-- Build lookup of active incomplete quests in the player's quest log (by qid -> { header, complete, logIdx })
local function GetActiveLogQuests()
    local map = {}
    local curHeader = ""
    if C_QuestLog and C_QuestLog.GetNumQuestLogEntries and C_QuestLog.GetInfo then
        local n = C_QuestLog.GetNumQuestLogEntries() or 0
        for i = 1, n do
            local info = C_QuestLog.GetInfo(i)
            if info then
                if info.isHeader then
                    curHeader = info.title or ""
                elseif info.questID and info.questID > 0 then
                    local comp = C_QuestLog.IsComplete and C_QuestLog.IsComplete(info.questID)
                    map[info.questID] = { header = curHeader, complete = comp and true or false, logIdx = i }
                end
            end
        end
    elseif GetNumQuestLogEntries and GetQuestLogTitle then
        local n = GetNumQuestLogEntries() or 0
        for i = 1, n do
            local title, _, _, isHeader, _, isComplete, _, qid = GetQuestLogTitle(i)
            if isHeader then
                curHeader = title or ""
            elseif qid and qid > 0 then
                map[qid] = { header = curHeader, complete = (isComplete == 1 or isComplete == true), logIdx = i }
            end
        end
    end
    return map
end

-- Check if a step's use-item objective is still open (don't keep showing Ceramic Jar once Jar of Snow is 1/1!)
local function IsStepUseItemNeeded(step, stepIdx)
    if not step then return false end
    local Engine = SLG.Engine
    if not step.actions or #step.actions == 0 then return true end
    -- If step has any incomplete 'complete' or 'collect' action, item is definitely still needed.
    -- If step has ONLY 'turnin' or 'accept' actions, only show if the step itself isn't complete.
    local hasObjective = false
    for aIdx, act in ipairs(step.actions) do
        if act.type == "complete" or act.type == "collect" then
            hasObjective = true
            local done = Engine and Engine:EvalAction(act, stepIdx, aIdx)
            if not done then return true end
        end
    end
    if hasObjective then
        return false -- All kill/use/collect objectives on this step are already done!
    end
    if Engine and Engine.currentGuide then
        return not Engine:IsStepComplete(Engine.currentGuide, stepIdx)
    end
    return true
end

-- Gather usable items belonging to a specific step (explicit useItemId/useItems + SLG.QuestToItem for open objectives)
local function CollectStepItems(step, stepIdx, addFn, reason)
    if not step then return end
    if step.useItemId then addFn(step.useItemId, 1, reason) end
    for _, id in ipairs(step.useItems or {}) do
        addFn(id, 1, reason)
    end
    local q2i = SLG.QuestToItem
    local Engine = SLG.Engine
    if q2i and step.actions then
        for aIdx, act in ipairs(step.actions) do
            if act.type == "complete" and act.qid then
                local itemId = q2i[act.qid]
                if itemId and GetItemSpellSafe(itemId) then
                    local done = Engine and Engine:EvalAction(act, stepIdx, aIdx)
                    if not done then
                        addFn(itemId, 1, reason)
                    end
                end
            end
        end
    end
end

-- Gather ordered list of usable quest items: { { itemId = id, priority = 1|2, reason = "..." }, ... }
function ItemBar:CollectItems()
    local items = {}
    local seen = {}
    local function AddItem(itemId, prio, reason, bag, slot)
        itemId = tonumber(itemId)
        if not itemId or itemId <= 0 or seen[itemId] then return end
        if (SLG.GetItemCount(itemId, false) or 0) <= 0 then return end
        seen[itemId] = true
        table.insert(items, { itemId = itemId, prio = prio, reason = reason, bag = bag, slot = slot })
    end

    if self.testMode then
        table.insert(items, { itemId = 6948, prio = 1, reason = "Move Preview · Drag bar to position", isPreview = true })
        return items
    end

    local Engine = SLG.Engine
    local g = Engine and Engine.currentGuide
    local stepIdx = Engine and Engine.stepIdx or 1
    local curStep = g and g.steps and g.steps[stepIdx]

    -- Collect quest IDs relevant to current step & stickies
    local stepQuestIds = {}
    local function RegisterStepQuests(st)
        if not st or not st.actions then return end
        for _, act in ipairs(st.actions) do
            if act.qid then stepQuestIds[act.qid] = true end
        end
    end

    -- 1. Current step needed usable items (only in step's area while objective is still open!)
    if curStep then
        RegisterStepQuests(curStep)
        if IsStepUseItemNeeded(curStep, stepIdx) and IsInStepArea(curStep, true, PROX_YD) then
            CollectStepItems(curStep, stepIdx, AddItem, "Active step quest item")
        end
    end

    -- 2. Active stickies needed usable items (only in sticky's area while objective is still open!)
    for _, entry in ipairs((Engine and Engine.activeStickies) or {}) do
        RegisterStepQuests(entry.step)
        if IsStepUseItemNeeded(entry.step, entry.idx) and IsInStepArea(entry.step, true, PROX_YD) then
            CollectStepItems(entry.step, entry.idx, AddItem, "Active goal quest item")
        end
    end

    -- 3. Upcoming steps lookahead (next 6 eligible steps):
    --    - Explicit step.useItemId: show when in the step's zone AND carrying the item while objective is still open
    --    - Mapped quest items (QuestToItem): show only when physically within PROX_YD (180 yd) of that step's area!
    if g and g.steps then
        local scanned = 0
        for i = stepIdx + 1, #g.steps do
            local st = g.steps[i]
            if st and not st.stickyUntil and Engine:IsStepEligible(st) then
                scanned = scanned + 1
                if scanned > 6 then break end
                if IsStepUseItemNeeded(st, i) then
                    local hasExplicit = (st.useItemId ~= nil) or (st.useItems ~= nil)
                    if hasExplicit and IsInStepArea(st, true, PROX_YD) then
                        CollectStepItems(st, i, AddItem, "Upcoming step quest item")
                    elseif IsInStepArea(st, false, PROX_YD) then
                        CollectStepItems(st, i, AddItem, "Nearby step quest item")
                    end
                end
            end
        end
    end

    -- 4. Optional (OFF by default): also show usable quest items & quest starters for OTHER incomplete quests
    --    in your current zone — strictly linked to a verified incomplete quest in your log (never random bag clutter!).
    if SLG_DB.itemBarScanBags == true then
        local logQuests = GetActiveLogQuests()
        local curZone = (GetRealZoneText and GetRealZoneText()) or (GetZoneText and GetZoneText()) or ""

        if _G.GetQuestLogSpecialItemInfo then
            for qid, qinfo in pairs(logQuests) do
                if not qinfo.complete and (stepQuestIds[qid] or IsSameZone(curZone, qinfo.header)) then
                    local ok, link = pcall(_G.GetQuestLogSpecialItemInfo, qinfo.logIdx)
                    if ok and link then
                        local id = tonumber(string.match(link, "item:(%d+)"))
                        if id then
                            AddItem(id, stepQuestIds[qid] and 1 or 2, "Quest item (" .. (qinfo.header or "Active quest") .. ")")
                        end
                    end
                end
            end
        end

        if GetContainerNumSlots then
            local i2q = SLG.ItemToQuests
            for bag = 0, 4 do
                local slots = GetContainerNumSlots(bag) or 0
                for slot = 1, slots do
                    local itemId = nil
                    if GetContainerItemID then
                        itemId = GetContainerItemID(bag, slot)
                    elseif GetContainerItemInfo then
                        local info = GetContainerItemInfo(bag, slot)
                        itemId = type(info) == "table" and info.itemID or nil
                    end
                    if itemId and not seen[itemId] then
                        local isQuest, qid, isActive = false, nil, false
                        if GetContainerItemQuestInfo then
                            local ok, a, b, c = pcall(GetContainerItemQuestInfo, bag, slot)
                            if ok then
                                if type(a) == "table" then
                                    isQuest = a.isQuestItem or (a.questID and a.questID > 0)
                                    qid = a.questID
                                    isActive = a.isActive
                                else
                                    isQuest = a or (b and b > 0)
                                    qid = b
                                    isActive = c
                                end
                            end
                        end
                        local isStarter = (qid and qid > 0 and not isActive and not SLG.IsQuestCompleted(qid) and not SLG:IsOnQuest(qid))
                        if isStarter then
                            AddItem(itemId, 2, "Starts a quest (click to accept)", bag, slot)
                        elseif isQuest and GetItemSpellSafe(itemId) then
                            -- Must map to a VERIFIED incomplete quest in the player's quest log in the current zone!
                            local matchedQid = nil
                            if qid and logQuests[qid] then
                                local qi = logQuests[qid]
                                if not qi.complete and (stepQuestIds[qid] or IsSameZone(curZone, qi.header)) then
                                    matchedQid = qid
                                end
                            elseif i2q and i2q[itemId] then
                                for _, candQid in ipairs(i2q[itemId]) do
                                    local qi = logQuests[candQid]
                                    if qi and not qi.complete and (stepQuestIds[candQid] or IsSameZone(curZone, qi.header)) then
                                        matchedQid = candQid
                                        break
                                    end
                                end
                            end
                            if matchedQid then
                                AddItem(itemId, stepQuestIds[matchedQid] and 1 or 2, "Zone quest item", bag, slot)
                            end
                        end
                    end
                end
            end
        end
    end

    if #items > MAX_SLOTS then
        local trimmed = {}
        for i = 1, MAX_SLOTS do trimmed[i] = items[i] end
        return trimmed
    end
    return items
end

function ItemBar:UpdateCooldowns()
    if not self.slots then return end
    for _, btn in ipairs(self.slots) do
        if btn:IsShown() and btn.itemId then
            local s, d, en = GetItemCooldownSafe(btn.itemId)
            if btn.cd and btn.cd.SetCooldown then
                if s and d and d > 0 and en == 1 then
                    btn.cd:SetCooldown(s, d)
                else
                    btn.cd:SetCooldown(0, 0)
                end
            end
            local cnt = SLG.GetItemCount(btn.itemId, false) or 0
            btn.countFS:SetText((cnt > 1) and tostring(cnt) or "")
        end
    end
end

function ItemBar:Refresh()
    local f = self.frame
    if not f then return end

    if InCombatLockdown and InCombatLockdown() then
        self.pendingRefresh = true
        self:UpdateCooldowns()
        return
    end
    self.pendingRefresh = nil

    if SLG_DB.showItemBar == false and not self.testMode then
        self._lastSig = nil
        f:Hide()
        return
    end

    local items = self:CollectItems()
    if #items == 0 then
        self._lastSig = nil
        f:Hide()
        return
    end

    -- Signature-cache rendered slots so unchanged refreshes skip all layout & SetAttribute work!
    local sigParts = { self.testMode and "T" or "L" }
    for i = 1, #items do
        sigParts[#sigParts + 1] = tostring(items[i].itemId) .. ":" .. tostring(items[i].prio or 1)
    end
    local sig = table.concat(sigParts, ",")
    if sig == self._lastSig and f:IsShown() then
        self:UpdateCooldowns()
        return
    end
    self._lastSig = sig

    local T = SLG.GetTheme()
    local count = #items
    local w = BAR_PAD * 2 + count * SLOT_SIZE + math.max(0, count - 1) * SLOT_GAP
    local h = HDR_H + BAR_PAD * 2 + SLOT_SIZE
    f:SetSize(math.max(92, w), h)

    if self.testMode then
        f.hdrFS:SetText("MOVE ITEMS")
        f.hdrFS:SetTextColor(unpack(T.Section.Gold))
    else
        f.hdrFS:SetText(count == 1 and "QUEST ITEM" or "QUEST ITEMS")
        f.hdrFS:SetTextColor(unpack(T.Muted))
    end

    -- Center slots horizontally if frame hit min width (92)
    local slotsW = count * SLOT_SIZE + math.max(0, count - 1) * SLOT_GAP
    local startX = math.floor((f:GetWidth() - slotsW) / 2)

    for i = 1, MAX_SLOTS do
        local btn = self.slots[i]
        local entry = items[i]
        if entry then
            btn.itemId = entry.itemId
            btn.reason = entry.reason
            btn.isPreview = entry.isPreview
            btn:ClearAllPoints()
            btn:SetPoint("TOPLEFT", startX + (i - 1) * (SLOT_SIZE + SLOT_GAP), -(HDR_H + BAR_PAD))
            btn.icon:SetTexture(GetItemIconSafe(entry.itemId))
            if entry.prio == 1 then
                btn:SetBackdropBorderColor(T.Accent[1], T.Accent[2], T.Accent[3], 0.95)
            else
                btn:SetBackdropBorderColor(T.Section.Gold[1], T.Section.Gold[2], T.Section.Gold[3], 0.75)
            end
            if entry.isPreview then
                btn:SetAttribute("type", nil)
                btn:SetAttribute("macrotext", nil)
                btn:SetAttribute("item", nil)
            else
                -- /use item:<id> via type="macro" works reliably across all bag slots & Forever custom items
                btn:SetAttribute("type", "macro")
                btn:SetAttribute("macrotext", "/use item:" .. tostring(entry.itemId))
                btn:SetAttribute("item", nil)
            end
            btn:Show()
        else
            btn.itemId = nil
            btn.reason = nil
            btn.isPreview = nil
            btn:SetAttribute("type", nil)
            btn:SetAttribute("macrotext", nil)
            btn:SetAttribute("item", nil)
            btn:Hide()
        end
    end

    f:Show()
    self:UpdateCooldowns()
end

function ItemBar:ToggleTestMode()
    self.testMode = not self.testMode
    self:Refresh()
    if SLG.Options then SLG.Options:Refresh() end
    if self.testMode then
        SLG:Print("Quest Item Bar |cff00ff00Move Mode ON|r — drag the bar anywhere, then run |cffffff00/slg itembar test|r (or click again in Options) when done.")
    else
        SLG:Print("Quest Item Bar Move Mode |cffffcc00OFF|r.")
    end
end

function ItemBar:ApplyLayout()
    local f = self.frame
    if not f or (InCombatLockdown and InCombatLockdown()) then
        self.pendingLayout = true
        return
    end
    self.pendingLayout = nil
    local pt = SLG_DB.itemBarPoint or { "CENTER", "UIParent", "CENTER", 0, -140 }
    f:ClearAllPoints()
    f:SetPoint(pt[1], UIParent, pt[3], pt[4], pt[5])
    f:SetScale(SLG_DB.itemBarScale or 1.0)
end

function ItemBar:Init()
    local T = SLG.GetTheme()
    local UI = SLG.UI

    local f = CreateFrame("Frame", "SLG_QuestItemBar", UIParent, "BackdropTemplate")
    f:SetSize(92, HDR_H + BAR_PAD * 2 + SLOT_SIZE)
    if UI and UI.SkinWindow then
        UI.SkinWindow(f)
    end
    f:SetFrameStrata("MEDIUM")
    f:SetClampedToScreen(true)
    f:SetMovable(true)
    f:EnableMouse(true)
    f:RegisterForDrag("LeftButton")

    local function StartDrag()
        if SLG_DB.locked and not self.testMode then return end
        if InCombatLockdown and InCombatLockdown() then return end
        f._dragging = true
        f:StartMoving()
    end
    local function StopDrag()
        if not f._dragging then return end
        f._dragging = false
        f:StopMovingOrSizing()
        local p, _, rp, x, y = f:GetPoint()
        SLG_DB.itemBarPoint = { p, "UIParent", rp, math.floor(x + 0.5), math.floor(y + 0.5) }
    end

    f:SetScript("OnDragStart", StartDrag)
    f:SetScript("OnDragStop", StopDrag)
    f:SetScript("OnMouseUp", function() if f._dragging then StopDrag() end end)

    local hdrFS = f:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    hdrFS:SetPoint("TOP", 0, -4)
    hdrFS:SetText("QUEST ITEM")
    hdrFS:SetTextColor(unpack(T.Muted))
    f.hdrFS = hdrFS

    self.slots = {}
    for i = 1, MAX_SLOTS do
        local btn = CreateFrame("Button", "SLG_QuestItemBtn" .. i, f, "SecureActionButtonTemplate,BackdropTemplate")
        btn:SetSize(SLOT_SIZE, SLOT_SIZE)
        -- Register BOTH AnyDown and AnyUp so SecureActionButtonTemplate works regardless of ActionButtonUseKeyDown CVar
        btn:RegisterForClicks("AnyUp", "AnyDown")
        btn:RegisterForDrag("RightButton")
        btn:SetBackdrop({ bgFile = "Interface\\Buttons\\WHITE8X8", edgeFile = "Interface\\Buttons\\WHITE8X8", edgeSize = 1 })
        btn:SetBackdropColor(0.05, 0.05, 0.07, 1)
        btn:SetBackdropBorderColor(unpack(T.Accent))

        local icon = btn:CreateTexture(nil, "ARTWORK")
        icon:SetPoint("TOPLEFT", 1, -1)
        icon:SetPoint("BOTTOMRIGHT", -1, 1)
        icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
        btn.icon = icon

        local hl = btn:CreateTexture(nil, "HIGHLIGHT")
        hl:SetAllPoints(icon)
        hl:SetColorTexture(1, 1, 1, 0.18)

        local okCd, cd = pcall(CreateFrame, "Cooldown", nil, btn, "CooldownFrameTemplate")
        if okCd and cd then
            cd:SetAllPoints(icon)
            btn.cd = cd
        end

        local countFS = btn:CreateFontString(nil, "OVERLAY", "NumberFontNormalSmall")
        countFS:SetPoint("BOTTOMRIGHT", -2, 2)
        countFS:SetJustifyH("RIGHT")
        btn.countFS = countFS

        -- Right-drag on a slot (or Left-drag on the bar header) moves the bar without interfering with Left-Click item use
        btn:SetScript("OnDragStart", function() StartDrag() end)
        btn:SetScript("OnDragStop", StopDrag)

        btn:SetScript("OnEnter", function(b)
            if not b.itemId then return end
            GameTooltip:SetOwner(b, "ANCHOR_TOP")
            if GameTooltip.SetItemByID then
                pcall(GameTooltip.SetItemByID, GameTooltip, b.itemId)
            else
                GameTooltip:SetText("Quest Item #" .. tostring(b.itemId), 1, 1, 1)
            end
            if b.reason then
                GameTooltip:AddLine(" ")
                GameTooltip:AddLine(b.reason, T.Accent[1], T.Accent[2], T.Accent[3])
            end
            if not SLG_DB.locked or self.testMode then
                GameTooltip:AddLine("Left-click to use · Drag header or Right-drag to move", 0.55, 0.55, 0.58)
            else
                GameTooltip:AddLine("Left-click to use", 0.55, 0.55, 0.58)
            end
            GameTooltip:Show()
        end)
        btn:SetScript("OnLeave", function() GameTooltip:Hide() end)

        btn:Hide()
        self.slots[i] = btn
    end

    f:Hide()
    self.frame = f
    self:ApplyLayout()

    -- Event & low-frequency proximity watcher (0.5s when moving, lightweight!)
    local evF = CreateFrame("Frame")
    local evs = {
        "BAG_UPDATE_DELAYED", "BAG_UPDATE_COOLDOWN", "SPELL_UPDATE_COOLDOWN",
        "QUEST_LOG_UPDATE", "QUEST_ACCEPTED", "QUEST_TURNED_IN",
        "ZONE_CHANGED", "ZONE_CHANGED_NEW_AREA", "ZONE_CHANGED_INDOORS",
        "PLAYER_REGEN_ENABLED", "GET_ITEM_INFO_RECEIVED",
    }
    for _, ev in ipairs(evs) do
        pcall(evF.RegisterEvent, evF, ev)
    end
    evF:SetScript("OnEvent", function(_, event)
        if event == "PLAYER_REGEN_ENABLED" then
            if self.pendingLayout then self:ApplyLayout() end
            if self.pendingRefresh then self:Refresh() end
        elseif event == "BAG_UPDATE_COOLDOWN" or event == "SPELL_UPDATE_COOLDOWN" then
            self:UpdateCooldowns()
        elseif not self.refreshQueued then
            -- Item info and quest updates come in bursts (every kill, a loot of many): one refresh a moment later.
            self.refreshQueued = true
            C_Timer.After(0.1, function() self.refreshQueued = false; self:Refresh() end)
        end
    end)

    -- Light 1.5s proximity heartbeat ONLY while actually moving (zero idle CPU in town/AH!)
    local accum = 0
    evF:SetScript("OnUpdate", function(_, elapsed)
        accum = accum + (elapsed or 0)
        if accum < 1.5 then return end
        accum = 0
        if SLG_DB.showItemBar == false and not self.testMode then return end
        if InCombatLockdown and InCombatLockdown() then return end
        if GetUnitSpeed then
            local spd = SLG.SafeNumber and SLG.SafeNumber(GetUnitSpeed("player"))
            if spd and spd <= 0 then return end
        end
        self:Refresh()
    end)
    self.eventFrame = evF

    self:Refresh()
end
