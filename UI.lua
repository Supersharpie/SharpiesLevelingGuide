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

    local warnFS = body:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    warnFS:SetPoint("TOPLEFT", proseFS, "BOTTOMLEFT", 0, -6)
    warnFS:SetPoint("RIGHT", body, "RIGHT", 0, 0)
    warnFS:SetJustifyH("LEFT")
    warnFS:SetTextColor(unpack(T.Section.Red))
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
    local xpFS = f:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    xpFS:SetPoint("BOTTOMRIGHT", -PAD, 8)
    xpFS:SetJustifyH("RIGHT")
    f.xpFS = xpFS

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

    -- Defer secure attribute changes, HUD resizes and show/hide out of combat lockdown: the secure action button is
    -- anchored to this frame, so moving, resizing or hiding it in combat is blocked.
    local combatF = CreateFrame("Frame")
    combatF:RegisterEvent("PLAYER_REGEN_ENABLED")
    combatF:SetScript("OnEvent", function()
        if self.hasPendingAction then
            self.hasPendingAction = nil
            local spec = self.pendingAction
            self.pendingAction = nil
            self:ApplyActionButton(spec)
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

    self:BuildChapterMenu()
    self:RefreshVisibility()
    self:Refresh()
end

-- ============================================================================
-- Chapter menu (Pack Switcher + Completionist Category Options + Live Progress)
-- ============================================================================
local MENU_W = 332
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

    -- Pack Switcher tabs (faction-matched leveling packs + Completionist — saved per character!)
    local packDefs = {}
    if SLG:GetPlayerFaction() == "Alliance" then
        table.insert(packDefs, { id = "alliance",      label = "Alliance 1-60" })
        table.insert(packDefs, { id = "leveling",      label = "AoE Mage" })
    else
        table.insert(packDefs, { id = "horde",         label = "Horde 1-60" })
    end
    table.insert(packDefs, { id = "completionist", label = "Completionist" })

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
        menu.scroll:SetPoint("TOPLEFT", PAD, -(HEADER_H + 34))
        menu.scroll:SetPoint("BOTTOMRIGHT", -28, 10)
        if pack == "alliance" then
            menu.subFS:SetText("Universal Alliance Questing (1-60 · All Classes)")
        elseif pack == "horde" then
            menu.subFS:SetText("Universal Horde Questing (1-60 · All Classes)")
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
                rIdx = rIdx + 1
                local btn = self:AcquireRow(rIdx)
                btn:ClearAllPoints()
                btn:SetPoint("TOPLEFT", 0, y)
                btn.guideId = guide.id
                btn.fs:SetText(guide.name)
                btn.lv:SetTextColor(unpack(T.Muted))
                if guide.minLevel and guide.maxLevel then
                    btn.lv:SetText(guide.minLevel .. "-" .. guide.maxLevel)
                else
                    btn.lv:SetText("")
                end
                table.insert(menu.rows, btn)
                y = y - 22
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
    for _, row in ipairs(menu.rows or {}) do
        local on = cur and row.guideId == cur.id
        row.current = on
        row.bar:SetShown(on and true or false)
        row.hl:SetShown(on and true or false)
        if on then row.fs:SetTextColor(unpack(T.Accent)) else row.fs:SetTextColor(unpack(T.Text)) end
    end
    menu:ClearAllPoints()
    local hud = self.frame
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
    if SLG.Engine and SLG.Engine.manualBrowse then
        f.hintFS:SetText("Completed step · > next")
    else
        f.hintFS:SetText(lockTxt)
    end
    f.xpFS:SetText(Hex(T.Text) .. "XP/hr|r  " .. Hex(T.Value) .. SLG.Engine:GetXPRateText() .. "|r")
    local g = SLG.Engine and SLG.Engine.currentGuide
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
    else
        f.subFS:SetText(string.format("Step %d of %d  ·  %s", curStep, totSteps, auto))
    end
end

function UI:ApplyActionButton(spec)
    local btn = self.frame and self.frame.actBtn
    if not btn then return end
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
    btn.fs:SetText(spec.label)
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
        if b.onToggle then
            b.onToggle()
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

    if isManualStep then
        row.canToggle = true
        row.tipText = "Click to mark step done"
        row.onToggle = function()
            if SLG.Engine then SLG.Engine:AdvanceStep(true) end
        end
    elseif manual then
        row.canToggle = true
        row.tipText = "Checked off · Click to uncheck"
        row.onToggle = function()
            if SLG.Engine then SLG.Engine:ToggleActionDone(stepIdx, actIdx) end
        end
    elseif not done then
        row.canToggle = true
        row.tipText = "Click to check off"
        row.onToggle = function()
            if SLG.Engine then SLG.Engine:ToggleActionDone(stepIdx, actIdx) end
        end
    else
        row.canToggle = false
        row.tipText = "Completed in-game"
        row.onToggle = nil
    end
    return h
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
    local proseTxt = table.concat(prose, "\n")
    f.proseFS:SetText(proseTxt)

    -- 3. AoE level safety check (warn if under-levelled for the camp)
    local plvl = UnitLevel("player") or 1
    local hasWarn = false
    if step.mobMinLvl and plvl + 2 < step.mobMinLvl then
        f.warnFS:SetText(string.format("Mobs here are level %d-%d and you are %d: AoE will be resisted. Grind the current camp first.",
            step.mobMinLvl, step.mobMaxLvl or step.mobMinLvl, plvl))
        f.warnFS:Show()
        hasWarn = true
    else
        f.warnFS:SetText("")
        f.warnFS:Hide()
    end

    -- 4. Interactive clickable objectives checklist and the action button
    f.objBox:ClearAllPoints()
    if hasWarn then
        f.objBox:SetPoint("TOPLEFT", f.warnFS, "BOTTOMLEFT", 0, -6)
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
    f.objBox:SetHeight(math.max(1, objH))

    if not actionSpec and step.useItemId then
        actionSpec = { attrType = "macro", macrotext = "/use item:" .. tostring(step.useItemId), label = "Use quest item" }
    elseif not actionSpec and step.target then
        actionSpec = { attrType = "macro", macrotext = "/targetexact " .. step.target, label = "Target " .. step.target }
    end
    self:ApplyActionButton(actionSpec)

    -- 5. Fit the height to the content
    local proseH = (proseTxt ~= "") and (f.proseFS:GetStringHeight() or 0) or 0
    local bodyH = (f.body.head:GetStringHeight() or 12) + 10 + proseH
        + (hasWarn and ((f.warnFS:GetStringHeight() or 0) + 6) or 0)
        + ((proseH > 0 or hasWarn) and 6 or 0) + objH
    local stickyH = sticky:IsShown() and (sticky:GetHeight() + 14) or 0
    local actionH = actionSpec and (ACTION_H + 10) or 0
    local totalH = HEADER_H + 10 + stickyH + bodyH + 12 + actionH + FOOTER_H + 8
    local newH = math.max(150, math.min(520, math.floor(totalH + 0.5)))
    if InCombatLockdown and InCombatLockdown() then
        self.pendingHeight = newH
    else
        self.pendingHeight = nil
        f:SetHeight(newH)
    end
end
