-- ============================================================================
-- Sharpie's Leveling Guide — Options.lua
-- Gear-Judge-themed Options & Profiles panel (Display, Map & Routes, Auto &
-- Completionist, and multi-character Profiles).
-- Copyright (c) 2026 SuperSharpie. All Rights Reserved.
-- ============================================================================

local _, SLG = ...
local Options = {}
SLG.Options = Options

local WIN_W = 420
local WIN_H = 626
local PAD = 14
local HEADER_H = 46

local T

local function MakeActionBtn(parent, label, w, h, onClick)
    local b = CreateFrame("Button", nil, parent, "BackdropTemplate")
    b:SetSize(w, h)
    b:SetBackdrop({ bgFile = "Interface\\Buttons\\WHITE8X8", edgeFile = "Interface\\Buttons\\WHITE8X8", edgeSize = 1 })
    b:SetBackdropColor(unpack(T.Panel))
    b:SetBackdropBorderColor(unpack(T.Edge))
    local fs = b:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    fs:SetPoint("CENTER")
    fs:SetText(label)
    fs:SetTextColor(unpack(T.Text))
    b.fs = fs
    b:SetScript("OnEnter", function(self)
        self:SetBackdropColor(1, 1, 1, 0.10)
        self.fs:SetTextColor(unpack(T.Accent))
    end)
    b:SetScript("OnLeave", function(self)
        self:SetBackdropColor(unpack(T.Panel))
        self.fs:SetTextColor(unpack(T.Text))
    end)
    b:SetScript("OnClick", onClick)
    return b
end

local function MakeToggleRow(parent, label, desc, getFn, setFn)
    local row = CreateFrame("Button", nil, parent, "BackdropTemplate")
    row:SetSize(WIN_W - PAD * 2, 24)
    row:SetBackdrop({ bgFile = "Interface\\Buttons\\WHITE8X8", edgeFile = "Interface\\Buttons\\WHITE8X8", edgeSize = 1 })
    row:SetBackdropColor(T.Panel[1], T.Panel[2], T.Panel[3], 0.55)
    row:SetBackdropBorderColor(unpack(T.Edge))

    local box = CreateFrame("Frame", nil, row, "BackdropTemplate")
    box:SetSize(14, 14)
    box:SetPoint("LEFT", 8, 0)
    box:SetBackdrop({ bgFile = "Interface\\Buttons\\WHITE8X8", edgeFile = "Interface\\Buttons\\WHITE8X8", edgeSize = 1 })
    box:SetBackdropColor(0.05, 0.05, 0.07, 1)
    box:SetBackdropBorderColor(1, 1, 1, 0.22)
    local fill = box:CreateTexture(nil, "ARTWORK")
    fill:SetPoint("TOPLEFT", 2, -2)
    fill:SetPoint("BOTTOMRIGHT", -2, 2)
    fill:SetColorTexture(T.Accent[1], T.Accent[2], T.Accent[3], 1)
    row.fill = fill

    local fs = row:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    fs:SetPoint("LEFT", box, "RIGHT", 8, 0)
    fs:SetPoint("RIGHT", -46, 0)
    fs:SetJustifyH("LEFT")
    fs:SetWordWrap(false)
    fs:SetText(label)
    row.fs = fs

    local st = row:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    st:SetPoint("RIGHT", -8, 0)
    st:SetJustifyH("RIGHT")
    row.st = st

    function row:Refresh()
        local on = getFn() and true or false
        self.fill:SetShown(on)
        if on then
            self.fs:SetTextColor(unpack(T.Text))
            self.st:SetText("ON")
            self.st:SetTextColor(unpack(T.Section.Green))
        else
            self.fs:SetTextColor(unpack(T.Muted))
            self.st:SetText("OFF")
            self.st:SetTextColor(unpack(T.Muted))
        end
    end

    row:SetScript("OnEnter", function(self)
        self:SetBackdropColor(1, 1, 1, 0.08)
        if desc then
            GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
            GameTooltip:SetText(label, unpack(T.Accent))
            GameTooltip:AddLine(desc, 0.85, 0.85, 0.85, true)
            GameTooltip:Show()
        end
    end)
    row:SetScript("OnLeave", function(self)
        self:SetBackdropColor(T.Panel[1], T.Panel[2], T.Panel[3], 0.55)
        GameTooltip:Hide()
    end)
    row:SetScript("OnClick", function(self)
        setFn(not getFn())
        self:Refresh()
    end)

    return row
end

