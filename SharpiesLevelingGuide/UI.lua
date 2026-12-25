-- ============================================================================
-- Sharpie's Leveling Guide — UI.lua
-- Compact HUD in Sharpie's Gear Judge's look (class-colour accent, flat dark window, section titles with an accent
-- line): chapter switcher, sticky goals, safe-level warning and a 1-click secure action button.
-- Copyright (c) 2026 SuperSharpie. All Rights Reserved.
-- ============================================================================

local _, SLG = ...
local UI = {}
SLG.UI = UI

local HUD_W = 310
local PAD = 12
local HEADER_H = 44
local FOOTER_H = 26
local ACTION_H = 24
local LINE_W = 120

-- ============================================================================
-- Theme: Gear Judge's own when it is loaded, otherwise the same values here
-- ============================================================================
local T

local function BuildTheme()
    local M = _G.MSC
    if M and type(M.Theme) == "table" and M.Theme.Accent and M.Theme.Section then return M.Theme end
    local t = {
        Accent = { 0.93, 0.45, 0.68 },
        Value  = { 0.96, 0.64, 0.80 },
        Text   = { 0.92, 0.92, 0.92 },
        Muted  = { 0.55, 0.55, 0.58 },
        Window = { 0.06, 0.06, 0.08, 0.93 },
        Panel  = { 0.10, 0.10, 0.12, 0.80 },
        Edge   = { 1, 1, 1, 0.08 },
        Section = {
            Gold   = { 1.00, 0.80, 0.30 },
            Red    = { 1.00, 0.45, 0.42 },
            Green  = { 0.45, 0.88, 0.45 },
            Purple = { 0.72, 0.56, 1.00 },
            Blue   = { 0.42, 0.68, 1.00 },
            Teal   = { 0.35, 0.88, 0.82 },
        },
    }
    local _, class = UnitClass("player")
    local c = class and RAID_CLASS_COLORS and RAID_CLASS_COLORS[class]
    if c then
        t.Accent = { c.r, c.g, c.b }
        t.Value = { c.r + (1 - c.r) * 0.4, c.g + (1 - c.g) * 0.4, c.b + (1 - c.b) * 0.4 }
    end
    return t
end

function SLG.GetTheme()
    T = T or BuildTheme()
    return T
end

-- Gear Judge 3.12.0+ restyles stock scrollbars to its flat slim look; without it they stay as they are
function UI.SkinScroll(sf)
    local Skin = _G.MSC and _G.MSC.Skin
    if Skin and Skin.ScrollBar and (not Skin.Enabled or Skin.Enabled()) then pcall(Skin.ScrollBar, sf) end
end

local function Hex(c)
    return string.format("|cff%02x%02x%02x", math.floor(c[1] * 255 + 0.5), math.floor(c[2] * 255 + 0.5), math.floor(c[3] * 255 + 0.5))
end
UI.Hex = Hex