local function MakeStepperRow(parent, label, minV, maxV, stepV, fmtFn, getFn, setFn)
    local row = CreateFrame("Frame", nil, parent, "BackdropTemplate")
    row:SetSize(WIN_W - PAD * 2, 26)
    row:SetBackdrop({ bgFile = "Interface\\Buttons\\WHITE8X8", edgeFile = "Interface\\Buttons\\WHITE8X8", edgeSize = 1 })
    row:SetBackdropColor(T.Panel[1], T.Panel[2], T.Panel[3], 0.55)
    row:SetBackdropBorderColor(unpack(T.Edge))

    local fs = row:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    fs:SetPoint("LEFT", 10, 0)
    fs:SetText(label)
    fs:SetTextColor(unpack(T.Text))

    local plus = MakeActionBtn(row, "+", 22, 18, function()
        local cur = getFn() or minV
        local nxt = math.min(maxV, math.floor((cur + stepV) * 100 + 0.5) / 100)
        setFn(nxt)
        row:Refresh()
    end)
    plus:SetPoint("RIGHT", -6, 0)

    local valFS = row:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    valFS:SetPoint("RIGHT", plus, "LEFT", -6, 0)
    valFS:SetWidth(54)
    valFS:SetJustifyH("CENTER")
    valFS:SetTextColor(unpack(T.Value))
    row.valFS = valFS

    local minus = MakeActionBtn(row, "-", 22, 18, function()
        local cur = getFn() or minV
        local nxt = math.max(minV, math.floor((cur - stepV) * 100 + 0.5) / 100)
        setFn(nxt)
        row:Refresh()
    end)
    minus:SetPoint("RIGHT", valFS, "LEFT", -6, 0)

    function row:Refresh()
        local cur = getFn() or minV
        self.valFS:SetText(fmtFn(cur))
    end

    return row
end

local function MakeSliderRow(parent, label, minV, maxV, stepV, fmtFn, getFn, setFn)
    local row = CreateFrame("Frame", nil, parent, "BackdropTemplate")
    row:SetSize(WIN_W - PAD * 2, 28)
    row:SetBackdrop({ bgFile = "Interface\\Buttons\\WHITE8X8", edgeFile = "Interface\\Buttons\\WHITE8X8", edgeSize = 1 })
    row:SetBackdropColor(T.Panel[1], T.Panel[2], T.Panel[3], 0.55)
    row:SetBackdropBorderColor(unpack(T.Edge))

    local fs = row:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    fs:SetPoint("LEFT", 10, 0)
    fs:SetText(label)
    fs:SetTextColor(unpack(T.Text))

    local valFS = row:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    valFS:SetPoint("RIGHT", -8, 0)
    valFS:SetWidth(42)
    valFS:SetJustifyH("RIGHT")
    valFS:SetTextColor(unpack(T.Value))
    row.valFS = valFS

    local trackW = 144
    local slider = CreateFrame("Slider", nil, row, "BackdropTemplate")
    slider:SetSize(trackW, 14)
    slider:SetPoint("RIGHT", valFS, "LEFT", -8, 0)
    slider:SetOrientation("HORIZONTAL")
    slider:SetMinMaxValues(minV, maxV)
    slider:SetValueStep(stepV)
    if slider.SetObeyStepOnDrag then slider:SetObeyStepOnDrag(true) end
    slider:EnableMouseWheel(true)

    local track = slider:CreateTexture(nil, "BACKGROUND")
    track:SetColorTexture(0.05, 0.05, 0.07, 0.95)
    track:SetHeight(4)
    track:SetPoint("LEFT", 0, 0)
    track:SetPoint("RIGHT", 0, 0)

    local fill = slider:CreateTexture(nil, "ARTWORK")
    fill:SetColorTexture(T.Accent[1], T.Accent[2], T.Accent[3], 0.85)
    fill:SetHeight(4)
    fill:SetPoint("LEFT", track, "LEFT", 0, 0)
    fill:SetWidth(1)

    local thumb = slider:CreateTexture(nil, "OVERLAY")
    thumb:SetSize(10, 14)
    thumb:SetColorTexture(T.Accent[1], T.Accent[2], T.Accent[3], 1)
    slider:SetThumbTexture(thumb)

    local function UpdateVisual(v)
        local frac = (maxV > minV) and ((v - minV) / (maxV - minV)) or 1
        frac = math.max(0, math.min(1, frac))
        fill:SetWidth(math.max(1, math.floor(trackW * frac + 0.5)))
        valFS:SetText(fmtFn(v))
    end

    slider:SetScript("OnValueChanged", function(self, v)
        local snapped = math.floor((v / stepV) + 0.5) * stepV
        snapped = math.max(minV, math.min(maxV, math.floor(snapped * 1000 + 0.5) / 1000))
        UpdateVisual(snapped)
        if not self._updating then
            setFn(snapped)
        end
    end)
    slider:SetScript("OnMouseWheel", function(self, delta)
        local cur = getFn() or maxV
        local nxt = math.max(minV, math.min(maxV, cur + delta * stepV))
        self:SetValue(nxt)
    end)

    function row:Refresh()
        local cur = getFn() or maxV
        cur = math.max(minV, math.min(maxV, cur))
        slider._updating = true
        slider:SetValue(cur)
        slider._updating = nil
        UpdateVisual(cur)
    end

    return row
end

local IGNORED_BIND_KEYS = {
    LSHIFT = true, RSHIFT = true, LCTRL = true, RCTRL = true,
    LALT = true, RALT = true, UNKNOWN = true,
    LeftButton = true, RightButton = true,
}

local function MakeKeybindRow(parent, label, desc, bindingCmd)
    local row = CreateFrame("Frame", nil, parent, "BackdropTemplate")
    row:SetSize(WIN_W - PAD * 2, 26)
    row:SetBackdrop({ bgFile = "Interface\\Buttons\\WHITE8X8", edgeFile = "Interface\\Buttons\\WHITE8X8", edgeSize = 1 })
    row:SetBackdropColor(T.Panel[1], T.Panel[2], T.Panel[3], 0.55)
    row:SetBackdropBorderColor(unpack(T.Edge))

    local fs = row:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    fs:SetPoint("LEFT", 10, 0)
    fs:SetText(label)
    fs:SetTextColor(unpack(T.Text))

    local btn = CreateFrame("Button", nil, row, "BackdropTemplate")
    btn:SetSize(124, 18)
    btn:SetPoint("RIGHT", -6, 0)
    btn:SetBackdrop({ bgFile = "Interface\\Buttons\\WHITE8X8", edgeFile = "Interface\\Buttons\\WHITE8X8", edgeSize = 1 })
    btn:SetBackdropColor(0.05, 0.05, 0.07, 0.95)
    btn:SetBackdropBorderColor(unpack(T.Edge))
    btn:RegisterForClicks("LeftButtonUp", "RightButtonUp")
    btn:EnableKeyboard(false)

    local bfs = btn:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    bfs:SetPoint("CENTER")
    bfs:SetJustifyH("CENTER")
    btn.fs = bfs

    local function StopCapture()
        btn._listening = false
        btn:EnableKeyboard(false)
        if btn.SetPropagateKeyboardInput then pcall(btn.SetPropagateKeyboardInput, btn, true) end
        row:Refresh()
    end

    local function ApplyBinding(fullKey)
        if InCombatLockdown and InCombatLockdown() then
            SLG:Print("Cannot change keybinds during combat.")
            StopCapture()
            return
        end
        if GetBindingKey and SetBinding then
            local old1, old2 = GetBindingKey(bindingCmd)
            if old1 then SetBinding(old1) end
            if old2 then SetBinding(old2) end
            if fullKey then
                SetBinding(fullKey, bindingCmd)
            end
            if SaveBindings and GetCurrentBindingSet then
                pcall(SaveBindings, GetCurrentBindingSet())
            end
        end
        if SLG.UI and SLG.UI.RefreshActionButtonLabel then
            SLG.UI:RefreshActionButtonLabel()
        end
        StopCapture()
    end

    btn:SetScript("OnClick", function(self, mouseBtn)
        if mouseBtn == "RightButton" then
            ApplyBinding(nil)
            return
        end
        if self._listening then
            StopCapture()
            return
        end
        if InCombatLockdown and InCombatLockdown() then
            SLG:Print("Cannot change keybinds during combat.")
            return
        end
        self._listening = true
        self:EnableKeyboard(true)
        if self.SetPropagateKeyboardInput then pcall(self.SetPropagateKeyboardInput, self, false) end
        self:SetBackdropBorderColor(unpack(T.Section.Gold))
        self.fs:SetText("Press a key...")
        self.fs:SetTextColor(unpack(T.Section.Gold))
    end)

    btn:SetScript("OnKeyDown", function(self, key)
        if not self._listening then return end
        if key == "ESCAPE" then
            StopCapture()
            return
        end
        if IGNORED_BIND_KEYS[key] then return end
        local prefix = ""
        if IsAltKeyDown and IsAltKeyDown() then prefix = prefix .. "ALT-" end
        if IsControlKeyDown and IsControlKeyDown() then prefix = prefix .. "CTRL-" end
        if IsShiftKeyDown and IsShiftKeyDown() then prefix = prefix .. "SHIFT-" end
        ApplyBinding(prefix .. key)
    end)

    btn:SetScript("OnMouseDown", function(self, mouseBtn)
        if not self._listening then return end
        if mouseBtn == "LeftButton" or mouseBtn == "RightButton" then return end
        local map = { MiddleButton = "BUTTON3", Button4 = "BUTTON4", Button5 = "BUTTON5" }
        local mapped = map[mouseBtn]
        if mapped then
            local prefix = ""
            if IsAltKeyDown and IsAltKeyDown() then prefix = prefix .. "ALT-" end
            if IsControlKeyDown and IsControlKeyDown() then prefix = prefix .. "CTRL-" end
            if IsShiftKeyDown and IsShiftKeyDown() then prefix = prefix .. "SHIFT-" end
            ApplyBinding(prefix .. mapped)
        end
    end)

    btn:SetScript("OnHide", function(self)
        if self._listening then StopCapture() end
    end)

    btn:SetScript("OnEnter", function(self)
        if not self._listening then self:SetBackdropBorderColor(unpack(T.Accent)) end
        GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
        GameTooltip:SetText(label, unpack(T.Accent))
        if desc then GameTooltip:AddLine(desc, 0.85, 0.85, 0.85, true) end
        GameTooltip:AddLine("Left-click to bind a key · Right-click to clear", 0.65, 0.65, 0.68)
        GameTooltip:Show()
    end)
    btn:SetScript("OnLeave", function(self)
        if not self._listening then self:SetBackdropBorderColor(unpack(T.Edge)) end
        GameTooltip:Hide()
    end)

    function row:Refresh()
        if btn._listening then return end
        local k = GetBindingKey and GetBindingKey(bindingCmd)
        btn:SetBackdropBorderColor(unpack(T.Edge))
        if k and k ~= "" then
            btn.fs:SetText(k)
            btn.fs:SetTextColor(unpack(T.Value))
        else
            btn.fs:SetText("Not Bound")
            btn.fs:SetTextColor(unpack(T.Muted))
        end
    end

    return row