-- Flat window: dark fill, faint edge, accent stripe along the top (Gear Judge's main window)
local function SkinWindow(f)
    f:SetBackdrop({ bgFile = "Interface\\Buttons\\WHITE8X8", edgeFile = "Interface\\Buttons\\WHITE8X8", edgeSize = 1 })
    f:SetBackdropColor(unpack(T.Window))
    f:SetBackdropBorderColor(unpack(T.Edge))
    local stripe = f:CreateTexture(nil, "ARTWORK")
    stripe:SetColorTexture(T.Accent[1], T.Accent[2], T.Accent[3], 1)
    stripe:SetHeight(2)
    stripe:SetPoint("TOPLEFT", 1, -1)
    stripe:SetPoint("TOPRIGHT", -1, -1)
    f.stripe = stripe
end
UI.SkinWindow = SkinWindow

local function Hairline(parent)
    local t = parent:CreateTexture(nil, "BORDER")
    t:SetColorTexture(unpack(T.Edge))
    t:SetHeight(1)
    return t
end
UI.Hairline = Hairline

-- Section title: upper case in its section colour, accent line under it (MSC.StyleHeading)
local function Heading(parent, color)
    local fs = parent:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    local c = T.Section[color] or T.Section.Gold
    fs:SetTextColor(c[1], c[2], c[3])
    local line = parent:CreateTexture(nil, "ARTWORK")
    line:SetColorTexture(T.Accent[1], T.Accent[2], T.Accent[3], 0.5)
    line:SetHeight(1)
    line:SetWidth(LINE_W)
    line:SetPoint("TOPLEFT", fs, "BOTTOMLEFT", 0, -4)
    fs.line = line
    function fs:SetHeading(text, col)
        local cc = T.Section[col or color] or T.Section.Gold
        self:SetTextColor(cc[1], cc[2], cc[3])
        self:SetText(string.upper(text or ""))
    end
    return fs
end
UI.Heading = Heading

-- Plain text button that lights up in the accent colour (Gear Judge's close button)
local function TextButton(parent, label, tip)
    local b = CreateFrame("Button", nil, parent)
    b:SetSize(20, 20)
    local t = b:CreateFontString(nil, "OVERLAY", "GameFontHighlightLarge")
    t:SetPoint("CENTER")
    t:SetText(label)
    t:SetTextColor(0.65, 0.65, 0.68)
    b.text = t
    b:SetScript("OnEnter", function(self)
        self.text:SetTextColor(unpack(T.Accent))
        if tip then
            GameTooltip:SetOwner(self, "ANCHOR_TOP")
            GameTooltip:SetText(tip, 1, 1, 1)
            GameTooltip:Show()
        end
    end)
    b:SetScript("OnLeave", function(self)
        self.text:SetTextColor(0.65, 0.65, 0.68)
        GameTooltip:Hide()
    end)
    return b
end
UI.TextButton = TextButton

-- Guide prose colour tokens -> hex
local function FormatProse(s)
    if not s then return "" end
    s = string.gsub(s, "|cSLG_NPC_", "|cff44ddff")
    s = string.gsub(s, "|cSLG_MOB_", "|cffff7369")
    s = string.gsub(s, "|cSLG_WARN_", "|cffffcc4d")
    s = string.gsub(s, "|cSLG_LOOT_", "|cffb88fff")
    s = string.gsub(s, "|cSLG_OBJ_", "|cff73e673")
    return s
end

local TEX_DONE = "Interface\\RaidFrame\\ReadyCheck-Ready"
local TEX_OPEN = "Interface\\Buttons\\UI-CheckBox-Up"
local TEX_HL   = "Interface\\Buttons\\UI-CheckBox-Highlight"

-- ============================================================================
-- HUD
-- ============================================================================
function UI:Init()
    SLG.GetTheme()

    local f = CreateFrame("Frame", "SLG_MainFrame", UIParent, "BackdropTemplate")
    f:SetSize(HUD_W, 220)
    SkinWindow(f)
    local function StartDrag()
        if SLG_DB.locked then return end
        if InCombatLockdown and InCombatLockdown() then return end
        f._dragging = true
        f:StartMoving()
    end
    local function StopDrag()
        if not f._dragging then return end
        f._dragging = false
        f:StopMovingOrSizing()
        local p, _, rp, x, y = f:GetPoint()
        SLG_DB.hudPoint = { p, "UIParent", rp, math.floor(x + 0.5), math.floor(y + 0.5) }
    end
    f._startDrag = StartDrag
    f._stopDrag = StopDrag

    f:SetClampedToScreen(true)
    f:SetMovable(true)
    f:EnableMouse(true)
    f:RegisterForDrag("LeftButton")
    f:SetScript("OnDragStart", StartDrag)
    f:SetScript("OnDragStop", StopDrag)
    f:SetScript("OnMouseUp", function() if f._dragging then StopDrag() end end)

    local pt = SLG_DB.hudPoint or { "TOPRIGHT", "UIParent", "TOPRIGHT", -40, -180 }
    f:SetPoint(pt[1], UIParent, pt[3], pt[4], pt[5])
    f:SetScale(SLG_DB.hudScale or 1.0)
    self.frame = f
    self:ApplyOpacity()

    -- Header: chapter name in the accent colour (click to open Chapters, drag anywhere to move HUD)
    local titleBtn = CreateFrame("Button", nil, f)
    titleBtn:SetPoint("TOPLEFT", PAD, -9)
    titleBtn:SetPoint("TOPRIGHT", -104, -9)
    titleBtn:SetHeight(16)
    titleBtn:RegisterForDrag("LeftButton")
    titleBtn:SetScript("OnDragStart", function(b) b._dragged = true; StartDrag() end)
    titleBtn:SetScript("OnDragStop", function(b) StopDrag(); b._dragged = false end)
    local titleFS = titleBtn:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    titleFS:SetAllPoints()
    titleFS:SetJustifyH("LEFT")
    titleFS:SetWordWrap(false)
    titleFS:SetTextColor(unpack(T.Accent))
    f.titleFS = titleFS
    titleBtn:SetScript("OnClick", function(b)
        if b._dragged then b._dragged = false; return end
        self:ToggleChapterMenu()
    end)

    local subFS = f:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    subFS:SetPoint("TOPLEFT", titleFS, "BOTTOMLEFT", 0, -3)
    subFS:SetPoint("RIGHT", f, "RIGHT", -PAD, 0)
    subFS:SetJustifyH("LEFT")
    subFS:SetTextColor(unpack(T.Muted))
    f.subFS = subFS

    local optBtn = TextButton(f, "*", "Options & Profiles (/slg options)")
    optBtn:SetPoint("TOPRIGHT", -8, -7)
    optBtn:SetScript("OnClick", function()
        if SLG.Options then SLG.Options:Toggle() end
    end)
    local menuBtn = TextButton(f, "=", "Chapters")
    menuBtn:SetPoint("RIGHT", optBtn, "LEFT", -2, 0)
    menuBtn:SetScript("OnClick", function() self:ToggleChapterMenu() end)
    local nextBtn = TextButton(f, ">", "Next step / skip (Shift-click: resume frontier)")
    nextBtn:SetPoint("RIGHT", menuBtn, "LEFT", -2, 0)
    nextBtn:SetScript("OnClick", function()
        if IsShiftKeyDown and IsShiftKeyDown() then
            SLG.Engine:ResumeFrontier()
        else
            SLG.Engine:AdvanceStep(true)
        end
    end)
    local prevBtn = TextButton(f, "<", "Step back 1 step")
    prevBtn:SetPoint("RIGHT", nextBtn, "LEFT", -2, 0)
    prevBtn:SetScript("OnClick", function() SLG.Engine:PreviousStep() end)

    local hdrLine = Hairline(f)
    hdrLine:SetPoint("TOPLEFT", 1, -HEADER_H)
    hdrLine:SetPoint("TOPRIGHT", -1, -HEADER_H)

    -- Sticky section (chapter intro and #completewith background goals)
    local sticky = CreateFrame("Frame", nil, f)
    sticky:SetPoint("TOPLEFT", PAD, -(HEADER_H + 10))
    sticky:SetPoint("TOPRIGHT", -PAD, -(HEADER_H + 10))
    sticky:SetHeight(1)
    sticky.head = Heading(sticky, "Gold")
    sticky.head:SetPoint("TOPLEFT", 0, 0)
    local stickyFS = sticky:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    stickyFS:SetPoint("TOPLEFT", sticky.head, "BOTTOMLEFT", 0, -10)
    stickyFS:SetPoint("RIGHT", sticky, "RIGHT", 0, 0)
    stickyFS:SetJustifyH("LEFT")
    stickyFS:SetSpacing(2)
    stickyFS:SetTextColor(0.75, 0.75, 0.78)
    sticky.fs = stickyFS
    local stickyObjBox = CreateFrame("Frame", nil, sticky)
    stickyObjBox:SetPoint("TOPLEFT", stickyFS, "BOTTOMLEFT", 0, -4)
    stickyObjBox:SetPoint("RIGHT", sticky, "RIGHT", 0, 0)
    stickyObjBox:SetHeight(1)
    sticky.objBox = stickyObjBox
    sticky.rows = {}
    f.stickyBox = sticky

    -- Current step section
    local body = CreateFrame("Frame", nil, f)
    body:SetPoint("TOPLEFT", sticky, "BOTTOMLEFT", 0, -10)
    body:SetPoint("TOPRIGHT", sticky, "BOTTOMRIGHT", 0, -10)
    body:SetHeight(1)
    f.body = body
    body.head = Heading(body, "Blue")
    body.head:SetPoint("TOPLEFT", 0, 0)
    body.head:SetHeading("Now", "Blue")

    local proseFS = body:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
    proseFS:SetPoint("TOPLEFT", body.head, "BOTTOMLEFT", 0, -10)
    proseFS:SetPoint("RIGHT", body, "RIGHT", 0, 0)
    proseFS:SetJustifyH("LEFT")
    proseFS:SetSpacing(3)
    proseFS:SetTextColor(unpack(T.Text))
    f.proseFS = proseFS

    local aoeBox = CreateFrame("Button", nil, body, "BackdropTemplate")
    aoeBox:SetPoint("TOPLEFT", proseFS, "BOTTOMLEFT", 0, -6)
    aoeBox:SetPoint("RIGHT", body, "RIGHT", 0, 0)
    aoeBox:SetHeight(20)
    aoeBox:SetBackdrop({
        bgFile = "Interface\\Buttons\\WHITE8x8",
        edgeFile = "Interface\\Buttons\\WHITE8x8",
        edgeSize = 1,
    })
    aoeBox:SetBackdropColor(0.18, 0.06, 0.06, 0.85)
    aoeBox:SetBackdropBorderColor(0.85, 0.30, 0.30, 0.65)
    aoeBox:RegisterForClicks("LeftButtonUp")
    local warnFS = aoeBox:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    warnFS:SetPoint("TOPLEFT", aoeBox, "TOPLEFT", 7, -5)
    warnFS:SetPoint("RIGHT", aoeBox, "RIGHT", -7, 0)
    warnFS:SetJustifyH("LEFT")
    warnFS:SetSpacing(2)
    warnFS:SetTextColor(unpack(T.Section.Red))
    aoeBox.fs = warnFS
    aoeBox:SetScript("OnEnter", function(self)
        local c = self._check
        if not c or not c.rows then return end
        GameTooltip:SetOwner(self, "ANCHOR_LEFT")
        local hc = (c.severity == "green") and T.Section.Green
            or ((c.severity == "yellow") and T.Section.Gold or T.Section.Red)
        GameTooltip:AddLine(c.header or "AoE Camp Readiness", hc[1], hc[2], hc[3])
        for _, r in ipairs(c.rows) do
            local rc = (r.sev == "green") and T.Section.Green
                or ((r.sev == "yellow") and T.Section.Gold or T.Section.Red)
            GameTooltip:AddDoubleLine(r.label, r.value, 0.80, 0.82, 0.86, rc[1], rc[2], rc[3])
        end
        if c.tip and c.tip ~= "" then
            GameTooltip:AddLine(" ")
            GameTooltip:AddLine(c.tip, 0.90, 0.90, 0.92, true)
        end
        if c.canOpenSGJ then
            GameTooltip:AddLine("Click to open Sharpie's Gear Judge (Roadmap & upgrades)", 0.30, 0.80, 1.0)
        end
        GameTooltip:Show()
    end)
    aoeBox:SetScript("OnLeave", function() GameTooltip:Hide() end)
    aoeBox:SetScript("OnClick", function(self)
        local c = self._check
        if c and c.canOpenSGJ and _G.MSC and _G.MSC.ToggleMainMenu then
            pcall(_G.MSC.ToggleMainMenu)
        end
    end)
    aoeBox:Hide()
    f.aoeBox = aoeBox
    f.warnFS = warnFS

    local objBox = CreateFrame("Frame", nil, body)
    objBox:SetPoint("TOPLEFT", proseFS, "BOTTOMLEFT", 0, -6)
    objBox:SetPoint("RIGHT", body, "RIGHT", 0, 0)
    objBox:SetHeight(1)
    f.objBox = objBox
    f.objRows = {}

    -- Footer: hairline, move hint left, XP/hr right (Gear Judge's profile / score footer)
    local footLine = Hairline(f)
    footLine:SetPoint("BOTTOMLEFT", PAD, FOOTER_H)
    footLine:SetPoint("BOTTOMRIGHT", -PAD, FOOTER_H)
    local hint = f:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    hint:SetPoint("BOTTOMLEFT", PAD, 8)
    hint:SetTextColor(0.4, 0.4, 0.42)
    f.hintFS = hint

    -- 1-click swap-back button (bottom-left footer): jumps right back between Leveling <-> Professions!
    local swapBtn = CreateFrame("Button", nil, f)
    swapBtn:SetPoint("BOTTOMLEFT", PAD, 4)
    swapBtn:SetSize(172, 18)
    swapBtn:RegisterForClicks("LeftButtonUp")
    swapBtn:RegisterForDrag("LeftButton")
    swapBtn:SetScript("OnDragStart", function(b) b._dragged = true; StartDrag() end)
    swapBtn:SetScript("OnDragStop", function(b) StopDrag(); b._dragged = false end)
    local swapFS = swapBtn:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    swapFS:SetAllPoints()
    swapFS:SetJustifyH("LEFT")
    swapFS:SetWordWrap(false)
    swapBtn.fs = swapFS
    swapBtn:SetScript("OnEnter", function(b)
        b.fs:SetTextColor(unpack(T.Accent))
        if b.tipText then
            GameTooltip:SetOwner(b, "ANCHOR_TOPLEFT")
            GameTooltip:SetText(b.tipText, 1, 1, 1)
            GameTooltip:AddLine("Click to swap · or type /slg swap", 0.65, 0.65, 0.68)
            GameTooltip:Show()
        end
    end)
    swapBtn:SetScript("OnLeave", function(b)
        if b.prominent then
            b.fs:SetTextColor(unpack(T.Value))
        else
            b.fs:SetTextColor(unpack(T.Muted))
        end
        GameTooltip:Hide()
    end)
    swapBtn:SetScript("OnClick", function(b)
        if b._dragged then b._dragged = false; return end
        if SLG.Engine then SLG.Engine:SwapBackGuide() end
    end)
    swapBtn:Hide()
    f.swapBtn = swapBtn

    local xpFS = f:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    xpFS:SetPoint("BOTTOMRIGHT", -PAD, 8)
    xpFS:SetJustifyH("RIGHT")
    f.xpFS = xpFS

    -- 1-click Shopping List button (bottom-right footer when a Profession guide is active!)
    local shopBtn = CreateFrame("Button", "SLG_ShopButton", f, "BackdropTemplate")
    shopBtn:SetPoint("BOTTOMRIGHT", -PAD, 4)
    shopBtn:SetSize(82, 18)
    shopBtn:SetBackdrop({ bgFile = "Interface\\Buttons\\WHITE8X8", edgeFile = "Interface\\Buttons\\WHITE8X8", edgeSize = 1 })
    shopBtn:SetBackdropColor(T.Accent[1] * 0.16, T.Accent[2] * 0.16, T.Accent[3] * 0.16, 0.90)
    shopBtn:SetBackdropBorderColor(T.Accent[1] * 0.55, T.Accent[2] * 0.55, T.Accent[3] * 0.55, 0.95)
    shopBtn:RegisterForClicks("LeftButtonUp")
    shopBtn:RegisterForDrag("LeftButton")
    shopBtn:SetScript("OnDragStart", function(b) b._dragged = true; StartDrag() end)
    shopBtn:SetScript("OnDragStop", function(b) StopDrag(); b._dragged = false end)
    local shopFS = shopBtn:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    shopFS:SetAllPoints()
    shopFS:SetJustifyH("CENTER")
    shopFS:SetTextColor(unpack(T.Section.Gold))
    shopFS:SetText("Shop List")
    shopBtn.fs = shopFS
    shopBtn:SetScript("OnEnter", function(b)
        b:SetBackdropColor(T.Accent[1] * 0.28, T.Accent[2] * 0.28, T.Accent[3] * 0.28, 0.95)
        b:SetBackdropBorderColor(unpack(T.Accent))
        GameTooltip:SetOwner(b, "ANCHOR_TOPRIGHT")
        GameTooltip:SetText("Profession Shopping List", unpack(T.Section.Gold))
        GameTooltip:AddLine("Click to view AH & Vendor mats needed (or /slg shop)", 0.78, 0.78, 0.80, true)
        GameTooltip:Show()
    end)
    shopBtn:SetScript("OnLeave", function(b)
        b:SetBackdropColor(T.Accent[1] * 0.16, T.Accent[2] * 0.16, T.Accent[3] * 0.16, 0.90)
        b:SetBackdropBorderColor(T.Accent[1] * 0.55, T.Accent[2] * 0.55, T.Accent[3] * 0.55, 0.95)
        GameTooltip:Hide()
    end)
    shopBtn:SetScript("OnClick", function(b)
        if b._dragged then b._dragged = false; return end
        self:ToggleShoppingList()
    end)
    shopBtn:Hide()
    f.shopBtn = shopBtn

    -- 1-click Profession Mode toggle ("As You Go" vs "AH Power") right beside Shop List on dynamic crafting guides!
    local profModeBtn = CreateFrame("Button", "SLG_ProfModeButton", f, "BackdropTemplate")
    profModeBtn:SetPoint("RIGHT", shopBtn, "LEFT", -4, 0)
    profModeBtn:SetSize(74, 18)
    profModeBtn:SetBackdrop({ bgFile = "Interface\\Buttons\\WHITE8X8", edgeFile = "Interface\\Buttons\\WHITE8X8", edgeSize = 1 })
    profModeBtn:SetBackdropColor(0.08, 0.14, 0.10, 0.92)
    profModeBtn:SetBackdropBorderColor(0.35, 0.75, 0.45, 0.75)
    profModeBtn:RegisterForClicks("LeftButtonUp")
    profModeBtn:RegisterForDrag("LeftButton")
    profModeBtn:SetScript("OnDragStart", function(b) b._dragged = true; StartDrag() end)
    profModeBtn:SetScript("OnDragStop", function(b) StopDrag(); b._dragged = false end)
    local pmFS = profModeBtn:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    pmFS:SetAllPoints()
    pmFS:SetJustifyH("CENTER")
    pmFS:SetText("As You Go")
    profModeBtn.fs = pmFS
    profModeBtn:SetScript("OnEnter", function(b)
        local isLvl = SLG.Professions and SLG.Professions:IsLevelingMode()
        GameTooltip:SetOwner(b, "ANCHOR_TOPRIGHT")
        GameTooltip:SetText("Profession Guide Mode", unpack(T.Section.Gold))
        GameTooltip:AddLine("Current: " .. (isLvl and "As You Go (Leveling)" or "Power-Level (AH)"), 1, 1, 1)
        GameTooltip:AddLine(" ")
        GameTooltip:AddLine("As You Go: level-paced brackets, shows what you can craft right now from bags & next wearable gear — no giant mat wall.", 0.45, 0.88, 0.45, true)
        GameTooltip:AddLine("Power-Level (AH): full AH-optimized buyout checklist for powering 1-300 in town.", 1.0, 0.80, 0.30, true)
        GameTooltip:AddLine("Click to switch · or type /slg prof mode", 0.60, 0.60, 0.64)
        GameTooltip:Show()
    end)
    profModeBtn:SetScript("OnLeave", function() GameTooltip:Hide() end)
    profModeBtn:SetScript("OnClick", function(b)
        if b._dragged then b._dragged = false; return end
        if SLG.Professions then SLG.Professions:ToggleMode() end
    end)
    profModeBtn:Hide()
    f.profModeBtn = profModeBtn

    -- Secure 1-click action button (target NPC / use item / cast / hearth): quiet panel with an accent bar
    local actBtn = CreateFrame("Button", "SLG_ActionButton", f, "SecureActionButtonTemplate,BackdropTemplate")
    actBtn:SetPoint("BOTTOMLEFT", PAD, FOOTER_H + 8)
    actBtn:SetPoint("BOTTOMRIGHT", -PAD, FOOTER_H + 8)
    actBtn:SetHeight(ACTION_H)
    actBtn:RegisterForClicks("AnyUp", "AnyDown")
    actBtn:SetBackdrop({ bgFile = "Interface\\Buttons\\WHITE8X8", edgeFile = "Interface\\Buttons\\WHITE8X8", edgeSize = 1 })
    actBtn:SetBackdropColor(unpack(T.Panel))
    actBtn:SetBackdropBorderColor(unpack(T.Edge))
    local bar = actBtn:CreateTexture(nil, "ARTWORK")
    bar:SetColorTexture(T.Accent[1], T.Accent[2], T.Accent[3], 1)
    bar:SetWidth(2)
    bar:SetPoint("TOPLEFT", 1, -1)
    bar:SetPoint("BOTTOMLEFT", 1, 1)
    local actFS = actBtn:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    actFS:SetPoint("LEFT", 10, 0)
    actFS:SetPoint("RIGHT", -8, 0)
    actFS:SetJustifyH("LEFT")
    actFS:SetTextColor(unpack(T.Value))
    actBtn.fs = actFS
    actBtn:SetScript("OnEnter", function(b) b:SetBackdropColor(1, 1, 1, 0.08) end)
    actBtn:SetScript("OnLeave", function(b) b:SetBackdropColor(unpack(T.Panel)) end)
    actBtn:Hide()
    f.actBtn = actBtn

    -- Dedicated keybindable secure target button (Bindings.xml: CLICK SLG_TargetButton:LeftButton)
    local tgtBtn = CreateFrame("Button", "SLG_TargetButton", UIParent, "SecureActionButtonTemplate")
    tgtBtn:RegisterForClicks("AnyUp", "AnyDown")
    tgtBtn:SetAttribute("type", "macro")
    tgtBtn:SetAttribute("macrotext", "")
    self.targetBtn = tgtBtn

    -- Defer secure attribute changes, HUD resizes and show/hide out of combat lockdown: the secure action button is
    -- anchored to this frame, so moving, resizing or hiding it in combat is blocked.
    local combatF = CreateFrame("Frame")
    combatF:RegisterEvent("PLAYER_REGEN_ENABLED")
    combatF:RegisterEvent("UPDATE_BINDINGS")
    combatF:SetScript("OnEvent", function(_, event)
        if event == "UPDATE_BINDINGS" then
            self:RefreshActionButtonLabel()
            if SLG.Options and SLG.Options.frame and SLG.Options.frame:IsShown() then
                SLG.Options:Refresh()
            end
            return
        end
        if self.hasPendingAction then
            self.hasPendingAction = nil
            local spec = self.pendingAction
            self.pendingAction = nil
            self:ApplyActionButton(spec)
        end
        if self.hasPendingTarget then
            self.hasPendingTarget = nil
            local m = self.pendingTargetMacro
            self.pendingTargetMacro = nil
            self:ApplyTargetMacro(m)
        end
        if self.pendingHeight then
            local h = self.pendingHeight
            self.pendingHeight = nil
            f:SetHeight(h)
        end
        if self.pendingVisibility then
            self.pendingVisibility = nil
            self:RefreshVisibility()
        end
    end)

    self:BuildUpcomingBox()
    self:BuildChapterMenu()
    self:BuildShoppingList()
    self:RefreshVisibility()
    self:Refresh()
    -- RestedXP/Zygor-style first-run Route Setup onboarding panel (once per character, below L60)
    if SLG_CharDB and not SLG_CharDB.onboarded and (UnitLevel("player") or 1) < 60 then
        if C_Timer and C_Timer.After then
            C_Timer.After(0.5, function()
                if SLG_CharDB and not SLG_CharDB.onboarded then
                    self:ShowOnboarding(false)
                end
            end)
        else
            self:ShowOnboarding(false)
        end
    end
end

-- ============================================================================
-- Upcoming Steps Under-Box (compact preview right below the main HUD!)
-- ============================================================================
local function StripColors(s)
    if not s then return "" end
    s = FormatProse(s)
    s = string.gsub(s, "|c%x%x%x%x%x%x%x%x", "")
    s = string.gsub(s, "|r", "")
    s = string.gsub(s, "\n", " · ")
    return s
end

local function SummarizeStep(step, stepIdx)
    if not step then return "" end
    local parts = {}
    for aIdx, act in ipairs(step.actions or {}) do
        local _, lbl = SLG.Engine:EvalAction(act, stepIdx, aIdx)
        local clean = StripColors(lbl)
        if clean ~= "" then
            table.insert(parts, clean)
            if #parts >= 2 then break end
        end
    end
    if #parts > 0 then
        local txt = table.concat(parts, " · ")
        if step.actions and #step.actions > 2 then
            txt = txt .. string.format(" (+%d)", #step.actions - 2)
        end
        return txt
    end
    if step.notes and step.notes[1] then
        return StripColors(step.notes[1])
    end
    return step.target and ("Talk to " .. step.target) or "Next step"
end

function UI:BuildUpcomingBox()
    local f = self.frame
    if not f then return end

    local box = CreateFrame("Frame", "SLG_UpcomingFrame", f, "BackdropTemplate")
    box:SetWidth(HUD_W)
    box:SetHeight(24)
    box:SetPoint("TOPLEFT", f, "BOTTOMLEFT", 0, -4)
    box:SetBackdrop({ bgFile = "Interface\\Buttons\\WHITE8X8", edgeFile = "Interface\\Buttons\\WHITE8X8", edgeSize = 1 })
    box:SetBackdropColor(T.Window[1], T.Window[2], T.Window[3], 0.90)
    box:SetBackdropBorderColor(unpack(T.Edge))
    box:EnableMouse(true)
    box:RegisterForDrag("LeftButton")
    box:SetScript("OnDragStart", function() if f._startDrag then f._startDrag() end end)
    box:SetScript("OnDragStop", function() if f._stopDrag then f._stopDrag() end end)

    -- Header button: click to collapse/expand, drag to move HUD
    local hdr = CreateFrame("Button", nil, box)
    hdr:SetPoint("TOPLEFT", PAD, -4)
    hdr:SetPoint("TOPRIGHT", -PAD, -4)
    hdr:SetHeight(16)
    hdr:RegisterForClicks("LeftButtonUp")
    hdr:RegisterForDrag("LeftButton")
    hdr:SetScript("OnDragStart", function(b) b._dragged = true; if f._startDrag then f._startDrag() end end)
    hdr:SetScript("OnDragStop", function(b) if f._stopDrag then f._stopDrag() end; b._dragged = false end)

    local hdrFS = hdr:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    hdrFS:SetPoint("LEFT", 0, 0)
    hdrFS:SetText("UP NEXT")
    hdrFS:SetTextColor(unpack(T.Section.Gold))
    box.hdrFS = hdrFS

    local togFS = hdr:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    togFS:SetPoint("RIGHT", 0, 0)
    togFS:SetText("-")
    togFS:SetTextColor(unpack(T.Muted))
    box.togFS = togFS

    local hdrLine = box:CreateTexture(nil, "ARTWORK")
    hdrLine:SetColorTexture(T.Accent[1], T.Accent[2], T.Accent[3], 0.35)
    hdrLine:SetHeight(1)
    hdrLine:SetPoint("TOPLEFT", PAD, -21)
    hdrLine:SetPoint("TOPRIGHT", -PAD, -21)
    box.hdrLine = hdrLine

    hdr:SetScript("OnEnter", function()
        togFS:SetTextColor(unpack(T.Accent))
        GameTooltip:SetOwner(hdr, "ANCHOR_LEFT")
        GameTooltip:SetText(SLG_DB.upcomingCollapsed and "Expand upcoming steps" or "Collapse upcoming steps", 1, 1, 1)
        GameTooltip:Show()
    end)
    hdr:SetScript("OnLeave", function()
        togFS:SetTextColor(unpack(T.Muted))
        GameTooltip:Hide()
    end)
    hdr:SetScript("OnClick", function(b)
        if b._dragged then b._dragged = false; return end
        SLG_DB.upcomingCollapsed = not (SLG_DB.upcomingCollapsed and true or false)
        self:RefreshUpcoming()
    end)

    box.rows = {}
    self.upcomingBox = box
    box:Hide()
end

function UI:AcquireUpcomingRow(idx)
    local box = self.upcomingBox
    local row = box.rows[idx]
    if row then
        row:Show()
        return row
    end
    local f = self.frame
    row = CreateFrame("Button", nil, box)
    row:SetWidth(HUD_W - PAD * 2)
    row:SetHeight(18)
    row:RegisterForClicks("LeftButtonUp")
    row:RegisterForDrag("LeftButton")
    row:SetScript("OnDragStart", function(b) b._dragged = true; if f and f._startDrag then f._startDrag() end end)
    row:SetScript("OnDragStop", function(b) if f and f._stopDrag then f._stopDrag() end; b._dragged = false end)

    local bg = row:CreateTexture(nil, "BACKGROUND")
    bg:SetAllPoints()
    bg:SetColorTexture(1, 1, 1, 0.06)
    bg:Hide()
    row.bg = bg

    local numFS = row:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    numFS:SetPoint("TOPLEFT", 0, -2)
    numFS:SetWidth(22)
    numFS:SetJustifyH("LEFT")
    numFS:SetTextColor(unpack(T.Muted))
    row.numFS = numFS

    local txtFS = row:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    txtFS:SetPoint("TOPLEFT", 24, -2)
    txtFS:SetWidth(HUD_W - PAD * 2 - 26)
    txtFS:SetJustifyH("LEFT")
    txtFS:SetWordWrap(true)
    txtFS:SetMaxLines(2)
    txtFS:SetTextColor(0.76, 0.76, 0.79)
    row.txtFS = txtFS

    row:SetScript("OnEnter", function(b)
        b.bg:Show()
        b.txtFS:SetTextColor(unpack(T.Text))
        GameTooltip:SetOwner(b, "ANCHOR_LEFT")
        if b.nextGuideName then
            GameTooltip:SetText("Next Chapter: " .. b.nextGuideName, unpack(T.Section.Gold))
            GameTooltip:AddLine("Click to load this chapter now", 0.7, 0.7, 0.72)
        elseif b.stepRef then
            GameTooltip:SetText(string.format("Upcoming Step %s", tostring(b.visNum or "")), unpack(T.Accent))
            for _, note in ipairs(b.stepRef.notes or {}) do
                GameTooltip:AddLine(StripColors(note), 0.9, 0.9, 0.9, true)
            end
            for aIdx, act in ipairs(b.stepRef.actions or {}) do
                local _, lbl = SLG.Engine:EvalAction(act, b.stepIdx, aIdx)
                GameTooltip:AddLine("• " .. StripColors(lbl), 0.72, 0.88, 1.0, true)
            end
            GameTooltip:AddLine("Click to jump to this step", 0.55, 0.55, 0.58)
        end
        GameTooltip:Show()
    end)
    row:SetScript("OnLeave", function(b)
        b.bg:Hide()
        if b.nextGuideName then
            b.txtFS:SetTextColor(unpack(T.Section.Gold))
        else
            b.txtFS:SetTextColor(0.76, 0.76, 0.79)
        end
        GameTooltip:Hide()
    end)
    row:SetScript("OnClick", function(b)
        if b._dragged then b._dragged = false; return end
        if b.nextGuideName and SLG.Engine then
            SLG.Engine:LoadGuide(b.nextGuideName, true)
        elseif b.stepIdx and SLG.Engine then
            SLG.Engine:JumpToStep(b.stepIdx)
        end
    end)

    box.rows[idx] = row
    return row
end

function UI:RefreshUpcoming()
    local box = self.upcomingBox
    if not box then return end

    if SLG_DB.showUpcoming == false then
        box:Hide()
        return
    end
    local g = SLG.Engine and SLG.Engine.currentGuide
    if not g or not g.steps or #g.steps == 0 then
        box:Hide()
        return
    end

    local maxShow = math.max(1, math.min(6, math.floor(SLG_DB.upcomingCount or 3)))
    local curIdx = SLG.Engine.stepIdx or 1

    -- Compute visible step numbers so badge matches the HUD's "Step X of Y" numbering
    local visMap = {}
    local v = 0
    for i, st in ipairs(g.steps) do
        if not st.stickyUntil and SLG.Engine:IsStepEligible(st) then
            v = v + 1
            visMap[i] = v
        end
    end

    local upcoming = {}
    for i = curIdx + 1, #g.steps do
        local st = g.steps[i]
        if st and not st.stickyUntil and SLG.Engine:IsStepEligible(st) and not SLG.Engine:IsStepComplete(g, i) then
            table.insert(upcoming, { idx = i, vis = visMap[i] or i, step = st })
            if #upcoming >= maxShow then break end
        end
    end

    local nextName = SLG:NextGuideName(g)
    local hasNextGuide = (nextName and SLG.GuidesByName[nextName]) and (#upcoming < maxShow)
    if #upcoming == 0 and not hasNextGuide then
        box:Hide()
        return
    end

    for _, r in ipairs(box.rows) do r:Hide() end

    if SLG_DB.upcomingCollapsed then
        box.hdrFS:SetText(string.format("UP NEXT (%d)", #upcoming))
        box.togFS:SetText("+")
        box.hdrLine:Hide()
        box:SetHeight(24)
        box:Show()
        return
    end

    box.hdrFS:SetText("UP NEXT")
    box.togFS:SetText("-")
    box.hdrLine:Show()

    local y = 26
    local rIdx = 0
    for _, item in ipairs(upcoming) do
        rIdx = rIdx + 1
        local row = self:AcquireUpcomingRow(rIdx)
        row.stepIdx = item.idx
        row.visNum = item.vis
        row.stepRef = item.step
        row.nextGuideName = nil
        row.numFS:SetText(tostring(item.vis))
        row.numFS:SetTextColor(unpack(T.Muted))
        row.txtFS:SetText(SummarizeStep(item.step, item.idx))
        row.txtFS:SetTextColor(0.76, 0.76, 0.79)
        local h = math.max(18, math.min(34, math.ceil((row.txtFS:GetStringHeight() or 12) + 5)))
        row:SetHeight(h)
        row:ClearAllPoints()
        row:SetPoint("TOPLEFT", PAD, -y)
        y = y + h + 3
    end

    if hasNextGuide then
        rIdx = rIdx + 1
        local row = self:AcquireUpcomingRow(rIdx)
        row.stepIdx = nil
        row.visNum = nil
        row.stepRef = nil
        row.nextGuideName = nextName
        row.numFS:SetText("»")
        row.numFS:SetTextColor(unpack(T.Section.Gold))
        row.txtFS:SetText("Next chapter: " .. nextName)
        row.txtFS:SetTextColor(unpack(T.Section.Gold))
        local h = math.max(18, math.ceil((row.txtFS:GetStringHeight() or 12) + 5))
        row:SetHeight(h)
        row:ClearAllPoints()
        row:SetPoint("TOPLEFT", PAD, -y)
        y = y + h + 3
    end

    box:SetHeight(y + 5)
    box:Show()
end

-- ============================================================================
-- Chapter menu (Pack Switcher + Completionist Category Options + Live Progress)
-- ============================================================================
local MENU_W = 368
local MENU_H = 440

local function MakeTabButton(parent, label, w, h)
    local b = CreateFrame("Button", nil, parent, "BackdropTemplate")
    b:SetSize(w, h)
    b:SetBackdrop({ bgFile = "Interface\\Buttons\\WHITE8X8", edgeFile = "Interface\\Buttons\\WHITE8X8", edgeSize = 1 })
    b:SetBackdropColor(unpack(T.Panel))
    b:SetBackdropBorderColor(unpack(T.Edge))
    local bar = b:CreateTexture(nil, "ARTWORK")
    bar:SetColorTexture(T.Accent[1], T.Accent[2], T.Accent[3], 1)
    bar:SetHeight(2)
    bar:SetPoint("BOTTOMLEFT", 1, 1)
    bar:SetPoint("BOTTOMRIGHT", -1, 1)
    bar:Hide()
    b.bar = bar
    local fs = b:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    fs:SetPoint("CENTER")
    fs:SetText(label)
    b.fs = fs
    b:SetScript("OnEnter", function(self) self:SetBackdropColor(1, 1, 1, 0.08) end)
    b:SetScript("OnLeave", function(self)
        if self.active then
            self:SetBackdropColor(T.Accent[1] * 0.22, T.Accent[2] * 0.22, T.Accent[3] * 0.22, 0.9)
        else
            self:SetBackdropColor(unpack(T.Panel))
        end
    end)
    function b:SetActive(on)
        self.active = on and true or false
        self.bar:SetShown(self.active)
        if self.active then
            self:SetBackdropColor(T.Accent[1] * 0.22, T.Accent[2] * 0.22, T.Accent[3] * 0.22, 0.9)
            self.fs:SetTextColor(unpack(T.Accent))
        else
            self:SetBackdropColor(unpack(T.Panel))
            self.fs:SetTextColor(unpack(T.Muted))
        end
    end
    return b
end
UI.MakeTabButton = MakeTabButton

function UI:BuildChapterMenu()
    local menu = CreateFrame("Frame", "SLG_ChapterMenu", UIParent, "BackdropTemplate")
    menu:SetSize(MENU_W, MENU_H)
    SkinWindow(menu)
    menu:SetFrameStrata("DIALOG")
    menu:SetClampedToScreen(true)
    menu:EnableMouse(true)
    menu:Hide()
    table.insert(UISpecialFrames, "SLG_ChapterMenu")   -- Escape closes it

    local title = menu:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    title:SetPoint("TOPLEFT", PAD, -10)
    title:SetText("Chapters")
    title:SetTextColor(unpack(T.Accent))
    menu.titleFS = title

    local sub = menu:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    sub:SetPoint("TOPLEFT", title, "BOTTOMLEFT", 0, -3)
    sub:SetPoint("RIGHT", menu, "RIGHT", -32, 0)
    sub:SetJustifyH("LEFT")
    sub:SetWordWrap(false)
    sub:SetTextColor(unpack(T.Muted))
    menu.subFS = sub

    local close = TextButton(menu, "×", nil)
    close:SetPoint("TOPRIGHT", -8, -7)
    close:SetScript("OnClick", function() menu:Hide() end)

    local line = Hairline(menu)
    line:SetPoint("TOPLEFT", 1, -HEADER_H)
    line:SetPoint("TOPRIGHT", -1, -HEADER_H)

    -- Pack Switcher tabs (faction-matched leveling packs + Completionist + Professions — saved per character!)
    local packDefs = {}
    if SLG:GetPlayerFaction() == "Alliance" then
        table.insert(packDefs, { id = "alliance",      label = "Alliance" })
        table.insert(packDefs, { id = "leveling",      label = "AoE Mage" })
    else
        table.insert(packDefs, { id = "horde",         label = "Horde" })
        table.insert(packDefs, { id = "leveling",      label = "AoE Mage" })
    end
    table.insert(packDefs, { id = "completionist", label = "Comp" })
    table.insert(packDefs, { id = "professions",   label = "Professions" })

    local pGap = 4
    local tabW = math.floor((MENU_W - PAD * 2 - pGap * (#packDefs - 1)) / #packDefs)
    menu.packTabs = {}
    for i, def in ipairs(packDefs) do
        local tb = MakeTabButton(menu, def.label, tabW, 22)
        tb:SetPoint("TOPLEFT", PAD + (i - 1) * (tabW + pGap), -(HEADER_H + 6))
        tb.packId = def.id
        tb:SetScript("OnClick", function()
            SLG:SetActivePack(def.id)
            self:RebuildChapterList()
        end)
        menu.packTabs[def.id] = tb
    end

    -- Leveling Route Mode bar (Solo vs + Weave Dungeons — shown on Alliance, Horde & AoE Mage packs!)
    local routeBox = CreateFrame("Frame", nil, menu)
    routeBox:SetPoint("TOPLEFT", PAD, -(HEADER_H + 34))
    routeBox:SetPoint("TOPRIGHT", -PAD, -(HEADER_H + 34))
    routeBox:SetHeight(22)
    menu.routeBox = routeBox
    local rInnerW = MENU_W - PAD * 2
    local rBtnW = math.floor((rInnerW - 4) / 2)
    local soloBtn = MakeTabButton(routeBox, "Solo (No Dungeons)", rBtnW, 20)
    soloBtn:SetPoint("TOPLEFT", 0, 0)
    soloBtn:SetScript("OnClick", function()
        if SLG.SetIncludeDungeons then SLG:SetIncludeDungeons(false) end
    end)
    soloBtn:HookScript("OnEnter", function(btn)
        GameTooltip:SetOwner(btn, "ANCHOR_TOP")
        GameTooltip:SetText("Solo Speedrun Mode", unpack(T.Section.Gold))
        GameTooltip:AddLine("Pure solo 1-60 leveling with all dungeon detours hidden for fastest hands-off XP/hr.", 0.85, 0.85, 0.88, true)
        GameTooltip:Show()
    end)
    soloBtn:HookScript("OnLeave", function() GameTooltip:Hide() end)
    routeBox.soloBtn = soloBtn

    local dungBtn = MakeTabButton(routeBox, "+ Weave Dungeons", rBtnW, 20)
    dungBtn:SetPoint("LEFT", soloBtn, "RIGHT", 4, 0)
    dungBtn:SetScript("OnClick", function()
        if SLG.SetIncludeDungeons then SLG:SetIncludeDungeons(true) end
    end)
    dungBtn:HookScript("OnEnter", function(btn)
        GameTooltip:SetOwner(btn, "ANCHOR_TOP")
        GameTooltip:SetText("Weave Dungeons Mode", unpack(T.Section.Purple))
        GameTooltip:AddLine("Weaves Classic & WoW Forever dungeon quest pickups, runs, and turn-ins right into your leveling chapters when you're already in each hub.", 0.85, 0.85, 0.88, true)
        GameTooltip:Show()
    end)
    dungBtn:HookScript("OnLeave", function() GameTooltip:Hide() end)
    routeBox.dungBtn = dungBtn

    -- Completionist Category Toggle Pills (2 neat rows)
    local optBox = CreateFrame("Frame", nil, menu)
    optBox:SetPoint("TOPLEFT", PAD, -(HEADER_H + 34))
    optBox:SetPoint("TOPRIGHT", -PAD, -(HEADER_H + 34))
    optBox:SetHeight(46)
    menu.optBox = optBox
    menu.optBtns = {}

    local optDefs = {
        { key = "openworld",  label = "World",       row = 1, col = 1, cols = 4, tip = "Open-World Zones (EK, Kalimdor & Forever Zones)" },
        { key = "dungeon",    label = "Dungeons",    row = 1, col = 2, cols = 4, tip = "Classic & Forever Dungeons / Raids" },
        { key = "class",      label = "Class",       row = 1, col = 3, cols = 4, tip = "Quests for your character's class" },
        { key = "profession", label = "Profs",       row = 1, col = 4, cols = 4, tip = "Professions & Camping/Survival quests" },
        { key = "event",      label = "Events/PvP",  row = 2, col = 1, cols = 3, tip = "Holidays, World Events & Battlegrounds" },
        { key = "repeatable", label = "Repeatables", row = 2, col = 2, cols = 3, tip = "Repeatable turn-ins & Craftsman's Writs" },
        { key = "hideDone",   label = "Hide 100%",   row = 2, col = 3, cols = 3, tip = "Hide zones where all eligible quests are done" },
    }
    local innerW = MENU_W - PAD * 2
    for _, def in ipairs(optDefs) do
        local gap = 4
        local pw = math.floor((innerW - gap * (def.cols - 1)) / def.cols)
        local pb = MakeTabButton(optBox, def.label, pw, 20)
        local xOff = (def.col - 1) * (pw + gap)
        local yOff = (def.row == 1) and 0 or -24
        pb:SetPoint("TOPLEFT", xOff, yOff)
        pb.optKey = def.key
        pb:SetScript("OnClick", function()
            SLG_DB.compOpts[def.key] = not SLG_DB.compOpts[def.key]
            self:RebuildChapterList()
        end)
        pb:HookScript("OnEnter", function(btn)
            if def.tip then
                GameTooltip:SetOwner(btn, "ANCHOR_TOP")
                GameTooltip:SetText(def.tip, 1, 1, 1)
                GameTooltip:Show()
            end
        end)
        pb:HookScript("OnLeave", function() GameTooltip:Hide() end)
        table.insert(menu.optBtns, pb)
    end

    local scroll = CreateFrame("ScrollFrame", "SLG_ChapterScroll", menu, "UIPanelScrollFrameTemplate")
    UI.SkinScroll(scroll) -- 1.5.1: Gear Judge 3.12.0's slim scrollbar when it is loaded
    scroll:SetPoint("TOPLEFT", PAD, -(HEADER_H + 36))
    scroll:SetPoint("BOTTOMRIGHT", -28, 10)
    menu.scroll = scroll

    local rowW = MENU_W - PAD - 28
    local content = CreateFrame("Frame", nil, scroll)
    content:SetSize(rowW, 400)
    scroll:SetScrollChild(content)
    menu.content = content
    menu.rowW = rowW
    menu.headingPool = {}
    menu.rowPool = {}
    menu.rows = {}

    menu:SetScript("OnShow", function()
        self:RebuildChapterList()
        self:RefreshChapterMenu()
    end)
    self.menu = menu
    self:RebuildChapterList()
end

function UI:AcquireHeading(idx)
    local menu = self.menu
    local head = menu.headingPool[idx]
    if not head then
        head = Heading(menu.content, "Gold")
        head:SetWidth(menu.rowW)
        head:SetJustifyH("LEFT")
        head:SetWordWrap(false)
        head.line:SetWidth(menu.rowW - 4)
        menu.headingPool[idx] = head
    end
    head:Show()
    head.line:Show()
    return head
end

function UI:AcquireRow(idx)
    local menu = self.menu
    local btn = menu.rowPool[idx]
    if not btn then
        btn = CreateFrame("Button", nil, menu.content)
        btn:SetSize(menu.rowW - 4, 20)
        local hl = btn:CreateTexture(nil, "BACKGROUND")
        hl:SetAllPoints()
        hl:SetColorTexture(1, 1, 1, 0.04)
        hl:Hide()
        btn.hl = hl
        local bar = btn:CreateTexture(nil, "ARTWORK")
        bar:SetColorTexture(T.Accent[1], T.Accent[2], T.Accent[3], 1)
        bar:SetWidth(2)
        bar:SetPoint("TOPLEFT")
        bar:SetPoint("BOTTOMLEFT")
        bar:Hide()
        btn.bar = bar
        local lv = btn:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        lv:SetPoint("RIGHT", -6, 0)
        lv:SetJustifyH("RIGHT")
        btn.lv = lv
        local fs = btn:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        fs:SetPoint("LEFT", 8, 0)
        fs:SetPoint("RIGHT", lv, "LEFT", -6, 0)
        fs:SetJustifyH("LEFT")
        fs:SetWordWrap(false)
        btn.fs = fs
        btn:SetScript("OnEnter", function(b) b.hl:Show() end)
        btn:SetScript("OnLeave", function(b) if not b.current then b.hl:Hide() end end)
        btn:SetScript("OnClick", function(b)
            if b.guideId then
                SLG.Engine:LoadGuide(b.guideId, true)
                menu:Hide()
            end
        end)
        menu.rowPool[idx] = btn
    end
    btn:Show()
    return btn
end

function UI:RebuildChapterList()
    local menu = self.menu
    if not menu then return end

    local pack = SLG:GetActivePack()
    if menu.packTabs and not menu.packTabs[pack] then
        pack = "completionist"
    end
    local isComp = (pack == "completionist") and SLG.Completionist ~= nil
    for pid, tb in pairs(menu.packTabs or {}) do
        tb:SetActive(pid == pack)
    end

    -- Hide pooled widgets
    for _, h in ipairs(menu.headingPool) do h:Hide(); h.line:Hide() end
    for _, r in ipairs(menu.rowPool) do r:Hide() end
    menu.rows = {}

    menu.scroll:ClearAllPoints()
    if isComp then
        menu.optBox:Show()
        if menu.routeBox then menu.routeBox:Hide() end
        for _, pb in ipairs(menu.optBtns) do
            pb:SetActive(SLG_DB.compOpts[pb.optKey])
        end
        menu.scroll:SetPoint("TOPLEFT", PAD, -(HEADER_H + 86))
        menu.scroll:SetPoint("BOTTOMRIGHT", -28, 10)
        local gDone, gTotal = SLG.Completionist:GetGlobalProgress()
        local pct = (gTotal > 0) and (gDone / gTotal * 100) or 0
        menu.subFS:SetText(string.format("%s · %d / %d quests (%.1f%%)", SLG:GetPlayerFaction(), gDone, gTotal, pct))
    else
        menu.optBox:Hide()
        local isLevelPack = (pack == "alliance" or pack == "horde")
        if menu.routeBox then
            if isLevelPack then
                menu.routeBox:Show()
                local incD = SLG.IncludeDungeons and SLG:IncludeDungeons()
                menu.routeBox.soloBtn:SetActive(not incD)
                menu.routeBox.dungBtn:SetActive(incD)
                menu.scroll:SetPoint("TOPLEFT", PAD, -(HEADER_H + 60))
            else
                menu.routeBox:Hide()
                menu.scroll:SetPoint("TOPLEFT", PAD, -(HEADER_H + 34))
            end
        else
            menu.scroll:SetPoint("TOPLEFT", PAD, -(HEADER_H + 34))
        end
        menu.scroll:SetPoint("BOTTOMRIGHT", -28, 10)
        local dTag = (isLevelPack and SLG.IncludeDungeons and SLG:IncludeDungeons()) and " · +Dungeons" or ""
        if pack == "alliance" then
            menu.subFS:SetText("Universal Alliance Questing (1-60 · All Classes)" .. dTag)
        elseif pack == "horde" then
            menu.subFS:SetText("Universal Horde Questing (1-60 · All Classes)" .. dTag)
        elseif pack == "professions" then
            local src = (_G.TSM_API and _G.TSM_API.GetCustomPriceValue) and "Live AH: TSM"
                or (_G.Auctionator and _G.Auctionator.API and "Live AH: Auctionator")
                or "Est. Forever-US Prices"
            menu.subFS:SetText("WoW Forever 1-300 Professions (" .. src .. ")")
        else
            menu.subFS:SetText("Sharpie's Forever AoE Mage (1-60)")
        end
    end

    local hIdx, rIdx = 0, 0
    local y = -2

    if not isComp then
        local subs = (SLG.PackSubgroups and SLG.PackSubgroups[pack]) or SLG.Subgroups
        local bySub = (SLG.PackGuides and SLG.PackGuides[pack]) or SLG.GuidesBySubgroup
        for _, subName in ipairs(subs) do
            hIdx = hIdx + 1
            local head = self:AcquireHeading(hIdx)
            head:ClearAllPoints()
            head:SetPoint("TOPLEFT", 0, y)
            head:SetHeading(subName, "Gold")
            y = y - 20

            for _, guide in ipairs(bySub[subName] or {}) do
                if SLG:IsGuideEligible(guide) then
                    rIdx = rIdx + 1
                    local btn = self:AcquireRow(rIdx)
                    btn:ClearAllPoints()
                    btn:SetPoint("TOPLEFT", 0, y)
                    btn.guideId = guide.id
                    local label = guide.name
                    if SLG.IncludeDungeons and SLG:IncludeDungeons() and guide.steps then
                        local hasDung = false
                        for _, st in ipairs(guide.steps) do
                            if st.dungeon then hasDung = true; break end
                        end
                        if hasDung then
                            label = label .. " " .. Hex(T.Section.Purple) .. "[+D]|r"
                        end
                    end
                    btn.fs:SetText(label)
                    btn.lv:SetTextColor(unpack(T.Muted))
                    if pack == "professions" and guide.profName then
                        local cur, maxR = SLG:GetProfessionSkill(guide.profName)
                        if cur >= 300 then
                            btn.lv:SetText(string.format("%d/300", cur))
                            btn.lv:SetTextColor(unpack(T.Section.Green))
                        elseif maxR > 0 then
                            btn.lv:SetText(string.format("%d/%d", cur, maxR))
                            btn.lv:SetTextColor(unpack(T.Value))
                        else
                            btn.lv:SetText("0/300")
                        end
                    elseif guide.minLevel and guide.maxLevel then
                        btn.lv:SetText(guide.minLevel .. "-" .. guide.maxLevel)
                    else
                        btn.lv:SetText("")
                    end
                    table.insert(menu.rows, btn)
                    y = y - 22
                end
            end
            y = y - 10
        end
    else
        local hideDone = SLG_DB.compOpts and SLG_DB.compOpts.hideDone
        for _, subName in ipairs(SLG.Completionist.Subgroups) do
            local visible = {}
            local subDone, subTotal = 0, 0
            for _, guide in ipairs(SLG.Completionist.GuidesBySubgroup[subName] or {}) do
                if SLG.Completionist:IsGuideVisible(guide) then
                    local d, t = SLG.Completionist:GetZoneProgress(guide)
                    if t > 0 then
                        subDone = subDone + d
                        subTotal = subTotal + t
                        if not (hideDone and d >= t) then
                            table.insert(visible, { guide = guide, done = d, total = t })
                        end
                    end
                end
            end

            if #visible > 0 then
                hIdx = hIdx + 1
                local head = self:AcquireHeading(hIdx)
                head:ClearAllPoints()
                head:SetPoint("TOPLEFT", 0, y)
                local col = (subTotal > 0 and subDone >= subTotal) and "Green" or "Gold"
                head:SetHeading(string.format("%s  (%d/%d)", subName, subDone, subTotal), col)
                y = y - 20

                for _, entry in ipairs(visible) do
                    local guide, d, t = entry.guide, entry.done, entry.total
                    rIdx = rIdx + 1
                    local btn = self:AcquireRow(rIdx)
                    btn:ClearAllPoints()
                    btn:SetPoint("TOPLEFT", 0, y)
                    btn.guideId = guide.id
                    local lvlTxt = (guide.minLevel and guide.maxLevel and guide.maxLevel > 0)
                        and string.format(" (%d-%d)", guide.minLevel, guide.maxLevel) or ""
                    btn.fs:SetText(guide.name .. Hex(T.Muted) .. lvlTxt .. "|r")
                    btn.lv:SetText(string.format("%d/%d", d, t))
                    if d >= t and t > 0 then
                        btn.lv:SetTextColor(unpack(T.Section.Green))
                    else
                        btn.lv:SetTextColor(unpack(T.Muted))
                    end
                    table.insert(menu.rows, btn)
                    y = y - 22
                end
                y = y - 10
            end
        end
    end

    menu.content:SetHeight(math.max(280, -y + 12))
    self:RefreshChapterMenu()
end

-- Mark the chapter you're on, and open beside the HUD on whichever side has room
function UI:RefreshChapterMenu()
    local menu = self.menu
    if not menu then return end
    local cur = SLG.Engine and SLG.Engine.currentGuide
    local pack = SLG:GetActivePack()
    local savedInPack = SLG_CharDB and SLG_CharDB.lastGuideByPack and SLG_CharDB.lastGuideByPack[pack]
    for _, row in ipairs(menu.rows or {}) do
        local on = cur and row.guideId == cur.id
        local wasLast = (not on) and savedInPack and row.guideId == savedInPack
        row.current = on
        row.bar:SetShown((on or wasLast) and true or false)
        row.hl:SetShown(on and true or false)
        if on then
            row.fs:SetTextColor(unpack(T.Accent))
        elseif wasLast then
            row.fs:SetTextColor(unpack(T.Value))
        else
            row.fs:SetTextColor(unpack(T.Text))
        end
    end
    menu:ClearAllPoints()
    local hud = self.frame
    menu:SetScale(hud and hud:GetScale() or 1)  -- the same size as the guide window it opens beside (HUD Scale)
    local left = hud and hud:GetLeft()
    if hud and left and left * hud:GetEffectiveScale() < (menu:GetWidth() + 10) * menu:GetEffectiveScale() then
        menu:SetPoint("TOPLEFT", hud, "TOPRIGHT", 6, 0)
    elseif hud then
        menu:SetPoint("TOPRIGHT", hud, "TOPLEFT", -6, 0)
    else
        menu:SetPoint("CENTER")
    end
end

function UI:ToggleChapterMenu()
    if not self.menu then return end
    if self.menu:IsShown() then self.menu:Hide() else self.menu:Show() end
end

function UI:RefreshVisibility()
    if not self.frame then return end
    if InCombatLockdown and InCombatLockdown() then
        self.pendingVisibility = true
        return
    end
    if SLG_DB.showHUD then self.frame:Show() else self.frame:Hide() end
end

function UI:UpdateHeader()
    local f = self.frame
    if not f then return end
    local lockTxt = SLG_DB.locked and "Locked" or "Drag anywhere"
    local g = SLG.Engine and SLG.Engine.currentGuide
    local swapTarget, swapStep = SLG.Engine and SLG.Engine:GetSwapTarget()
    if SLG.Engine and SLG.Engine.manualBrowse then
        f.hintFS:SetText("Completed step · > next")
        f.hintFS:Show()
        if f.swapBtn then f.swapBtn:Hide() end
    elseif f.swapBtn and swapTarget then
        local shortName = swapTarget.profName or swapTarget.name or "Previous"
        local prominent = (g and (g.pack == "professions" or g.pack == "upgrade"))
        f.swapBtn.prominent = prominent
        f.swapBtn.fs:SetText("« " .. shortName)
        if prominent then
            f.swapBtn.fs:SetTextColor(unpack(T.Value))
            f.swapBtn.tipText = string.format("Return to %s (Step %d)", swapTarget.name, swapStep or 1)
        else
            f.swapBtn.fs:SetTextColor(unpack(T.Muted))
            f.swapBtn.tipText = string.format("Swap to %s", swapTarget.name)
        end
        f.swapBtn:Show()
        f.hintFS:Hide()
    else
        f.hintFS:SetText(lockTxt)
        f.hintFS:Show()
        if f.swapBtn then f.swapBtn:Hide() end
    end
    if g and g.pack == "professions" then
        f.xpFS:Hide()
        if f.shopBtn and not g.noShop then
            f.shopBtn:Show()
            if f.profModeBtn and g.isDynamicProf and not g.noModeToggle and SLG.Professions then
                local isLvl = SLG.Professions:IsLevelingMode()
                if isLvl then
                    f.profModeBtn.fs:SetText("As You Go")
                    f.profModeBtn.fs:SetTextColor(unpack(T.Section.Green))
                    f.profModeBtn:SetBackdropColor(0.08, 0.15, 0.10, 0.92)
                    f.profModeBtn:SetBackdropBorderColor(0.35, 0.75, 0.45, 0.78)
                else
                    f.profModeBtn.fs:SetText("AH Power")
                    f.profModeBtn.fs:SetTextColor(unpack(T.Section.Gold))
                    f.profModeBtn:SetBackdropColor(0.16, 0.13, 0.06, 0.92)
                    f.profModeBtn:SetBackdropBorderColor(0.85, 0.68, 0.25, 0.80)
                end
                f.profModeBtn:Show()
                if f.swapBtn then f.swapBtn:SetWidth(118) end
            else
                if f.profModeBtn then f.profModeBtn:Hide() end
                if f.swapBtn then f.swapBtn:SetWidth(172) end
            end
        else
            if f.shopBtn then f.shopBtn:Hide() end
            if f.profModeBtn then f.profModeBtn:Hide() end
            if f.swapBtn then f.swapBtn:SetWidth(260) end
        end
    else
        f.xpFS:SetText(Hex(T.Text) .. "XP/hr|r  " .. Hex(T.Value) .. SLG.Engine:GetXPRateText() .. "|r")
        f.xpFS:Show()
        if f.shopBtn then f.shopBtn:Hide() end
        if f.profModeBtn then f.profModeBtn:Hide() end
        if f.swapBtn then f.swapBtn:SetWidth(172) end
    end
    if not g then
        f.titleFS:SetText("Sharpie's Leveling Guide")
        f.subFS:SetText("Pick a chapter with  =")
        return
    end
    f.titleFS:SetText(g.name)
    local auto = SLG_DB.autoAccept and (Hex(T.Section.Green) .. "Auto|r") or (Hex(T.Section.Red) .. "Manual|r")
    local curStep, totSteps = SLG.Engine:GetVisibleStepProgress()
    if g.pack == "completionist" and SLG.Completionist then
        local d, t = SLG.Completionist:GetZoneProgress(g)
        local pCol = (t > 0 and d >= t) and Hex(T.Section.Green) or Hex(T.Value)
        f.subFS:SetText(string.format("%s%d/%d|r quests  ·  Step %d/%d  ·  %s", pCol, d, t, curStep, totSteps, auto))
    elseif g.pack == "professions" and g.profName then
        local cur, maxR = SLG:GetProfessionSkill(g.profName)
        local pCol = (cur >= 300) and Hex(T.Section.Green) or Hex(T.Value)
        local modeTag
        if (g.noShop or g.noModeToggle) and g.isDynamicProf then
            modeTag = Hex(T.Section.Gold) .. "Gold + Cook|r"
        elseif g.isDynamicProf and SLG.Professions then
            modeTag = SLG.Professions:IsLevelingMode() and (Hex(T.Section.Green) .. "As You Go|r") or (Hex(T.Section.Gold) .. "AH Power|r")
        else
            modeTag = auto
        end
        f.subFS:SetText(string.format("%s%s %d/%d|r  ·  Step %d/%d  ·  %s", pCol, g.profName, cur, math.max(maxR, 300), curStep, totSteps, modeTag))
    else
        f.subFS:SetText(string.format("Step %d of %d  ·  %s", curStep, totSteps, auto))
    end
end

function UI:ApplyOpacity()
    local f = self.frame
    if not f then return end
    local alpha = tonumber(SLG_DB and SLG_DB.hudAlpha) or 1.0
    alpha = math.max(0.20, math.min(1.0, alpha))
    f:SetAlpha(alpha)
end

local function SanitizeTargetName(name)
    if type(name) ~= "string" then return nil end
    name = string.gsub(name, "|c%x%x%x%x%x%x%x%x", "")
    name = string.gsub(name, "|r", "")
    name = string.gsub(name, "[\r\n]", " ")
    name = string.match(name, "^%s*(.-)%s*$")
    if not name or name == "" then return nil end
    -- Skip UI section headings styled with colour tags (e.g. "POLE / LURE:", "VENDOR RECIPES:")
    if string.sub(name, -1) == ":" or (name == string.upper(name) and string.find(name, "[A-Z]")) then
        return nil
    end
    return name
end

local function ComputeStepTargetNames(step, stepIdx)
    if not step then return {} end
    local names, seen = {}, {}
    local function add(raw)
        local n = SanitizeTargetName(raw)
        if not n then return end
        local low = string.lower(n)
        if seen[low] then return end
        seen[low] = true
        names[#names + 1] = n
    end
    -- 1. Explicit step target (NPC, trainer, vendor, flight master, named mob)
    if step.target then add(step.target) end
    -- 2. Incomplete actions: explicit npc field or live "Mob slain: x/y" objective text
    for aIdx, act in ipairs(step.actions or {}) do
        local done, lbl
        if SLG.Engine and SLG.Engine.EvalAction then
            done, lbl = SLG.Engine:EvalAction(act, stepIdx, aIdx)
        end
        if not done then
            if act.npc then add(act.npc) end
            if type(lbl) == "string" then
                local mob = string.match(lbl, "^(.-)%s+[Ss]lain")
                if mob then
                    mob = string.gsub(mob, "^%s*%d+%s*/%s*%d+%s+", "")
                    add(mob)
                end
            end
        end
    end
    -- 3. Fallback: tagged mob/NPC names inside step notes (|cSLG_MOB_...|r, |cSLG_NPC_...|r)
    if #names == 0 then
        for _, note in ipairs(step.notes or {}) do
            if type(note) == "string" then
                for tok in string.gmatch(note, "|cSLG_MOB_([^|]+)|r") do
                    add(tok)
                    if #names >= 3 then break end
                end
                if #names < 3 then
                    for tok in string.gmatch(note, "|cSLG_NPC_([^|]+)|r") do
                        add(tok)
                        if #names >= 3 then break end
                    end
                end
            end
        end
    end
    return names
end

local function BuildTargetMacro(names)
    if not names or #names == 0 then return "" end
    local lines = { "/cleartarget [dead]" }
    local len = #lines[1]
    local first = names[1]
    local ex = "/targetexact " .. first
    lines[#lines + 1] = ex
    len = len + 1 + #ex
    local lo = "/target " .. first
    if len + 1 + #lo <= 250 then
        lines[#lines + 1] = lo
        len = len + 1 + #lo
    end
    for i = 2, math.min(#names, 3) do
        local line = "/target " .. names[i]
        if len + 1 + #line <= 250 then
            lines[#lines + 1] = line
            len = len + 1 + #line
        end
    end
    return table.concat(lines, "\n")
end

function UI:ApplyTargetMacro(macrotext)
    local btn = self.targetBtn
    if not btn then return end
    macrotext = macrotext or ""
    if InCombatLockdown and InCombatLockdown() then
        self.pendingTargetMacro = macrotext
        self.hasPendingTarget = true
        return
    end
    if self._appliedTargetMacro == macrotext then return end
    self._appliedTargetMacro = macrotext
    btn:SetAttribute("type", "macro")
    btn:SetAttribute("macrotext", macrotext)
end

function UI:UpdateTargetButton(step, stepIdx)
    local names = ComputeStepTargetNames(step, stepIdx)
    self._currentTargetName = names[1]
    self:ApplyTargetMacro(BuildTargetMacro(names))
end

local function FormatKeyShort(key)
    if not key or key == "" then return nil end
    key = string.gsub(key, "SHIFT%-", "S-")
    key = string.gsub(key, "CTRL%-", "C-")
    key = string.gsub(key, "ALT%-", "A-")
    return key
end

function UI:RefreshActionButtonLabel()
    local btn = self.frame and self.frame.actBtn
    local spec = self._lastActionSpec
    if not (btn and spec and spec.label) then return end
    local bindCmd = spec.isTarget and "CLICK SLG_TargetButton:LeftButton" or "CLICK SLG_ActionButton:LeftButton"
    local key = GetBindingKey and GetBindingKey(bindCmd)
    local short = FormatKeyShort(key)
    if short then
        btn.fs:SetText(spec.label .. "  " .. Hex(T.Muted) .. "[" .. short .. "]|r")
    else
        btn.fs:SetText(spec.label)
    end
end

function UI:ApplyActionButton(spec)
    local btn = self.frame and self.frame.actBtn
    if not btn then return end
    self._lastActionSpec = spec
    if InCombatLockdown and InCombatLockdown() then
        -- remember "no action" too, so the button hides after combat instead of keeping a stale action
        self.pendingAction = spec
        self.hasPendingAction = true
        return
    end
    if not spec then
        btn:Hide()
        return
    end
    btn:SetAttribute("type", spec.attrType)
    btn:SetAttribute("macrotext", spec.macrotext)
    btn:SetAttribute("item", spec.item)
    btn:SetAttribute("spell", spec.spell)
    self:RefreshActionButtonLabel()
    btn:Show()
end

-- Interactive clickable objective row (check/uncheck individual actions, preserves HUD drag-anywhere)
function UI:AcquireCheckRow(parent, pool, idx)
    local row = pool[idx]
    if row then
        row:Show()
        return row
    end
    local f = self.frame
    row = CreateFrame("Button", nil, parent)
    row:SetWidth(HUD_W - PAD * 2)
    row:SetHeight(18)
    row:RegisterForClicks("LeftButtonUp")
    row:RegisterForDrag("LeftButton")
    row:SetScript("OnDragStart", function(b)
        b._dragged = true
        if f and f._startDrag then f._startDrag() end
    end)
    row:SetScript("OnDragStop", function(b)
        if f and f._stopDrag then f._stopDrag() end
        b._dragged = false
    end)

    local bg = row:CreateTexture(nil, "BACKGROUND")
    bg:SetAllPoints()
    bg:SetColorTexture(1, 1, 1, 0.06)
    bg:Hide()
    row.bg = bg

    local box = row:CreateTexture(nil, "ARTWORK")
    box:SetSize(15, 15)
    box:SetPoint("TOPLEFT", 0, -1)
    row.box = box

    local boxHL = row:CreateTexture(nil, "OVERLAY")
    boxHL:SetSize(15, 15)
    boxHL:SetPoint("CENTER", box, "CENTER")
    boxHL:SetTexture(TEX_HL)
    boxHL:SetBlendMode("ADD")
    boxHL:Hide()
    row.boxHL = boxHL

    local fs = row:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    fs:SetPoint("TOPLEFT", 20, -2)
    fs:SetWidth(HUD_W - PAD * 2 - 22)
    fs:SetJustifyH("LEFT")
    fs:SetWordWrap(true)
    row.fs = fs

    row:SetScript("OnEnter", function(b)
        if b.canToggle then
            b.bg:Show()
            b.boxHL:Show()
        end
        if b.tipText then
            GameTooltip:SetOwner(b, "ANCHOR_LEFT")
            GameTooltip:SetText(b.tipText, 1, 1, 1)
            GameTooltip:Show()
        end
    end)
    row:SetScript("OnLeave", function(b)
        b.bg:Hide()
        b.boxHL:Hide()
        GameTooltip:Hide()
    end)
    row:SetScript("OnClick", function(b)
        if b._dragged then b._dragged = false; return end
        if not b.canToggle or not SLG.Engine then return end
        if b.isManualStep then
            SLG.Engine:AdvanceStep(true)
        elseif b.stepIdx and b.actIdx then
            SLG.Engine:ToggleActionDone(b.stepIdx, b.actIdx)
        end
    end)

    pool[idx] = row
    return row
end

function UI:ConfigureCheckRow(row, done, realDone, manual, label, stepIdx, actIdx, isManualStep)
    row.box:SetTexture(done and TEX_DONE or TEX_OPEN)
    if done then
        row.box:SetSize(13, 13)
        row.box:ClearAllPoints()
        row.box:SetPoint("TOPLEFT", 1, -2)
        row.fs:SetText(Hex(T.Muted) .. FormatProse(label) .. "|r")
    else
        row.box:SetSize(15, 15)
        row.box:ClearAllPoints()
        row.box:SetPoint("TOPLEFT", 0, -1)
        row.fs:SetText(FormatProse(label))
    end
    local h = math.max(18, math.ceil((row.fs:GetStringHeight() or 12) + 5))
    row:SetHeight(h)

    row.stepIdx = stepIdx
    row.actIdx = actIdx
    row.isManualStep = isManualStep and true or false
    if isManualStep then
        row.canToggle = true
        row.tipText = "Click to mark step done"
    elseif manual then
        row.canToggle = true
        row.tipText = "Checked off · Click to uncheck"
    elseif not done then
        row.canToggle = true
        row.tipText = "Click to check off"
    else
        row.canToggle = false
        row.tipText = "Completed in-game"
    end
    return h
end

-- Clickable vendor/trainer/recipe location pin row (routes arrow, map line & Target button in 1 click!)
function UI:AcquireLocRow(parent, pool, idx)
    local row = pool[idx]
    if row then
        row:Show()
        return row
    end
    row = CreateFrame("Button", nil, parent, "BackdropTemplate")
    row:SetSize(HUD_W - PAD * 2, 18)
    row:SetBackdrop({ bgFile = "Interface\\Buttons\\WHITE8X8", edgeFile = "Interface\\Buttons\\WHITE8X8", edgeSize = 1 })
    row:SetBackdropColor(0.08, 0.12, 0.16, 0.85)
    row:SetBackdropBorderColor(0.28, 0.56, 0.80, 0.45)
    row:RegisterForClicks("LeftButtonUp")
    row:RegisterForDrag("LeftButton")
    row:SetScript("OnDragStart", function(b)
        b._dragged = true
        if SLG_DB.locked or not self.frame then return end
        self.frame:StartMoving()
    end)
    row:SetScript("OnDragStop", function(b)
        if self.frame then
            self.frame:StopMovingOrSizing()
            local p, _, rp, x, y = self.frame:GetPoint()
            SLG_DB.hudPoint = { p, "UIParent", rp, math.floor(x + 0.5), math.floor(y + 0.5) }
        end
        b._dragged = false
    end)
    local fs = row:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    fs:SetPoint("LEFT", 6, 0)
    fs:SetPoint("RIGHT", -6, 0)
    fs:SetJustifyH("LEFT")
    fs:SetWordWrap(false)
    row.fs = fs
    row:SetScript("OnEnter", function(b)
        b:SetBackdropBorderColor(unpack(T.Accent))
        local loc = b.locData
        if loc then
            GameTooltip:SetOwner(b, "ANCHOR_LEFT")
            GameTooltip:SetText(loc.label or loc.zone, unpack(T.Section.Gold))
            local mobTxt = (loc.mobMin and loc.mobMax) and string.format(" · Mobs: L%d-%d", loc.mobMin, loc.mobMax) or ""
            GameTooltip:AddLine(string.format("%s (%.1f, %.1f)%s", loc.zone or "", loc.x or 0, loc.y or 0, mobTxt), 0.78, 0.88, 1.0)
            if loc.note and loc.note ~= "" then
                GameTooltip:AddLine(loc.note, 0.90, 0.90, 0.92, true)
            end
            GameTooltip:AddLine("Click to route arrow, World Map & Target button here", 0.65, 0.65, 0.68)
            GameTooltip:Show()
        end
    end)
    row:SetScript("OnLeave", function(b)
        if b.isActiveLoc then
            b:SetBackdropBorderColor(0.35, 0.80, 0.48, 0.78)
        else
            b:SetBackdropBorderColor(0.28, 0.56, 0.80, 0.45)
        end
        GameTooltip:Hide()
    end)
    row:SetScript("OnClick", function(b)
        if b._dragged then b._dragged = false; return end
        if b.locData and b.stepIdx and SLG.Engine then
            SLG.Engine:SelectStepLocation(b.stepIdx, b.locData)
        end
    end)
    pool[idx] = row
    return row
end

function UI:Refresh()
    local f = self.frame
    if not f then return end
    self:UpdateHeader()

    local g = SLG.Engine and SLG.Engine.currentGuide
    local step = g and g.steps[SLG.Engine.stepIdx]
    if not step then return end

    -- 1. Sticky section: chapter intro (notes-only sticky steps) and background goals (clickable!)
    local stickies = SLG.Engine.activeStickies or {}
    local sticky = f.stickyBox
    for _, r in ipairs(sticky.rows or {}) do r:Hide() end
    if #stickies > 0 then
        local noteLines, hasGoals = {}, false
        local sRowIdx, sObjH = 0, 0
        for _, entry in ipairs(stickies) do
            for _, note in ipairs(entry.step.notes or {}) do
                table.insert(noteLines, FormatProse(note))
            end
            for aIdx, act in ipairs(entry.step.actions or {}) do
                hasGoals = true
                local done, lbl, realDone, manual = SLG.Engine:EvalAction(act, entry.idx, aIdx)
                sRowIdx = sRowIdx + 1
                local row = self:AcquireCheckRow(sticky.objBox, sticky.rows, sRowIdx)
                row:ClearAllPoints()
                row:SetPoint("TOPLEFT", 0, -sObjH)
                sObjH = sObjH + self:ConfigureCheckRow(row, done, realDone, manual, lbl, entry.idx, aIdx, false) + 2
            end
        end
        sticky.head:SetHeading(hasGoals and "Along the way" or "Chapter", "Gold")
        local noteTxt = table.concat(noteLines, "\n")
        sticky.fs:SetText(noteTxt)
        local noteH = (noteTxt ~= "") and (sticky.fs:GetStringHeight() or 0) or 0
        sticky.objBox:ClearAllPoints()
        if noteH > 0 then
            sticky.objBox:SetPoint("TOPLEFT", sticky.fs, "BOTTOMLEFT", 0, -4)
            sticky.objBox:SetPoint("RIGHT", sticky, "RIGHT", 0, 0)
        else
            sticky.objBox:SetPoint("TOPLEFT", sticky.head, "BOTTOMLEFT", 0, -10)
            sticky.objBox:SetPoint("RIGHT", sticky, "RIGHT", 0, 0)
        end
        sticky.objBox:SetHeight(math.max(1, sObjH))
        sticky.objBox:SetShown(sRowIdx > 0)
        local totalSticky = (sticky.head:GetStringHeight() or 12) + 10 + noteH + ((noteH > 0 and sObjH > 0) and 4 or 0) + sObjH
        sticky:SetHeight(totalSticky)
        sticky:Show()
    else
        sticky:SetHeight(1)
        sticky:Hide()
    end
    f.body:ClearAllPoints()
    if sticky:IsShown() then
        f.body:SetPoint("TOPLEFT", sticky, "BOTTOMLEFT", 0, -14)
        f.body:SetPoint("TOPRIGHT", sticky, "BOTTOMRIGHT", 0, -14)
    else
        f.body:SetPoint("TOPLEFT", f, "TOPLEFT", PAD, -(HEADER_H + 10))
        f.body:SetPoint("TOPRIGHT", f, "TOPRIGHT", -PAD, -(HEADER_H + 10))
    end

    -- 2. The step's own text
    local prose = {}
    for _, line in ipairs(step.notes or {}) do
        table.insert(prose, FormatProse(line))
    end
    local waterTip = SLG.WaterTip and SLG:WaterTip(step)
    if waterTip then table.insert(prose, FormatProse(waterTip)) end
    local weaponTip = SLG.WeaponTip and SLG:WeaponTip(step)
    if weaponTip then table.insert(prose, FormatProse(weaponTip)) end
    local proseTxt = table.concat(prose, "\n")
    f.proseFS:SetText(proseTxt)

    -- 3. AoE camp level, gear & kit readiness banner (full check on AoE Mage camps; level resist check elsewhere)
    local aoeCheck = SLG.EvaluateAoEReadiness and SLG:EvaluateAoEReadiness(step, g) or nil
    local hasWarn = false
    local aoeBoxH = 0
    if aoeCheck then
        hasWarn = true
        f.aoeBox._check = aoeCheck
        local txt
        if aoeCheck.severity == "green" then
            f.aoeBox:SetBackdropColor(0.06, 0.16, 0.09, 0.88)
            f.aoeBox:SetBackdropBorderColor(0.32, 0.78, 0.45, 0.65)
            txt = Hex(T.Section.Green) .. "• " .. aoeCheck.header .. "|r |cffcfd6dc· " .. (aoeCheck.detail or "") .. "|r"
        elseif aoeCheck.severity == "yellow" then
            f.aoeBox:SetBackdropColor(0.18, 0.13, 0.04, 0.90)
            f.aoeBox:SetBackdropBorderColor(0.92, 0.72, 0.25, 0.72)
            txt = Hex(T.Section.Gold) .. aoeCheck.header .. "|r\n|cffe6e6ea" .. (aoeCheck.detail or "") .. "|r"
            if aoeCheck.tip and aoeCheck.tip ~= "" then
                txt = txt .. "\n|cff9da6b2" .. aoeCheck.tip .. "|r"
            end
        else
            f.aoeBox:SetBackdropColor(0.20, 0.06, 0.06, 0.90)
            f.aoeBox:SetBackdropBorderColor(0.92, 0.32, 0.32, 0.78)
            txt = Hex(T.Section.Red) .. aoeCheck.header .. "|r\n|cffeaecef" .. (aoeCheck.detail or "") .. "|r"
            if aoeCheck.tip and aoeCheck.tip ~= "" then
                txt = txt .. "\n|cffb5bbc4" .. aoeCheck.tip .. "|r"
            end
        end
        f.aoeBox:ClearAllPoints()
        if proseTxt ~= "" then
            f.aoeBox:SetPoint("TOPLEFT", f.proseFS, "BOTTOMLEFT", 0, -6)
        else
            f.aoeBox:SetPoint("TOPLEFT", f.body.head, "BOTTOMLEFT", 0, -10)
        end
        f.aoeBox:SetPoint("RIGHT", f.body, "RIGHT", 0, 0)
        f.warnFS:SetText(txt)
        local textH = f.warnFS:GetStringHeight() or 12
        aoeBoxH = math.max(20, math.floor(textH + 10.5))
        f.aoeBox:SetHeight(aoeBoxH)
        f.aoeBox:Show()
    else
        f.aoeBox._check = nil
        f.warnFS:SetText("")
        f.aoeBox:Hide()
    end

    -- 4. Interactive clickable objectives checklist and the action button
    f.objBox:ClearAllPoints()
    if hasWarn then
        f.objBox:SetPoint("TOPLEFT", f.aoeBox, "BOTTOMLEFT", 0, -6)
        f.objBox:SetPoint("RIGHT", f.body, "RIGHT", 0, 0)
    elseif proseTxt ~= "" then
        f.objBox:SetPoint("TOPLEFT", f.proseFS, "BOTTOMLEFT", 0, -6)
        f.objBox:SetPoint("RIGHT", f.body, "RIGHT", 0, 0)
    else
        f.objBox:SetPoint("TOPLEFT", f.body.head, "BOTTOMLEFT", 0, -10)
        f.objBox:SetPoint("RIGHT", f.body, "RIGHT", 0, 0)
    end

    for _, r in ipairs(f.objRows or {}) do r:Hide() end
    local actionSpec = nil
    local rowIdx, objH = 0, 0
    local actions = step.actions or {}
    if #actions > 0 then
        for aIdx, act in ipairs(actions) do
            local done, lbl, realDone, manual = SLG.Engine:EvalAction(act, SLG.Engine.stepIdx, aIdx)
            rowIdx = rowIdx + 1
            local row = self:AcquireCheckRow(f.objBox, f.objRows, rowIdx)
            row:ClearAllPoints()
            row:SetPoint("TOPLEFT", 0, -objH)
            objH = objH + self:ConfigureCheckRow(row, done, realDone, manual, lbl, SLG.Engine.stepIdx, aIdx, false) + 2
            if not done and not actionSpec then
                if act.type == "hs" then
                    actionSpec = { attrType = "macro", macrotext = "/use item:6948", label = "Use Hearthstone" }
                elseif act.type == "cast" and act.spellId then
                    local spName = SLG.GetSpellInfo(act.spellId) or "Teleport"
                    actionSpec = { attrType = "spell", spell = spName, label = "Cast " .. spName }
                end
            end
        end
    else
        -- Pure note/instruction step: still give the player a clickable checkbox to mark done!
        rowIdx = 1
        local row = self:AcquireCheckRow(f.objBox, f.objRows, 1)
        row:ClearAllPoints()
        row:SetPoint("TOPLEFT", 0, 0)
        objH = self:ConfigureCheckRow(row, false, false, false, "Mark step done", SLG.Engine.stepIdx, 1, true) + 2
    end

    -- Clickable alternate vendor/trainer & vendor-recipe pin pills
    f.locRows = f.locRows or {}
    for _, lr in ipairs(f.locRows) do lr:Hide() end
    if step.altLocations and #step.altLocations > 0 then
        objH = objH + 3
        local selKey = step._selectedLocKey
        for lIdx, loc in ipairs(step.altLocations) do
            local lr = self:AcquireLocRow(f.objBox, f.locRows, lIdx)
            local lKey = loc.key or ((loc.npc or "farm") .. ":" .. (loc.zone or ""))
            local isAct = (selKey and selKey == lKey) or false
            lr.locData = loc
            lr.stepIdx = SLG.Engine.stepIdx
            lr.isActiveLoc = isAct
            if isAct then
                lr:SetBackdropColor(0.08, 0.16, 0.11, 0.90)
                lr:SetBackdropBorderColor(0.35, 0.80, 0.48, 0.78)
                lr.fs:SetText(Hex(T.Section.Green) .. "• Active:|r " .. (loc.label or loc.zone))
            else
                lr:SetBackdropColor(0.08, 0.12, 0.16, 0.85)
                lr:SetBackdropBorderColor(0.28, 0.56, 0.80, 0.45)
                lr.fs:SetText(Hex(T.Section.Blue) .. "» Pin:|r " .. (loc.label or loc.zone))
            end
            lr:ClearAllPoints()
            lr:SetPoint("TOPLEFT", 0, -objH)
            objH = objH + 20
        end
    end
    f.objBox:SetHeight(math.max(1, objH))

    self:UpdateTargetButton(step, SLG.Engine.stepIdx)
    if not actionSpec and step.useItemId then
        actionSpec = { attrType = "macro", macrotext = "/use item:" .. tostring(step.useItemId), label = "Use quest item" }
    elseif not actionSpec and step.target then
        actionSpec = { attrType = "macro", macrotext = "/cleartarget [dead]\n/targetexact " .. step.target .. "\n/target " .. step.target, label = "Target " .. step.target, isTarget = true }
    elseif not actionSpec and self._currentTargetName then
        actionSpec = { attrType = "macro", macrotext = self._appliedTargetMacro or self.pendingTargetMacro or ("/target " .. self._currentTargetName), label = "Target " .. self._currentTargetName, isTarget = true }
    end
    self:ApplyActionButton(actionSpec)

    -- 5. Fit the height to the content
    local proseH = (proseTxt ~= "") and (f.proseFS:GetStringHeight() or 0) or 0
    local bodyH = (f.body.head:GetStringHeight() or 12) + 10 + proseH
        + (hasWarn and (aoeBoxH + 6) or 0)
        + ((proseH > 0 or hasWarn) and 6 or 0) + objH
    local stickyH = sticky:IsShown() and (sticky:GetHeight() + 14) or 0
    local actionH = actionSpec and (ACTION_H + 10) or 0
    local totalH = HEADER_H + 10 + stickyH + bodyH + 12 + actionH + FOOTER_H + 8
    local newH = math.max(150, math.min(760, math.floor(totalH + 0.5)))
    if InCombatLockdown and InCombatLockdown() then
        self.pendingHeight = newH
    else
        self.pendingHeight = nil
        f:SetHeight(newH)
    end
    self:RefreshUpcoming()
    if self.shopFrame and self.shopFrame:IsShown() then
        self:RefreshShoppingList()
    end
end

-- ============================================================================
-- Profession Shopping List Window (1-click AH + Vendor mat checklist)
-- ============================================================================
local SHOP_W, SHOP_H = 368, 430

local function TrySearchAuctionHouse(itemName, itemId, itemLink)
    if not itemName or itemName == "" then return false end
    local ahf = _G.AuctionHouseFrame
    local af = _G.AuctionFrame
    local ahOpen = (SLG._ahOpen == true) or (ahf and ahf:IsShown()) or (af and af:IsShown())

    -- 1. Auctionator Shopping tab (when visibly active)
    local atr = _G.AuctionatorShoppingFrame or _G.AuctionatorShoppingTabFrame
    if atr and atr:IsShown() and atr.SearchOptions and atr.SearchOptions.SearchString then
        pcall(function()
            atr.SearchOptions.SearchString:SetText(itemName)
            if atr.SearchOptions.SearchButton and atr.SearchOptions.SearchButton.Click then
                atr.SearchOptions.SearchButton:Click()
            end
        end)
        return true, "Auctionator"
    end

    -- 2. TradeSkillMaster (TSM) Auction UI — hooks ChatEdit_InsertLink via ItemLinked when AH is open
    if ahOpen and (_G.TSM_API or _G.TradeSkillMaster) and _G.ChatEdit_InsertLink then
        local chatActive = _G.ChatEdit_GetActiveWindow and _G.ChatEdit_GetActiveWindow()
        if not chatActive then
            -- Ensure Blizzard's own SearchBox isn't focused so it doesn't swallow the link without searching
            if ahf and ahf.SearchBar and ahf.SearchBar.SearchBox and ahf.SearchBar.SearchBox.HasFocus
                and ahf.SearchBar.SearchBox:HasFocus() and ahf.SearchBar.SearchBox.ClearFocus then
                pcall(ahf.SearchBar.SearchBox.ClearFocus, ahf.SearchBar.SearchBox)
            end
            local link = itemLink
            if (not link or link == "") and itemId and SLG.GetItemInfo then
                link = select(2, SLG.GetItemInfo(itemId))
            end
            if (not link or link == "") and itemId then
                link = "|cffffffff|Hitem:" .. tostring(itemId) .. "::::::::::::|h[" .. itemName .. "]|h|r"
            end
            if link then
                local ok, handled = pcall(_G.ChatEdit_InsertLink, link)
                if ok and handled then
                    return true, "TSM"
                end
            end
        end
    end

    -- 3. Modern / WoW Forever Blizzard AuctionHouseFrame
    if ahf and ahf:IsShown() then
        if ahf.SearchBar and ahf.SearchBar.SearchBox then
            pcall(function()
                ahf.SearchBar.SearchBox:SetText(itemName)
                if ahf.SearchBar.StartSearch then
                    ahf.SearchBar:StartSearch()
                elseif ahf.SearchBar.SearchButton and ahf.SearchBar.SearchButton.Click then
                    ahf.SearchBar.SearchButton:Click()
                end
            end)
            return true, "AH"
        end
    end

    -- 4. Classic Era AuctionFrame
    if af and af:IsShown() and _G.BrowseName then
        pcall(function()
            _G.BrowseName:SetText(itemName)
            if _G.AuctionFrameBrowse_Search then
                _G.AuctionFrameBrowse_Search()
            elseif _G.BrowseSearchButton and _G.BrowseSearchButton.Click then
                _G.BrowseSearchButton:Click()
            end
        end)
        return true, "AH"
    end
    return false
end
UI.TrySearchAuctionHouse = function(_, itemName, itemId, itemLink)
    return TrySearchAuctionHouse(itemName, itemId, itemLink)
end

function UI:GetShoppingGuide()
    local g = SLG.Engine and SLG.Engine.currentGuide
    if g and g.pack == "professions" then return g end
    local lastProfId = SLG_CharDB and SLG_CharDB.lastGuideByPack and SLG_CharDB.lastGuideByPack["professions"]
    if lastProfId and SLG.GuidesById[lastProfId] then
        return SLG.GuidesById[lastProfId]
    end
    return nil
end

function UI:BuildShoppingList()
    if self.shopFrame then return end

    local sf = CreateFrame("Frame", "SLG_ShoppingListFrame", UIParent, "BackdropTemplate")
    sf:SetSize(SHOP_W, SHOP_H)
    sf:SetFrameStrata("DIALOG")
    sf:SetClampedToScreen(true)
    sf:SetMovable(true)
    sf:EnableMouse(true)
    sf:RegisterForDrag("LeftButton")
    sf:SetScript("OnDragStart", function(b) b:StartMoving() end)
    sf:SetScript("OnDragStop", function(b)
        b:StopMovingOrSizing()
        local p, _, rp, x, y = b:GetPoint()
        SLG_DB.shopPoint = { p, "UIParent", rp, math.floor(x + 0.5), math.floor(y + 0.5) }
    end)

    local pt = SLG_DB.shopPoint or { "CENTER", "UIParent", "CENTER", 0, 20 }
    sf:SetPoint(pt[1], UIParent, pt[3], pt[4], pt[5])
    sf:SetBackdrop({ bgFile = "Interface\\Buttons\\WHITE8X8", edgeFile = "Interface\\Buttons\\WHITE8X8", edgeSize = 1 })
    sf:SetBackdropColor(unpack(T.Window))
    sf:SetBackdropBorderColor(unpack(T.Edge))

    local topBar = sf:CreateTexture(nil, "ARTWORK")
    topBar:SetColorTexture(T.Accent[1], T.Accent[2], T.Accent[3], 1)
    topBar:SetHeight(2)
    topBar:SetPoint("TOPLEFT", 1, -1)
    topBar:SetPoint("TOPRIGHT", -1, -1)

    local title = sf:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    title:SetPoint("TOPLEFT", PAD, -11)
    title:SetPoint("RIGHT", sf, "RIGHT", -36, 0)
    title:SetJustifyH("LEFT")
    title:SetTextColor(unpack(T.Accent))
    title:SetText("Profession Shopping List")
    sf.titleFS = title

    local sub = sf:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    sub:SetPoint("TOPLEFT", title, "BOTTOMLEFT", 0, -2)
    sub:SetPoint("RIGHT", sf, "RIGHT", -PAD, 0)
    sub:SetJustifyH("LEFT")
    sub:SetTextColor(unpack(T.Muted))
    sf.subFS = sub

    local close = TextButton(sf, "x", "Close")
    close:SetPoint("TOPRIGHT", -8, -8)
    close:SetScript("OnClick", function() sf:Hide() end)

    local hdrLine = Hairline(sf)
    hdrLine:SetPoint("TOPLEFT", 1, -44)
    hdrLine:SetPoint("TOPRIGHT", -1, -44)

    -- Scope tabs ("Current Bracket" | "All to 300") + "Hide Owned" toggle
    local tabNext = MakeTabButton(sf, "Current Bracket", 112, 22)
    tabNext:SetPoint("TOPLEFT", PAD, -52)
    tabNext:SetScript("OnClick", function()
        SLG_DB.shopScope = "next"
        self:RefreshShoppingList()
    end)
    sf.tabNext = tabNext

    local tabAll = MakeTabButton(sf, "All to 300", 96, 22)
    tabAll:SetPoint("LEFT", tabNext, "RIGHT", 6, 0)
    tabAll:SetScript("OnClick", function()
        SLG_DB.shopScope = "all"
        self:RefreshShoppingList()
    end)
    sf.tabAll = tabAll

    local hideBtn = MakeTabButton(sf, "Hide Owned", 96, 22)
    hideBtn:SetPoint("TOPRIGHT", -PAD, -52)
    hideBtn:SetScript("OnClick", function()
        SLG_DB.shopHideOwned = not (SLG_DB.shopHideOwned and true or false)
        self:RefreshShoppingList()
    end)
    sf.hideBtn = hideBtn

    -- Scroll area
    local scroll = CreateFrame("ScrollFrame", nil, sf, "UIPanelScrollFrameTemplate")
    UI.SkinScroll(scroll) -- 1.5.1: Gear Judge 3.12.0's slim scrollbar when it is loaded
    scroll:SetPoint("TOPLEFT", PAD, -82)
    scroll:SetPoint("BOTTOMRIGHT", -28, 44)
    local content = CreateFrame("Frame", nil, scroll)
    content:SetSize(SHOP_W - PAD - 32, 300)
    scroll:SetScrollChild(content)
    sf.scroll = scroll
    sf.content = content
    sf.headers = {}
    sf.rows = {}

    local emptyFS = content:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    emptyFS:SetPoint("TOPLEFT", 4, -14)
    emptyFS:SetWidth(SHOP_W - PAD - 40)
    emptyFS:SetJustifyH("CENTER")
    emptyFS:SetTextColor(unpack(T.Section.Green))
    emptyFS:Hide()
    sf.emptyFS = emptyFS

    -- Footer: Refresh Prices | Copy List | Total Cost
    local footLine = Hairline(sf)
    footLine:SetPoint("BOTTOMLEFT", PAD, 38)
    footLine:SetPoint("BOTTOMRIGHT", -PAD, 38)

    local refBtn = MakeTabButton(sf, "Refresh Prices", 96, 22)
    refBtn:SetPoint("BOTTOMLEFT", PAD, 9)
    refBtn:SetScript("OnClick", function()
        if SLG.Professions then SLG.Professions:RefreshAll(true) end
        self:RefreshShoppingList()
    end)
    sf.refBtn = refBtn

    local copyBtn = MakeTabButton(sf, "Copy List", 76, 22)
    copyBtn:SetPoint("LEFT", refBtn, "RIGHT", 6, 0)
    copyBtn:SetScript("OnClick", function()
        if self._lastShopList and SLG.Professions then
            local txt = SLG.Professions:BuildExportText(self._lastShopList, SLG_DB.shopHideOwned and true or false)
            self:ShowShoppingExport(txt)
        end
    end)
    sf.copyBtn = copyBtn

    local totalFS = sf:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    totalFS:SetPoint("BOTTOMRIGHT", -PAD, 14)
    totalFS:SetJustifyH("RIGHT")
    sf.totalFS = totalFS

    -- Embedded copy-text overlay (Ctrl+C ready)
    local exp = CreateFrame("Frame", nil, sf, "BackdropTemplate")
    exp:SetPoint("TOPLEFT", PAD, -82)
    exp:SetPoint("BOTTOMRIGHT", -PAD, 44)
    exp:SetFrameLevel((sf:GetFrameLevel() or 10) + 20)
    exp:SetBackdrop({ bgFile = "Interface\\Buttons\\WHITE8X8", edgeFile = "Interface\\Buttons\\WHITE8X8", edgeSize = 1 })
    exp:SetBackdropColor(0.05, 0.05, 0.07, 0.98)
    exp:SetBackdropBorderColor(unpack(T.Accent))
    local expLbl = exp:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    expLbl:SetPoint("TOPLEFT", 10, -8)
    expLbl:SetText("Press Ctrl+C to copy your shopping list:")
    expLbl:SetTextColor(unpack(T.Section.Gold))
    local expClose = TextButton(exp, "x", "Close copy box")
    expClose:SetPoint("TOPRIGHT", -6, -4)
    expClose:SetScript("OnClick", function() exp:Hide() end)
    local expScroll = CreateFrame("ScrollFrame", nil, exp, "UIPanelScrollFrameTemplate")
    UI.SkinScroll(expScroll) -- 1.5.1: Gear Judge 3.12.0's slim scrollbar when it is loaded
    expScroll:SetPoint("TOPLEFT", 8, -26)
    expScroll:SetPoint("BOTTOMRIGHT", -28, 8)
    local eb = CreateFrame("EditBox", nil, expScroll)
    eb:SetMultiLine(true)
    eb:SetFontObject("GameFontHighlightSmall")
    eb:SetWidth(SHOP_W - PAD * 2 - 42)
    eb:SetAutoFocus(false)
    eb:SetScript("OnEscapePressed", function() exp:Hide() end)
    expScroll:SetScrollChild(eb)
    exp.eb = eb
    exp:Hide()
    sf.exportBox = exp

    sf:Hide()
    if UISpecialFrames then
        table.insert(UISpecialFrames, "SLG_ShoppingListFrame")
    end
    self.shopFrame = sf
end

function UI:ShowShoppingExport(text)
    local sf = self.shopFrame
    if not sf or not sf.exportBox then return end
    sf.exportBox:Show()
    sf.exportBox.eb:SetText(text or "")
    sf.exportBox.eb:SetFocus()
    sf.exportBox.eb:HighlightText()
end

function UI:AcquireShopHeader(idx)
    local sf = self.shopFrame
    local h = sf.headers[idx]
    if h then h:Show(); return h end
    h = Heading(sf.content, "Gold")
    sf.headers[idx] = h
    return h
end

function UI:AcquireShopRow(idx)
    local sf = self.shopFrame
    local row = sf.rows[idx]
    if row then row:Show(); return row end
    local w = SHOP_W - PAD - 36
    row = CreateFrame("Button", nil, sf.content)
    row:SetSize(w, 26)
    row:RegisterForClicks("LeftButtonUp")

    local bg = row:CreateTexture(nil, "BACKGROUND")
    bg:SetAllPoints()
    bg:SetColorTexture(1, 1, 1, 0.06)
    bg:Hide()
    row.bg = bg

    local icon = row:CreateTexture(nil, "ARTWORK")
    icon:SetSize(18, 18)
    icon:SetPoint("LEFT", 2, 0)
    icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
    row.icon = icon

    local nameFS = row:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    nameFS:SetPoint("LEFT", icon, "RIGHT", 6, 0)
    nameFS:SetPoint("RIGHT", row, "RIGHT", -124, 0)
    nameFS:SetJustifyH("LEFT")
    nameFS:SetWordWrap(false)
    row.nameFS = nameFS

    local qtyFS = row:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    qtyFS:SetPoint("RIGHT", row, "RIGHT", -60, 0)
    qtyFS:SetWidth(62)
    qtyFS:SetJustifyH("RIGHT")
    row.qtyFS = qtyFS

    local costFS = row:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    costFS:SetPoint("RIGHT", row, "RIGHT", -2, 0)
    costFS:SetWidth(56)
    costFS:SetJustifyH("RIGHT")
    row.costFS = costFS

    row:SetScript("OnEnter", function(b)
        b.bg:Show()
        local it = b.itemData
        if not it then return end
        GameTooltip:SetOwner(b, "ANCHOR_RIGHT")
        if GameTooltip.SetItemByID then
            pcall(GameTooltip.SetItemByID, GameTooltip, it.itemId)
        else
            GameTooltip:SetText(it.name, 1, 1, 1)
        end
        GameTooltip:AddLine(" ")
        GameTooltip:AddDoubleLine("Need / Have (Bags+Bank):", string.format("%d / %d", it.need, it.have), 0.78, 0.78, 0.80, 1, 1, 1)
        if it.missing > 0 then
            GameTooltip:AddDoubleLine("Still to buy:", tostring(it.missing), 1, 0.82, 0, 1, 0.82, 0)
        else
            GameTooltip:AddLine("You already have enough in bags/bank!", 0.2, 1, 0.4)
        end
        if SLG.Professions and it.unitPrice and it.unitPrice > 0 then
            GameTooltip:AddDoubleLine(
                "Unit price (" .. (it.src or "Est.") .. "):",
                SLG.Professions:FormatCopper(it.unitPrice),
                0.70, 0.70, 0.74, 0.95, 0.85, 0.35
            )
            if it.missing > 0 then
                GameTooltip:AddDoubleLine(
                    "Remaining cost:",
                    SLG.Professions:FormatCopper(it.totalCost),
                    0.70, 0.70, 0.74, 1, 0.82, 0
                )
            end
        end
        if it.breakdown and #it.breakdown > 1 then
            GameTooltip:AddLine("Breakdown across brackets:", 0.55, 0.78, 1.0)
            for _, part in ipairs(it.breakdown) do
                GameTooltip:AddDoubleLine("  " .. part.label, tostring(part.qty), 0.75, 0.75, 0.78, 0.95, 0.95, 0.95)
            end
            GameTooltip:AddLine("Tip: Use 'Current Bracket' tab to match only the NOW step.", 0.55, 0.55, 0.58)
        end
        if it.vendorNpc then
            GameTooltip:AddLine("Vendor: " .. it.vendorNpc .. (it.vendorZone and (" (" .. it.vendorZone .. ")") or ""), 0.5, 0.85, 1.0)
        end
        GameTooltip:AddLine("Click: search AH / TSM (when open) · Shift-click: link", 0.55, 0.55, 0.58)
        GameTooltip:Show()
    end)
    row:SetScript("OnLeave", function(b)
        b.bg:Hide()
        GameTooltip:Hide()
    end)
    row:SetScript("OnClick", function(b)
        local it = b.itemData
        if not it then return end
        local link = SLG.GetItemInfo and select(2, SLG.GetItemInfo(it.itemId))
        if IsShiftKeyDown and IsShiftKeyDown() then
            if link and ChatEdit_InsertLink and ChatEdit_InsertLink(link) then return end
            SLG:Print(string.format("%s — need %d (have %d)", link or it.name, it.need, it.have))
            return
        end
        local searched, via = TrySearchAuctionHouse(it.name, it.itemId, link)
        if searched then
            SLG:Print("Searching " .. (via or "AH") .. " for |cff00ccff" .. it.name .. "|r (need " .. tostring(it.missing > 0 and it.missing or it.need) .. ").")
        else
            local costTxt = (SLG.Professions and it.totalCost and it.totalCost > 0)
                and (" · ~" .. SLG.Professions:FormatCopper(it.totalCost)) or ""
            SLG:Print(string.format("%s — buy |cffffff00%d|r (have %d/%d)%s", link or it.name, it.missing, it.have, it.need, costTxt))
        end
    end)

    sf.rows[idx] = row
    return row
end

function UI:RefreshShoppingList()
    local sf = self.shopFrame
    if not sf or not SLG.Professions then return end

    local g = self:GetShoppingGuide()
    local scope = (SLG_DB.shopScope == "next") and "next" or "all"
    local hideOwned = SLG_DB.shopHideOwned and true or false

    local function styleTab(btn, active)
        btn.active = active
        btn.bar:SetShown(active)
        if active then
            btn:SetBackdropColor(T.Accent[1] * 0.22, T.Accent[2] * 0.22, T.Accent[3] * 0.22, 0.92)
            btn:SetBackdropBorderColor(T.Accent[1] * 0.65, T.Accent[2] * 0.65, T.Accent[3] * 0.65, 1)
            btn.fs:SetTextColor(unpack(T.Accent))
        else
            btn:SetBackdropColor(unpack(T.Panel))
            btn:SetBackdropBorderColor(unpack(T.Edge))
            btn.fs:SetTextColor(unpack(T.Muted))
        end
    end
    styleTab(sf.tabNext, scope == "next")
    styleTab(sf.tabAll, scope == "all")
    styleTab(sf.hideBtn, hideOwned)

    for _, h in ipairs(sf.headers) do h:Hide() end
    for _, r in ipairs(sf.rows) do r:Hide() end
    sf.emptyFS:Hide()

    if not g then
        sf.titleFS:SetText("Profession Shopping List")
        sf.subFS:SetText("Open any Profession chapter first (/slg prof)")
        sf.totalFS:SetText("")
        sf.emptyFS:SetText("Select a profession guide from the Chapters (=) -> Professions tab.")
        sf.emptyFS:SetTextColor(unpack(T.Muted))
        sf.emptyFS:Show()
        self._lastShopList = nil
        return
    end

    local list = SLG.Professions:BuildShoppingList(g, scope)
    self._lastShopList = list

    sf.titleFS:SetText(list.profName .. " Shopping List")
    local scopeTag = (scope == "next" and list.bracketLabel) and ("Bracket " .. list.bracketLabel) or "To 300"
    if list.totalNeedCount == 0 then
        sf.subFS:SetText(string.format("Skill %d/%d · No buyout mats needed", list.curSkill, list.maxRank))
    elseif list.totalMissingCount == 0 then
        sf.subFS:SetText(string.format("Skill %d/%d · %s · %sAll mats in bags/bank!|r",
            list.curSkill, list.maxRank, scopeTag, Hex(T.Section.Green)))
    else
        sf.subFS:SetText(string.format("Skill %d/%d · %s · %d to buy · %s",
            list.curSkill, list.maxRank, scopeTag, list.totalMissingCount, list.priceSource or "Est."))
    end

    local y = 4
    local hIdx, rIdx = 0, 0

    local function renderSection(titleText, colorKey, items, sectionCost)
        local visible = {}
        for _, it in ipairs(items or {}) do
            if not hideOwned or it.missing > 0 then
                table.insert(visible, it)
            end
        end
        if #visible == 0 then return end
        hIdx = hIdx + 1
        local hdr = self:AcquireShopHeader(hIdx)
        local suffix = (sectionCost and sectionCost > 0) and ("  ·  ~" .. SLG.Professions:FormatCopper(sectionCost)) or ""
        hdr:SetHeading(titleText .. suffix, colorKey)
        hdr:ClearAllPoints()
        hdr:SetPoint("TOPLEFT", 2, -y)
        y = y + 20

        for _, it in ipairs(visible) do
            rIdx = rIdx + 1
            local row = self:AcquireShopRow(rIdx)
            row.itemData = it
            local tex = SLG.GetItemIcon and SLG.GetItemIcon(it.itemId)
            row.icon:SetTexture(tex or "Interface\\Icons\\INV_Misc_QuestionMark")
            row.nameFS:SetText(it.name)
            if it.missing <= 0 then
                row.nameFS:SetTextColor(0.55, 0.85, 0.55)
                row.qtyFS:SetText(string.format("%d/%d", it.have, it.need))
                row.qtyFS:SetTextColor(unpack(T.Section.Green))
                row.costFS:SetText("Done")
                row.costFS:SetTextColor(unpack(T.Section.Green))
            else
                -- the row leads with what is left to buy; owned/needed sits dimmed after the name
                row.nameFS:SetTextColor(unpack(T.Text))
                if it.have > 0 then
                    row.nameFS:SetText(string.format("%s  %s(have %d/%d)|r", it.name, Hex(T.Muted), it.have, it.need))
                end
                row.qtyFS:SetText(string.format("Buy %d", it.missing))
                row.qtyFS:SetTextColor(unpack(T.Section.Gold))
                row.costFS:SetText(SLG.Professions:FormatCopper(it.totalCost))
                row.costFS:SetTextColor(unpack(T.Muted))
            end
            row:ClearAllPoints()
            row:SetPoint("TOPLEFT", 0, -y)
            y = y + 27
        end
        y = y + 8
    end

    renderSection("Auction House", "Gold", list.ahItems, list.ahCost)
    renderSection("Vendor / Recipes", "Blue", list.vendorItems, list.vendorCost)

    if rIdx == 0 then
        if list.totalNeedCount == 0 then
            sf.emptyFS:SetText("This profession route gathers its own mats — no shopping list needed!")
            sf.emptyFS:SetTextColor(unpack(T.Muted))
        else
            sf.emptyFS:SetText("All required materials are already in your bags/bank!")
            sf.emptyFS:SetTextColor(unpack(T.Section.Green))
        end
        sf.emptyFS:Show()
        y = 60
    end

    sf.content:SetHeight(math.max(260, y + 10))
    if list.totalCost > 0 then
        sf.totalFS:SetText(Hex(T.Muted) .. "Est. |r" .. Hex(T.Section.Gold) .. SLG.Professions:FormatCopper(list.totalCost) .. "|r")
    else
        sf.totalFS:SetText(Hex(T.Section.Green) .. "Ready to craft!|r")
    end
end

function UI:ToggleShoppingList()
    if not self.shopFrame then self:BuildShoppingList() end
    if self.shopFrame:IsShown() then
        self.shopFrame:Hide()
    else
        if self.shopFrame.exportBox then self.shopFrame.exportBox:Hide() end
        self:RefreshShoppingList()
        self.shopFrame:Show()
    end
end

function UI:OpenShoppingList()
    if not self.shopFrame then self:BuildShoppingList() end
    if self.shopFrame.exportBox then self.shopFrame.exportBox:Hide() end
    self:RefreshShoppingList()
    self.shopFrame:Show()
end

-- ============================================================================
-- Route Setup: first-run window (and /slg setup). Gear Judge's Home page look: a banner with your portrait and
-- class art, gold section titles, one accent (your class colour) on whatever is picked.
-- ============================================================================
local OB_W, OB_PAD, OB_GAP, OB_BANNER = 600, 16, 8, 78
local FLAT = { bgFile = "Interface\\Buttons\\WHITE8X8", edgeFile = "Interface\\Buttons\\WHITE8X8", edgeSize = 1 }

-- Fade between two alphas of one colour; a flat fill where gradients aren't there
local function Fade(tex, dir, c, from, to)
    tex:SetColorTexture(1, 1, 1, 1)
    if tex.SetGradient and CreateColor
        and pcall(tex.SetGradient, tex, dir, CreateColor(c[1], c[2], c[3], from), CreateColor(c[1], c[2], c[3], to)) then return end
    tex:SetColorTexture(c[1], c[2], c[3], math.max(from, to) * 0.5)
end

local function SetupTitle(parent, text)
    local fs = parent:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    fs:SetText(string.upper(text))
    fs:SetTextColor(unpack(T.Section.Gold))
    local line = parent:CreateTexture(nil, "ARTWORK")
    line:SetHeight(1)
    line:SetPoint("TOPLEFT", fs, "BOTTOMLEFT", 0, -4)
    line:SetWidth(OB_W - OB_PAD * 2)
    Fade(line, "HORIZONTAL", T.Accent, 0.6, 0)
    return fs
end

-- Pick-one card: icon, title and what it means. wide = the text sits beside the icon, not under it.
local function MakeChoiceCard(parent, w, h, icon, title, desc, wide, onClick)
    local b = CreateFrame("Button", nil, parent, "BackdropTemplate")
    b:SetSize(w, h)
    b:SetBackdrop(FLAT)

    b.top = b:CreateTexture(nil, "ARTWORK", nil, 2)
    b.top:SetHeight(2)
    b.top:SetPoint("TOPLEFT", 1, -1)
    b.top:SetPoint("TOPRIGHT", -1, -1)
    b.top:SetColorTexture(T.Accent[1], T.Accent[2], T.Accent[3], 1)
    b.glow = b:CreateTexture(nil, "BACKGROUND", nil, 2)
    b.glow:SetPoint("TOPLEFT", 1, -1)
    b.glow:SetPoint("BOTTOMRIGHT", -1, 1)
    Fade(b.glow, "VERTICAL", T.Accent, 0.03, 0.22)

    b.rim = b:CreateTexture(nil, "BORDER")
    b.rim:SetSize(38, 38)
    b.rim:SetPoint("TOPLEFT", 11, -12)
    b.icon = b:CreateTexture(nil, "ARTWORK")
    b.icon:SetPoint("TOPLEFT", b.rim, 1, -1)
    b.icon:SetPoint("BOTTOMRIGHT", b.rim, -1, 1)
    b.icon:SetTexture(icon)
    b.icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)

    b.tFS = b:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    b.tFS:SetJustifyH("LEFT")
    b.tFS:SetText(title)
    b.dFS = b:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    b.dFS:SetJustifyH("LEFT")
    b.dFS:SetJustifyV("TOP")
    b.dFS:SetWordWrap(true)
    b.dFS:SetSpacing(2)
    b.dFS:SetText(desc)
    if wide then
        b.tFS:SetPoint("TOPLEFT", b.rim, "TOPRIGHT", 10, -1)
        b.dFS:SetPoint("TOPLEFT", b.tFS, "BOTTOMLEFT", 0, -4)
        b.dFS:SetWidth(w - 11 - 38 - 10 - 10)
    else
        b.tFS:SetPoint("LEFT", b.rim, "RIGHT", 10, 0)
        b.dFS:SetPoint("TOPLEFT", b.rim, "BOTTOMLEFT", 0, -9)
        b.dFS:SetWidth(w - 22)
    end
    b.tFS:SetWidth(w - 11 - 38 - 10 - 10)

    function b:Paint(over)
        local on, a = self._sel, T.Accent
        self.top:SetShown(on)
        self.glow:SetShown(on)
        self.icon:SetDesaturated(not on and not over)
        self.icon:SetAlpha((on or over) and 1 or 0.6)
        self.dFS:SetTextColor(unpack(on and T.Text or T.Muted))
        if on then
            self:SetBackdropColor(a[1] * 0.08, a[2] * 0.08, a[3] * 0.08, 0.95)
            self:SetBackdropBorderColor(a[1], a[2], a[3], 0.8)
            self.rim:SetColorTexture(a[1], a[2], a[3], 1)
            self.tFS:SetTextColor(unpack(T.Value))
        else
            self:SetBackdropColor(T.Panel[1], T.Panel[2], T.Panel[3], over and 1 or 0.8)
            self:SetBackdropBorderColor(1, 1, 1, over and 0.3 or 0.1)
            self.rim:SetColorTexture(1, 1, 1, over and 0.4 or 0.18)
            self.tFS:SetTextColor(unpack(T.Text))
        end
    end
    function b:SetSelected(on)
        self._sel = on and true or false
        self:Paint(self:IsMouseOver())
    end
    b:SetScript("OnEnter", function(self) self:Paint(true) end)
    b:SetScript("OnLeave", function(self) self:Paint(false) end)
    b:SetScript("OnClick", onClick)
    return b
end

local function MakeMiniCheck(parent, w, label, getFn, setFn)
    local row = CreateFrame("Button", nil, parent, "BackdropTemplate")
    row:SetSize(w, 26)
    row:SetBackdrop(FLAT)
    row:SetBackdropColor(T.Panel[1], T.Panel[2], T.Panel[3], 0.8)
    row:SetBackdropBorderColor(1, 1, 1, 0.1)

    local box = CreateFrame("Frame", nil, row, "BackdropTemplate")
    box:SetSize(13, 13)
    box:SetPoint("LEFT", 11, 0)
    box:SetBackdrop(FLAT)
    box:SetBackdropColor(0.04, 0.04, 0.05, 1)
    box:SetBackdropBorderColor(1, 1, 1, 0.28)
    local fill = box:CreateTexture(nil, "ARTWORK")
    fill:SetPoint("TOPLEFT", 3, -3)
    fill:SetPoint("BOTTOMRIGHT", -3, 3)
    fill:SetColorTexture(T.Accent[1], T.Accent[2], T.Accent[3], 1)
    row.fill = fill

    local fs = row:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    fs:SetPoint("LEFT", box, "RIGHT", 9, 0)
    fs:SetPoint("RIGHT", -6, 0)
    fs:SetJustifyH("LEFT")
    fs:SetText(label)
    row.fs = fs

    function row:Refresh()
        local on = getFn() and true or false
        self.fill:SetShown(on)
        self.fs:SetTextColor(unpack(on and T.Text or T.Muted))
    end
    row:SetScript("OnEnter", function(self) self:SetBackdropBorderColor(1, 1, 1, 0.3) end)
    row:SetScript("OnLeave", function(self) self:SetBackdropBorderColor(1, 1, 1, 0.1) end)
    row:SetScript("OnClick", function(self)
        setFn(not getFn())
        self:Refresh()
    end)
    return row
end

-- Gear Judge's Home banner: portrait in a class-colour ring, class art (when Gear Judge is there to lend it) behind
local function MakeSetupBanner(ob)
    local a = T.Accent
    local banner = CreateFrame("Frame", nil, ob)
    banner:SetPoint("TOPLEFT", 1, -1)
    banner:SetPoint("TOPRIGHT", -1, -1)
    banner:SetHeight(OB_BANNER)
    banner:SetClipsChildren(true)
    local tint = banner:CreateTexture(nil, "BACKGROUND", nil, 0)
    tint:SetAllPoints()
    Fade(tint, "HORIZONTAL", a, 0.16, 0.02)

    local _, class = UnitClass("player")
    if class and _G.MSC and _G.MSC.Theme then
        -- two halves, so it fades out on both sides
        local file = "Interface\\AddOns\\SharpiesGearJudge\\Textures\\" .. string.sub(class, 1, 1) .. string.lower(string.sub(class, 2)) .. ".tga"
        for half = 1, 2 do
            local art = banner:CreateTexture(nil, "BACKGROUND", nil, 1)
            art:SetTexture(file)
            art:SetSize(140, 280)
            art:SetTexCoord((half - 1) * 0.5, half * 0.5, 0, 1)
            art:SetPoint(half == 1 and "RIGHT" or "LEFT", banner, "CENTER", 130, 0)
            local from, to = (half == 1) and 0 or 0.38, (half == 1) and 0.38 or 0
            if not (art.SetGradient and CreateColor
                and pcall(art.SetGradient, art, "HORIZONTAL", CreateColor(1, 1, 1, from), CreateColor(1, 1, 1, to))) then
                art:SetAlpha(0.2)
            end
        end
    end
    local edge = banner:CreateTexture(nil, "BORDER")
    edge:SetHeight(2)
    edge:SetPoint("BOTTOMLEFT")
    edge:SetPoint("BOTTOMRIGHT")
    Fade(edge, "HORIZONTAL", a, 0.9, 0)

    local round = "Interface\\CharacterFrame\\TempPortraitAlphaMask"
    local ring = banner:CreateTexture(nil, "ARTWORK", nil, 1)
    ring:SetSize(60, 60)
    ring:SetPoint("LEFT", OB_PAD, 0)
    ring:SetTexture(round)
    ring:SetVertexColor(a[1], a[2], a[3], 1)
    local face = banner:CreateTexture(nil, "ARTWORK", nil, 2)
    face:SetSize(54, 54)
    face:SetPoint("CENTER", ring, "CENTER", 0, 0)
    face:SetTexCoord(0.1, 0.9, 0.1, 0.9)
    if banner.CreateMaskTexture and face.AddMaskTexture then
        local mask = banner:CreateMaskTexture()
        mask:SetTexture(round, "CLAMPTOBLACKADDITIVE", "CLAMPTOBLACKADDITIVE")
        mask:SetAllPoints(face)
        face:AddMaskTexture(mask)
    end
    function ob:UpdatePortrait()
        if SetPortraitTexture then SetPortraitTexture(face, "player") end
    end
    -- at login the portrait can arrive after the window opens
    banner:RegisterUnitEvent("UNIT_PORTRAIT_UPDATE", "player")
    banner:SetScript("OnEvent", function() if ob:IsShown() then ob:UpdatePortrait() end end)

    ob.nameFS = banner:CreateFontString(nil, "OVERLAY", "GameFontNormalHuge")
    ob.nameFS:SetPoint("BOTTOMLEFT", ring, "RIGHT", 13, 0)
    ob.nameFS:SetTextColor(a[1], a[2], a[3])
    ob.subFS = banner:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    ob.subFS:SetPoint("TOPLEFT", ring, "RIGHT", 13, -5)
    ob.subFS:SetTextColor(unpack(T.Text))

    local close = TextButton(banner, "×", nil)
    close:SetPoint("TOPRIGHT", -8, -8)
    close:SetScript("OnClick", function()
        if SLG_CharDB then SLG_CharDB.onboarded = true end
        ob:Hide()
    end)
end

function UI:BuildOnboardingFrame()
    if self.onboardFrame then return end
    local ob = CreateFrame("Frame", "SLG_OnboardingFrame", UIParent, "BackdropTemplate")
    ob:SetSize(OB_W, 400)
    ob:SetPoint("TOP", UIParent, "CENTER", 0, 240)
    ob:SetFrameStrata("DIALOG")
    ob:SetMovable(true)
    ob:SetClampedToScreen(true)
    ob:EnableMouse(true)
    ob:RegisterForDrag("LeftButton")
    ob:SetScript("OnDragStart", ob.StartMoving)
    ob:SetScript("OnDragStop", ob.StopMovingOrSizing)
    ob:SetBackdrop(FLAT)
    ob:SetBackdropColor(T.Window[1], T.Window[2], T.Window[3], 0.97)
    ob:SetBackdropBorderColor(1, 1, 1, 0.12)
    if UISpecialFrames then table.insert(UISpecialFrames, "SLG_OnboardingFrame") end
    MakeSetupBanner(ob)

    local innerW = OB_W - OB_PAD * 2

    -- Route
    local y = -(OB_BANNER + 16)
    local s1 = SetupTitle(ob, "How do you want to level?")
    s1:SetPoint("TOPLEFT", OB_PAD, y)
    y = y - 28

    local pathDefs = {
        { id = (SLG:GetPlayerFaction() == "Alliance") and "alliance" or "horde", title = "Questing",
          icon = "Interface\\Icons\\INV_Misc_Map_01", desc = "The quickest quest route to 60, for any class." },
    }
    if SLG:GetPlayerClassBit() == 128 then
        table.insert(pathDefs, { id = "leveling", title = "AoE Mage", icon = "Interface\\Icons\\Spell_Frost_IceStorm",
            desc = "Pull whole camps and kill them with Blizzard. Quests fill the gaps." })
    end
    table.insert(pathDefs, { id = "completionist", title = "Completionist", icon = "Interface\\Icons\\INV_Misc_Book_09",
        desc = "Every quest in every zone, dungeons too. Not the fast way to 60." })

    ob.pathCards = {}
    local cardW = math.floor((innerW - OB_GAP * (#pathDefs - 1)) / #pathDefs)
    local cardH = (#pathDefs > 2) and 118 or 104
    for i, def in ipairs(pathDefs) do
        local c = MakeChoiceCard(ob, cardW, cardH, def.icon, def.title, def.desc, false, function() ob:Pick(def.id) end)
        c:SetPoint("TOPLEFT", OB_PAD + (i - 1) * (cardW + OB_GAP), y)
        c._id, c._title = def.id, def.title
        table.insert(ob.pathCards, c)
    end
    y = y - cardH - 18

    -- Dungeons: only the questing route has the choice, so the section is gone on the others
    local halfW = math.floor((innerW - OB_GAP) / 2)
    local dung = CreateFrame("Frame", nil, ob)
    dung:SetSize(innerW, 28 + 76 + 18)
    dung:SetPoint("TOPLEFT", OB_PAD, y)
    ob.dungSection = dung
    local s2 = SetupTitle(dung, "Run dungeons on the way?")
    s2:SetPoint("TOPLEFT", 0, 0)
    local function SetDungeons(on)
        ob._selDungeons = on and true or false
        ob.soloCard:SetSelected(not ob._selDungeons)
        ob.dungCard:SetSelected(ob._selDungeons)
    end
    ob.soloCard = MakeChoiceCard(dung, halfW, 76, "Interface\\Icons\\Ability_Rogue_Sprint", "Just quests",
        "Stay out in the world and never wait for a group.", true, function() SetDungeons(false) end)
    ob.soloCard:SetPoint("TOPLEFT", 0, -28)
    ob.dungCard = MakeChoiceCard(dung, halfW, 76, "Interface\\Icons\\INV_Misc_Key_03", "Quests and dungeons",
        "Pick up dungeon quests as you pass, and run each one nearby.", true, function() SetDungeons(true) end)
    ob.dungCard:SetPoint("TOPLEFT", halfW + OB_GAP, -28)

    -- What the guide does for you
    local auto = CreateFrame("Frame", nil, ob)
    auto:SetSize(innerW, 28 + 26 * 2 + 6)
    local s3 = SetupTitle(auto, "Let the guide")
    s3:SetPoint("TOPLEFT", 0, 0)
    ob.checks = {
        MakeMiniCheck(auto, halfW, "Accept and turn in quests",
            function() return SLG_DB.autoAccept end,
            function(v) SLG_DB.autoAccept = v; SLG_DB.autoTurnIn = v end),
        MakeMiniCheck(auto, halfW, "Buy spells at class trainers",
            function() return SLG_DB.autoTrain end,
            function(v) SLG_DB.autoTrain = v end),
        MakeMiniCheck(auto, halfW, "Plan roads and flights",
            function() return SLG_DB.useNav and SLG_DB.useTravel end,
            function(v) SLG_DB.useNav = v; SLG_DB.useTravel = v end),
        MakeMiniCheck(auto, halfW, "Pick quest rewards with Gear Judge",
            function() return SLG_DB.autoReward end,
            function(v) SLG_DB.autoReward = v end),
    }
    for i, c in ipairs(ob.checks) do
        c:SetPoint("TOPLEFT", ((i - 1) % 2) * (halfW + OB_GAP), -28 - math.floor((i - 1) / 2) * 32)
    end

    -- Picks a route and fits the window to the sections it needs
    function ob:Pick(id)
        self._selPack = id
        for _, c in ipairs(self.pathCards) do c:SetSelected(c._id == id) end
        self._hasDungeons = (id == "alliance" or id == "horde")
        dung:SetShown(self._hasDungeons)
        SetDungeons(self._selDungeons)
        local top = y - (self._hasDungeons and dung:GetHeight() or 0)
        auto:ClearAllPoints()
        auto:SetPoint("TOPLEFT", OB_PAD, top)
        self:SetHeight(-top + auto:GetHeight() + 16 + 50)
    end

    -- Footer
    local foot = ob:CreateTexture(nil, "BACKGROUND", nil, 1)
    foot:SetPoint("BOTTOMLEFT", 1, 1)
    foot:SetPoint("BOTTOMRIGHT", -1, 1)
    foot:SetHeight(50)
    foot:SetColorTexture(0, 0, 0, 0.3)

    local startBtn = CreateFrame("Button", nil, ob, "BackdropTemplate")
    startBtn:SetSize(160, 30)
    startBtn:SetPoint("BOTTOMRIGHT", -OB_PAD, 10)
    startBtn:SetBackdrop(FLAT)
    startBtn:SetBackdropBorderColor(unpack(T.Accent))
    local function Shade(k) startBtn:SetBackdropColor(T.Accent[1] * k, T.Accent[2] * k, T.Accent[3] * k, 1) end
    Shade(0.25)
    ob.startFS = startBtn:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    ob.startFS:SetPoint("CENTER")
    ob.startFS:SetTextColor(unpack(T.Value))
    startBtn:SetScript("OnEnter", function() Shade(0.4) end)
    startBtn:SetScript("OnLeave", function() Shade(0.25) end)
    ob.startBtn = startBtn

    local footNote = ob:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    footNote:SetPoint("LEFT", ob, "BOTTOMLEFT", OB_PAD, 25)
    footNote:SetPoint("RIGHT", startBtn, "LEFT", -12, 0)
    footNote:SetJustifyH("LEFT")
    footNote:SetText("You can change this later with /slg setup")
    footNote:SetTextColor(unpack(T.Muted))

    startBtn:SetScript("OnClick", function()
        local withDungeons = (ob._hasDungeons and ob._selDungeons) and true or false
        if SLG_CharDB then
            SLG_CharDB.includeDungeons = withDungeons
            SLG_CharDB.onboarded = true
        end
        SLG:SetActivePack(ob._selPack)
        ob:Hide()
        if SLG.Engine then
            SLG.Engine:LoadBestGuideForLevel(UnitLevel("player") or 1)
        end
        if SLG.UI then
            SLG.UI:Refresh()
            if SLG.UI.menu and SLG.UI.menu:IsShown() then SLG.UI:RebuildChapterList() end
        end
        if SLG.Options and SLG.Options.RefreshAll then SLG.Options:RefreshAll() end
        local name = ""
        for _, c in ipairs(ob.pathCards) do if c._id == ob._selPack then name = c._title end end
        SLG:Print("Route set: |cff00ccff" .. name .. "|r" .. (withDungeons and " with dungeons" or ""))
    end)

    ob:Hide()
    self.onboardFrame = ob
end

function UI:ShowOnboarding(force)
    if not force and SLG_CharDB and SLG_CharDB.onboarded then return end
    if not self.onboardFrame then self:BuildOnboardingFrame() end
    local ob = self.onboardFrame
    local lvl = UnitLevel("player") or 1
    ob.nameFS:SetText(UnitName("player") or "Adventurer")
    ob.subFS:SetText(string.format("Level %d %s %s", lvl, UnitRace and UnitRace("player") or "", UnitClass and UnitClass("player") or ""))
    ob.startFS:SetText(string.format("Start at level %d", lvl))

    ob._selDungeons = SLG.IncludeDungeons and SLG:IncludeDungeons() or false
    local pack = ob.pathCards[1]._id
    for _, c in ipairs(ob.pathCards) do
        if c._id == SLG:GetActivePack() then pack = c._id end
    end
    ob:Pick(pack)
    for _, c in ipairs(ob.checks) do c:Refresh() end
    ob:UpdatePortrait()
    ob:Show()
end