end

function Options:Init()
    T = SLG.GetTheme()
    local UI = SLG.UI

    local f = CreateFrame("Frame", "SLG_OptionsFrame", UIParent, "BackdropTemplate")
    f:SetSize(WIN_W, WIN_H)
    UI.SkinWindow(f)
    f:SetFrameStrata("DIALOG")
    f:SetPoint("CENTER")
    f:SetClampedToScreen(true)
    f:SetMovable(true)
    f:EnableMouse(true)
    f:RegisterForDrag("LeftButton")
    f:SetScript("OnDragStart", function(self) self:StartMoving() end)
    f:SetScript("OnDragStop", function(self) self:StopMovingOrSizing() end)
    f:Hide()
    table.insert(UISpecialFrames, "SLG_OptionsFrame")
    self.frame = f

    local title = f:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    title:SetPoint("TOPLEFT", PAD, -10)
    title:SetText("Sharpie's Leveling Guide — Options")
    title:SetTextColor(unpack(T.Accent))

    local sub = f:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    sub:SetPoint("TOPLEFT", title, "BOTTOMLEFT", 0, -3)
    sub:SetTextColor(unpack(T.Muted))
    f.subFS = sub

    local close = UI.TextButton(f, "×", "Close")
    close:SetPoint("TOPRIGHT", -8, -8)
    close:SetScript("OnClick", function() f:Hide() end)

    local hdrLine = UI.Hairline(f)
    hdrLine:SetPoint("TOPLEFT", 1, -HEADER_H)
    hdrLine:SetPoint("TOPRIGHT", -1, -HEADER_H)

    -- 4 top tabs
    local tabDefs = {
        { id = "display",  label = "Display" },
        { id = "routes",   label = "Map & Routes" },
        { id = "auto",     label = "Auto & Comp" },
        { id = "profiles", label = "Profiles" },
    }
    local gap = 5
    local tabW = math.floor((WIN_W - PAD * 2 - gap * (#tabDefs - 1)) / #tabDefs)
    self.tabs = {}
    self.panels = {}
    self.refreshables = {}

    for i, def in ipairs(tabDefs) do
        local tb = UI.MakeTabButton(f, def.label, tabW, 22)
        tb:SetPoint("TOPLEFT", PAD + (i - 1) * (tabW + gap), -(HEADER_H + 8))
        tb.tabId = def.id
        tb:SetScript("OnClick", function() self:SelectTab(def.id) end)
        self.tabs[def.id] = tb

        local p = CreateFrame("Frame", nil, f)
        p:SetPoint("TOPLEFT", PAD, -(HEADER_H + 38))
        p:SetPoint("BOTTOMRIGHT", -PAD, 12)
        p:Hide()
        self.panels[def.id] = p
    end

    self:BuildDisplayPanel(self.panels.display)
    self:BuildRoutesPanel(self.panels.routes)
    self:BuildAutoPanel(self.panels.auto)
    self:BuildProfilesPanel(self.panels.profiles)

    f:SetScript("OnShow", function() self:Refresh() end)
    self:SelectTab("display")
end

local function AddSection(panel, title, color, y)
    local h = SLG.UI.Heading(panel, color or "Gold")
    h:SetPoint("TOPLEFT", 0, y)
    h:SetHeading(title, color or "Gold")
    h.line:SetWidth(WIN_W - PAD * 2)
    return y - 22
end

function Options:AddToggle(panel, y, label, desc, getFn, setFn)
    local r = MakeToggleRow(panel, label, desc, getFn, setFn)
    r:SetPoint("TOPLEFT", 0, y)
    table.insert(self.refreshables, r)
    return y - 27
end

function Options:AddStepper(panel, y, label, minV, maxV, stepV, fmtFn, getFn, setFn)
    local r = MakeStepperRow(panel, label, minV, maxV, stepV, fmtFn, getFn, setFn)
    r:SetPoint("TOPLEFT", 0, y)
    table.insert(self.refreshables, r)
    return y - 30
end

function Options:AddSlider(panel, y, label, minV, maxV, stepV, fmtFn, getFn, setFn)
    local r = MakeSliderRow(panel, label, minV, maxV, stepV, fmtFn, getFn, setFn)
    r:SetPoint("TOPLEFT", 0, y)
    table.insert(self.refreshables, r)
    return y - 31
end

function Options:AddKeybind(panel, y, label, desc, bindingCmd)
    local r = MakeKeybindRow(panel, label, desc, bindingCmd)
    r:SetPoint("TOPLEFT", 0, y)
    table.insert(self.refreshables, r)
    return y - 29
end

-- ============================================================================
-- Tab 1: Display & Layout
-- ============================================================================
function Options:BuildDisplayPanel(p)
    local y = 0
    y = AddSection(p, "Frames & Visibility", "Gold", y)
    y = self:AddToggle(p, y, "Show Guide HUD", "Show or hide the main leveling HUD window.",
        function() return SLG_DB.showHUD end,
        function(v) SLG_DB.showHUD = v; if SLG.UI then SLG.UI:RefreshVisibility() end end)
    y = self:AddToggle(p, y, "Show Upcoming Steps Box", "Show a compact under-box below the HUD previewing the next steps in your chapter.",
        function() return SLG_DB.showUpcoming ~= false end,
        function(v) SLG_DB.showUpcoming = v; if SLG.UI then SLG.UI:RefreshUpcoming() end end)
    y = self:AddToggle(p, y, "Show Compass Arrow", "Show the floating directional arrow toward your active step.",
        function() return SLG_DB.showArrow end,
        function(v) SLG_DB.showArrow = v; if SLG.Arrow then SLG.Arrow:RefreshVisibility() end end)
    y = self:AddToggle(p, y, "Floating Quest Item Bar", "Auto-show a movable 1-click bar when you're in a usable quest item's step area.",
        function() return SLG_DB.showItemBar ~= false end,
        function(v) SLG_DB.showItemBar = v; if SLG.ItemBar then SLG.ItemBar:Refresh() end end)
    y = self:AddToggle(p, y, "Also Show Other Zone Quest Items", "Show usable quest items & starters for other incomplete quests in your current zone (off = active/nearby guide step items only).",
        function() return SLG_DB.itemBarScanBags == true end,
        function(v) SLG_DB.itemBarScanBags = v; if SLG.ItemBar then SLG.ItemBar:Refresh() end end)
    y = self:AddToggle(p, y, "Lock Frame Positions", "Prevent accidental dragging of the HUD, Arrow, and Quest Item Bar.",
        function() return SLG_DB.locked end,
        function(v) SLG_DB.locked = v; if SLG.UI then SLG.UI:UpdateHeader() end end)
    y = self:AddToggle(p, y, "TomTom Waypoint Sync", "Mirror the active waypoint to TomTom if installed.",
        function() return SLG_DB.useTomTom end,
        function(v) SLG_DB.useTomTom = v; if SLG.Engine then SLG.Engine:RefreshDynamicWaypoint() end end)

    y = y - 10
    y = AddSection(p, "Sizing & Alerts", "Blue", y)
    y = self:AddStepper(p, y, "HUD Scale", 0.75, 1.40, 0.05,
        function(v) return string.format("%d%%", math.floor(v * 100 + 0.5)) end,
        function() return SLG_DB.hudScale or 1.0 end,
        function(v)
            SLG_DB.hudScale = v
            if SLG.UI and SLG.UI.frame and not (InCombatLockdown and InCombatLockdown()) then
                SLG.UI.frame:SetScale(v)
                if SLG.UI.menu and SLG.UI.menu:IsShown() then SLG.UI:RefreshChapterMenu() end  -- the open Chapters menu follows
            end
        end)
    y = self:AddSlider(p, y, "HUD Opacity", 0.20, 1.00, 0.05,
        function(v) return string.format("%d%%", math.floor(v * 100 + 0.5)) end,
        function() return SLG_DB.hudAlpha or 1.0 end,
        function(v)
            SLG_DB.hudAlpha = v
            if SLG.UI and SLG.UI.ApplyOpacity then SLG.UI:ApplyOpacity() end
        end)
    y = self:AddStepper(p, y, "Arrow Scale", 0.75, 1.50, 0.05,
        function(v) return string.format("%d%%", math.floor(v * 100 + 0.5)) end,
        function() return SLG_DB.arrowScale or 1.0 end,
        function(v)
            SLG_DB.arrowScale = v
            if SLG.Arrow and SLG.Arrow.frame then SLG.Arrow.frame:SetScale(v) end
        end)
    y = self:AddStepper(p, y, "Quest Item Bar Scale", 0.75, 1.50, 0.05,
        function(v) return string.format("%d%%", math.floor(v * 100 + 0.5)) end,
        function() return SLG_DB.itemBarScale or 1.0 end,
        function(v)
            SLG_DB.itemBarScale = v
            if SLG.ItemBar then SLG.ItemBar:ApplyLayout() end
        end)
    y = self:AddStepper(p, y, "Nearby Step Alert", 40, 180, 15,
        function(v) return string.format("%d yd", math.floor(v + 0.5)) end,
        function() return SLG_DB.proximityAlertYd or 95 end,
        function(v) SLG_DB.proximityAlertYd = v end)
    y = self:AddStepper(p, y, "Upcoming Steps Shown", 1, 6, 1,
        function(v) return string.format("%d steps", math.floor(v + 0.5)) end,
        function() return SLG_DB.upcomingCount or 3 end,
        function(v) SLG_DB.upcomingCount = v; if SLG.UI then SLG.UI:RefreshUpcoming() end end)
    y = self:AddKeybind(p, y, "Target Current Step",
        "Targets the NPC or mob for your current guide step. Also available in ESC -> Key Bindings -> Sharpie's Leveling Guide.",
        "CLICK SLG_TargetButton:LeftButton")

    y = y - 8
    local moveBar = MakeActionBtn(p, "Move Quest Item Bar", 170, 24, function()
        if SLG.ItemBar then SLG.ItemBar:ToggleTestMode() end
    end)
    moveBar:SetPoint("TOPLEFT", 0, y)
    local resetPos = MakeActionBtn(p, "Reset Frame Positions", 170, 24, function()
        SLG:ResetPositions()
    end)
    resetPos:SetPoint("LEFT", moveBar, "RIGHT", 10, 0)
end

-- ============================================================================
-- Tab 2: Map Pins & Routes
-- ============================================================================
function Options:BuildRoutesPanel(p)
    local y = 0
    y = AddSection(p, "Map Pins & Navigation", "Teal", y)
    y = self:AddToggle(p, y, "World Map Pins", "Show current step, camps, breadcrumbs & upcoming step pins on the world map.",
        function() return SLG_DB.showMapPins end,
        function(v) SLG_DB.showMapPins = v; if SLG.Pins then SLG.Pins:RefreshVisibility() end end)
    y = self:AddToggle(p, y, "Minimap Pins", "Show active target & camp dots around your minimap.",
        function() return SLG_DB.showMinimapPins end,
        function(v) SLG_DB.showMinimapPins = v; if SLG.Pins then SLG.Pins:RefreshVisibility() end end)
    y = self:AddToggle(p, y, "Saved Fishing Pools", "Show the fishing pools you have fished, on the world map and minimap, on every character.",
        function() return SLG_DB.showFishPools end,
        function(v) SLG_DB.showFishPools = v; if SLG.Pins then SLG.Pins:RefreshVisibility() end end)
    y = self:AddToggle(p, y, "Route Lines on Map", "Draw connecting route lines between your position and step waypoints.",
        function() return SLG_DB.showRoute end,
        function(v) SLG_DB.showRoute = v; if SLG.Pins then SLG.Pins:RefreshVisibility() end end)
    y = self:AddToggle(p, y, "Terrain Walking Routes (Nav)", "Compute road-preferring A* walking paths around terrain obstacles.",
        function() return SLG_DB.useNav end,
        function(v) SLG_DB.useNav = v; if SLG.Nav then SLG.Nav:Plan(SLG.Arrow and SLG.Arrow.currentTarget) end end)
    y = self:AddToggle(p, y, "Flights & Boats in Routes", "Include flight paths, boats, zeppelins and trams in multi-zone routes.",
        function() return SLG_DB.useTravel end,
        function(v) SLG_DB.useTravel = v; if SLG.Nav then SLG.Nav:Plan(SLG.Arrow and SLG.Arrow.currentTarget) end end)
    y = self:AddToggle(p, y, "Blizzard Game Waypoint Marker", "Set the native game map pin on your current objective.",
        function() return SLG_DB.useGameMarker end,
        function(v) SLG_DB.useGameMarker = v; if SLG.Pins then SLG.Pins:RefreshVisibility() end end)
end

-- ============================================================================
-- Tab 3: Automation & Completionist
-- ============================================================================
function Options:BuildAutoPanel(p)
    local y = 0
    y = AddSection(p, "Quest & Trainer Automation (Hold Shift to Bypass)", "Green", y)
    y = self:AddToggle(p, y, "Auto-Accept Guide Quests", "Automatically accept quests listed in the current step.",
        function() return SLG_DB.autoAccept end,
        function(v) SLG_DB.autoAccept = v; if SLG.UI then SLG.UI:UpdateHeader() end end)
    y = self:AddToggle(p, y, "Auto-Turn-In Guide Quests", "Automatically turn in quests listed in the current step.",
        function() return SLG_DB.autoTurnIn end,
        function(v) SLG_DB.autoTurnIn = v; if SLG.UI then SLG.UI:UpdateHeader() end end)
    y = self:AddToggle(p, y, "Auto-Pick Best Gear Judge Reward", "Use Sharpie's Gear Judge scoring to pick the top upgrade reward.",
        function() return SLG_DB.autoReward end,
        function(v) SLG_DB.autoReward = v end)
    y = self:AddToggle(p, y, "Auto-Train Class Spells", "At the guide's class trainer steps, open the trainer and train your class spells, the most useful ones for your talents first, then move on to the next step.",
        function() return SLG_DB.autoTrain end,
        function(v) SLG_DB.autoTrain = v end)
    y = self:AddToggle(p, y, "Save Gold for Riding", "From level 30 until you can ride, buy less important spells only if you keep 100 gold for riding. Your main spells are always bought. Paladins and Warlocks get riding from a quest, so this doesn't affect them.",
        function() return SLG_DB.trainSaveRiding end,
        function(v) SLG_DB.trainSaveRiding = v end)
    y = self:AddToggle(p, y, "Also Train Situational Spells", "Also train spells you rarely need while leveling, like resistance auras. When this is off, the guide tells you in chat which ones it skipped.",
        function() return SLG_DB.trainSituational end,
        function(v) SLG_DB.trainSituational = v end)
    y = self:AddToggle(p, y, "Auto-Fly & Auto-Bind Hearthstone", "Automatically fly to the step's destination or bind at its Innkeeper.",
        function() return SLG_DB.autoFly end,
        function(v) SLG_DB.autoFly = v; SLG_DB.autoBind = v end)

    y = y - 8
    y = AddSection(p, "Leveling Route Mode", "Teal", y)
    y = self:AddToggle(p, y, "Weave Dungeons Into Leveling Guides", "Include Classic & WoW Forever dungeon quest pickups, runs, and turn-ins right inside your 1-60 chapters (per character). Turn OFF for pure solo speedrun.",
        function() return SLG.IncludeDungeons and SLG:IncludeDungeons() end,
        function(v) if SLG.SetIncludeDungeons then SLG:SetIncludeDungeons(v) end end)
    local setupBtn = MakeActionBtn(p, "Open Route Setup Wizard (/slg setup)", 220, 22, function()
        if SLG.UI and SLG.UI.ShowOnboarding then SLG.UI:ShowOnboarding(true) end
    end)
    setupBtn:SetPoint("TOPLEFT", 0, y)
    y = y - 28

    y = y - 4
    y = AddSection(p, "Completionist Behavior", "Purple", y)
    y = self:AddToggle(p, y, "Follow Player Level", "Always show lower/at-level quests; gate higher-level quests until you ding.",
        function() return SLG_DB.compOpts.followLevel ~= false end,
        function(v)
            SLG_DB.compOpts.followLevel = v
            if SLG.Completionist then
                for _, g in ipairs(SLG.Completionist.Guides) do g._dirty = true end
            end
            if SLG.Engine and SLG.Engine.currentGuide and SLG.Engine.currentGuide.pack == "completionist" then
                SLG.Engine:LoadGuide(SLG.Engine.currentGuide.id, false)
            end
        end)
    y = self:AddToggle(p, y, "Hide 100% Completed Zones", "Hide zones where all eligible quests are completed in the Chapters menu.",
        function() return SLG_DB.compOpts.hideDone end,
        function(v) SLG_DB.compOpts.hideDone = v; if SLG.UI then SLG.UI:RebuildChapterList() end end)
    y = self:AddToggle(p, y, "Include Events & PvP in Totals", "Count seasonal holidays, world events and battlegrounds.",
        function() return SLG_DB.compOpts.event end,
        function(v) SLG_DB.compOpts.event = v; if SLG.UI then SLG.UI:RebuildChapterList() end end)
    y = self:AddToggle(p, y, "Include Repeatables in Totals", "Count Craftsman's Writs, Incursions and repeatable turn-ins.",
        function() return SLG_DB.compOpts.repeatable end,
        function(v) SLG_DB.compOpts.repeatable = v; if SLG.UI then SLG.UI:RebuildChapterList() end end)
end

-- ============================================================================
-- Tab 4: Profiles
-- ============================================================================
function Options:BuildProfilesPanel(p)
    local y = 0
    y = AddSection(p, "Active Character Profile", "Gold", y)

    local info = p:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    info:SetPoint("TOPLEFT", 0, y)
    info:SetPoint("RIGHT", 0, 0)
    info:SetJustifyH("LEFT")
    info:SetTextColor(unpack(T.Text))
    p.infoFS = info
    y = y - 22

    local charBtn = MakeActionBtn(p, "Use Character-Specific Profile", 210, 22, function()
        SLG:SetProfile(SLG:GetCharKey())
    end)
    charBtn:SetPoint("TOPLEFT", 0, y)
    p.charBtn = charBtn

    local resetBtn = MakeActionBtn(p, "Reset Profile", 110, 22, function()
        SLG:ResetProfile()
    end)
    resetBtn:SetPoint("LEFT", charBtn, "RIGHT", 8, 0)
    y = y - 34

    y = AddSection(p, "Create New Profile", "Blue", y)
    local eb = CreateFrame("EditBox", "SLG_NewProfileEditBox", p, "BackdropTemplate")
    eb:SetSize(250, 22)
    eb:SetPoint("TOPLEFT", 0, y)
    eb:SetAutoFocus(false)
    eb:SetFontObject("GameFontHighlightSmall")
    eb:SetTextInsets(6, 6, 0, 0)
    eb:SetBackdrop({ bgFile = "Interface\\Buttons\\WHITE8X8", edgeFile = "Interface\\Buttons\\WHITE8X8", edgeSize = 1 })
    eb:SetBackdropColor(0.04, 0.04, 0.06, 0.95)
    eb:SetBackdropBorderColor(1, 1, 1, 0.16)
    eb:SetScript("OnEscapePressed", function(self) self:ClearFocus() end)
    eb:SetScript("OnEnterPressed", function(self)
        local txt = self:GetText()
        if txt and txt ~= "" then
            SLG:SetProfile(txt)
            self:SetText("")
        end
        self:ClearFocus()
    end)

    local createBtn = MakeActionBtn(p, "Create & Switch", 120, 22, function()
        local txt = eb:GetText()
        if txt and txt ~= "" then
            SLG:SetProfile(txt)
            eb:SetText("")
            eb:ClearFocus()
        end
    end)
    createBtn:SetPoint("LEFT", eb, "RIGHT", 8, 0)
    y = y - 34

    y = AddSection(p, "Saved Profiles (Click to Switch)", "Teal", y)
    local listFrame = CreateFrame("Frame", nil, p)
    listFrame:SetPoint("TOPLEFT", 0, y)
    listFrame:SetPoint("BOTTOMRIGHT", 0, 0)
    p.listFrame = listFrame
    p.profileRows = {}
    self.profPanel = p
end

function Options:RefreshProfilesList()
    local p = self.profPanel
    if not p then return end
    local curName = SLG:GetProfileName()
    local charKey = SLG:GetCharKey()
    local Hex = SLG.UI.Hex
    p.infoFS:SetText(string.format("Character: %s%s|r   ·   Profile: %s%s|r",
        Hex(T.Value), charKey, Hex(T.Section.Green), curName))

    for _, r in ipairs(p.profileRows) do r:Hide() end
    local names = SLG:GetProfileNames()
    local y = 0
    for i, pname in ipairs(names) do
        local row = p.profileRows[i]
        if not row then
            row = CreateFrame("Frame", nil, p.listFrame, "BackdropTemplate")
            row:SetSize(WIN_W - PAD * 2, 24)
            row:SetBackdrop({ bgFile = "Interface\\Buttons\\WHITE8X8", edgeFile = "Interface\\Buttons\\WHITE8X8", edgeSize = 1 })
            row:SetBackdropBorderColor(unpack(T.Edge))
            local bar = row:CreateTexture(nil, "ARTWORK")
            bar:SetColorTexture(T.Accent[1], T.Accent[2], T.Accent[3], 1)
            bar:SetWidth(2)
            bar:SetPoint("TOPLEFT", 1, -1)
            bar:SetPoint("BOTTOMLEFT", 1, 1)
            row.bar = bar

            local sel = CreateFrame("Button", nil, row)
            sel:SetPoint("TOPLEFT", 6, 0)
            sel:SetPoint("BOTTOMRIGHT", -104, 0)
            local fs = sel:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
            fs:SetAllPoints()
            fs:SetJustifyH("LEFT")
            fs:SetWordWrap(false)
            row.sel = sel
            row.fs = fs

            local copyBtn = MakeActionBtn(row, "Copy", 44, 18, function() end)
            copyBtn:SetPoint("RIGHT", -52, 0)
            row.copyBtn = copyBtn

            local delBtn = MakeActionBtn(row, "Del", 40, 18, function() end)
            delBtn:SetPoint("RIGHT", -6, 0)
            row.delBtn = delBtn

            p.profileRows[i] = row
        end
        row:ClearAllPoints()
        row:SetPoint("TOPLEFT", 0, y)
        local isCur = (pname == curName)
        row.bar:SetShown(isCur)
        if isCur then
            row:SetBackdropColor(T.Accent[1] * 0.20, T.Accent[2] * 0.20, T.Accent[3] * 0.20, 0.85)
            row.fs:SetTextColor(unpack(T.Accent))
            row.fs:SetText(pname .. "  (Active)")
        else
            row:SetBackdropColor(T.Panel[1], T.Panel[2], T.Panel[3], 0.55)
            row.fs:SetTextColor(unpack(T.Text))
            row.fs:SetText(pname)
        end
        row.sel:SetScript("OnClick", function()
            if not isCur then SLG:SetProfile(pname) end
        end)
        row.copyBtn:SetShown(not isCur)
        row.copyBtn:SetScript("OnClick", function() SLG:CopyProfile(pname) end)
        row.delBtn:SetShown(pname ~= "Default")
        row.delBtn:SetScript("OnClick", function() SLG:DeleteProfile(pname) end)
        row:Show()
        y = y - 27
    end
end

function Options:SelectTab(tabId)
    self.activeTab = tabId
    for id, tb in pairs(self.tabs) do
        tb:SetActive(id == tabId)
    end
    for id, panel in pairs(self.panels) do
        panel:SetShown(id == tabId)
    end
    self:Refresh()
end

function Options:Refresh()
    if not self.frame then return end
    self.frame.subFS:SetText("Profile: " .. SLG:GetProfileName() .. "  ·  " .. SLG:GetCharKey())
    for _, r in ipairs(self.refreshables) do
        r:Refresh()
    end
    self:RefreshProfilesList()
end

function Options:Toggle(openProfiles)
    if not self.frame then return end
    if openProfiles then
        self:SelectTab("profiles")
        self.frame:Show()
        return
    end
    if self.frame:IsShown() then
        self.frame:Hide()
    else
        self:Refresh()
        self.frame:Show()
    end
end
