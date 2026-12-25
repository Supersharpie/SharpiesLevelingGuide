-- ============================================================================
-- Sharpie's Leveling Guide — Core.lua
-- Copyright (c) 2026 SuperSharpie. All Rights Reserved.
-- ============================================================================

local addonName, SLG = ...

-- QuestieDB (optional): ask for it once, here; other files read SLG.LibQuestieDB.
if GetLibQuestieDB then
    SLG.LibQuestieDB = GetLibQuestieDB(6, addonName) -- nil if refused; QuestieDB tells the player why
else
    SLG.LibQuestieDB = _G.LibQuestieDB -- a QuestieDB from before 1.1.12
end

_G.SharpiesLevelingGuide = SLG
_G.SLG = SLG

-- Mages: bought water is the same drink as a conjured rank, but you can buy it 5 levels earlier (Forever client data)
local BETTER_WATER = { { 5, 10, "Ice Cold Milk" }, { 15, 20, "Melon Juice" }, { 25, 30, "Sweet Nectar" },
    { 35, 40, "Moonberry Juice" }, { 45, 50, "Morning Glory Dew" } }
function SLG:WaterTip(step)
    if not (step and type(step.target) == "string" and step.target:find("^Innkeeper ")) then return nil end
    local _, cls = UnitClass("player")
    if cls ~= "MAGE" then return nil end
    local lvl = UnitLevel("player") or 0
    for _, w in ipairs(BETTER_WATER) do
        if lvl >= w[1] and lvl < w[2] then
            return string.format("Buy some |cSLG_LOOT_%s|r here: it gives more mana than your conjured water until you train the next rank at level %d.", w[3], w[2])
        end
    end
    return nil
end

-- Weapon masters (Wowhead Forever NPC pages, 12-20) and the weapon skills each class can train
-- (Wowhead Forever weapon skill guide, patch 1.60.1: Druids can train Polearms). Skill = proficiency spell ID.
local WEAPON_SKILL = { BOW = 264, XBOW = 5011, DAGGER = 1180, FIST = 15590, GUN = 266, AXE1 = 196, AXE2 = 197,
    MACE1 = 198, MACE2 = 199, SWORD1 = 201, SWORD2 = 202, POLE = 200, STAFF = 227, THROWN = 2567 }
local WEAPON_NAME = { BOW = "Bows", XBOW = "Crossbows", DAGGER = "Daggers", FIST = "Fist Weapons", GUN = "Guns",
    AXE1 = "One-Handed Axes", AXE2 = "Two-Handed Axes", MACE1 = "One-Handed Maces", MACE2 = "Two-Handed Maces",
    SWORD1 = "One-Handed Swords", SWORD2 = "Two-Handed Swords", POLE = "Polearms", STAFF = "Staves", THROWN = "Thrown" }
local WEAPON_ORDER = { "DAGGER", "SWORD1", "SWORD2", "AXE1", "AXE2", "MACE1", "MACE2", "FIST", "POLE", "STAFF",
    "BOW", "GUN", "XBOW", "THROWN" }
local CLASS_WEAPONS = {
    WARRIOR = { BOW = 1, XBOW = 1, DAGGER = 1, FIST = 1, GUN = 1, AXE1 = 1, AXE2 = 1, MACE1 = 1, MACE2 = 1, SWORD1 = 1, SWORD2 = 1, POLE = 1, STAFF = 1, THROWN = 1 },
    PALADIN = { AXE1 = 1, AXE2 = 1, MACE1 = 1, MACE2 = 1, SWORD1 = 1, SWORD2 = 1, POLE = 1 },
    HUNTER  = { BOW = 1, XBOW = 1, GUN = 1, THROWN = 1, DAGGER = 1, FIST = 1, AXE1 = 1, AXE2 = 1, SWORD1 = 1, SWORD2 = 1, POLE = 1, STAFF = 1 },
    ROGUE   = { BOW = 1, XBOW = 1, GUN = 1, THROWN = 1, DAGGER = 1, FIST = 1, MACE1 = 1, SWORD1 = 1 },
    PRIEST  = { DAGGER = 1, MACE1 = 1, STAFF = 1 },
    SHAMAN  = { DAGGER = 1, FIST = 1, AXE1 = 1, AXE2 = 1, MACE1 = 1, MACE2 = 1, STAFF = 1 },
    MAGE    = { DAGGER = 1, SWORD1 = 1, STAFF = 1 },
    WARLOCK = { DAGGER = 1, SWORD1 = 1, STAFF = 1 },
    DRUID   = { DAGGER = 1, FIST = 1, MACE1 = 1, MACE2 = 1, POLE = 1, STAFF = 1 },
}
local WEAPON_MASTERS = {
    ["Stormwind City"] = { { "Woo Ping", "Weller's Arsenal, Trade District", 63.8, 69.0, { "XBOW", "DAGGER", "SWORD1", "SWORD2", "POLE", "STAFF" } } },
    ["Ironforge"] = { { "Buliwyf Stonehand", "Timberline Arms, Military Ward", 61.5, 89.4, { "AXE1", "AXE2", "MACE1", "MACE2", "GUN", "FIST" } },
                      { "Bixi Wobblebonk", "Timberline Arms, Military Ward", 61.4, 88.0, { "XBOW", "DAGGER", "THROWN" } } },
    ["Darnassus"] = { { "Ilyenia Moonfire", "Warrior's Terrace", 57.3, 46.0, { "BOW", "DAGGER", "FIST", "STAFF", "THROWN" } } },
    ["Orgrimmar"] = { { "Sayoc", "Valley of Honor", 81.5, 19.5, { "AXE1", "AXE2", "BOW", "DAGGER", "FIST", "THROWN" } },
                      { "Hanashi", "Valley of Honor", 81.5, 19.5, { "AXE1", "AXE2", "BOW", "STAFF", "THROWN" } } },
    ["Undercity"] = { { "Archibald", "War Quarter", 56.5, 33.5, { "XBOW", "DAGGER", "SWORD1", "SWORD2", "POLE" } } },
    ["Thunder Bluff"] = { { "Ansekhwa", "Lower Rise, by the pond", 40.5, 62.5, { "MACE1", "MACE2", "STAFF", "GUN" } } },
}
SLG.WeaponMasters = WEAPON_MASTERS

-- Weapon skills this weapon master could teach the player right now, in WEAPON_ORDER.
function SLG:WeaponMasterOffers(master, cls, lvl, known)
    local can = CLASS_WEAPONS[cls]
    if not can then return {} end
    local teaches = {}
    for _, k in ipairs(master[5]) do teaches[k] = true end
    local out = {}
    for _, k in ipairs(WEAPON_ORDER) do
        if teaches[k] and can[k] and not known(WEAPON_SKILL[k]) and (k ~= "POLE" or lvl >= 20) then
            table.insert(out, k)
        end
    end
    return out
end

-- One line per weapon master in the city you're in, naming the weapon skills you can still learn there.
-- A weapon master you've opened is left out until a new skill (Polearms at 20) opens up there.
function SLG:WeaponTip(step, zone)
    zone = zone or (GetRealZoneText and GetRealZoneText()) or (GetZoneText and GetZoneText()) or ""
    local masters = WEAPON_MASTERS[zone]
    if not masters then return nil end
    local _, cls = UnitClass("player")
    local lvl = UnitLevel("player") or 1
    local seen = type(SLG_CharDB) == "table" and SLG_CharDB.weaponSeen or {}
    local lines, taken = {}, {}
    for _, m in ipairs(masters) do
        local offers = {}
        for _, k in ipairs(self:WeaponMasterOffers(m, cls, lvl, SLG.IsSpellKnown)) do
            if not taken[k] then table.insert(offers, k) end
        end
        local seenLvl = seen[m[1]]
        local fresh = not seenLvl
        if seenLvl then
            for _, k in ipairs(offers) do
                if k == "POLE" and seenLvl < 20 then fresh = true end
            end
        end
        if #offers > 0 and fresh then
            for _, k in ipairs(offers) do taken[k] = true end
            local names = {}
            for _, k in ipairs(offers) do
                table.insert(names, WEAPON_NAME[k] .. (k == "POLE" and " (1 gold)" or ""))
            end
            table.insert(lines, string.format("|cSLG_NPC_%s|r (%s, %.1f, %.1f) can teach you |cSLG_WARN_%s|r: 10 silver each.",
                m[1], m[2], m[3], m[4], table.concat(names, ", ")))
        end
    end
    if #lines == 0 then return nil end
    return "Weapon master in town: " .. table.concat(lines, " ")
end

do
    local f = CreateFrame("Frame")
    f:RegisterEvent("TRAINER_SHOW")
    f:SetScript("OnEvent", function()
        local name = UnitName("npc")
        if type(name) ~= "string" or type(SLG_CharDB) ~= "table" then return end
        for _, list in pairs(WEAPON_MASTERS) do
            for _, m in ipairs(list) do
                if m[1] == name then
                    SLG_CharDB.weaponSeen = SLG_CharDB.weaponSeen or {}
                    SLG_CharDB.weaponSeen[name] = UnitLevel("player") or 1
                    if SLG.UI and SLG.UI.Refresh then SLG.UI:Refresh() end
                    return
                end
            end
        end
    end)
end

SLG.VERSION = "1.5.6"

-- Native WoW Key Bindings labels (ESC -> Key Bindings -> Sharpie's Leveling Guide)
_G.BINDING_HEADER_SLG = "Sharpie's Leveling Guide"
_G["BINDING_NAME_CLICK SLG_TargetButton:LeftButton"] = "Target Current Step NPC / Mob"
_G["BINDING_NAME_CLICK SLG_ActionButton:LeftButton"] = "Use Current Step Action Button"
_G.BINDING_NAME_SLG_NEXT_STEP = "Next / Skip Step"
_G.BINDING_NAME_SLG_MARK_POOL = "Mark Fishing Pool (controller / keybind fishing)"
SLG.Guides = {}          -- ordered list of registered guide tables
SLG.GuidesById = {}      -- id -> guide table
SLG.GuidesByName = {}    -- name -> guide table
SLG.Subgroups = {}       -- ordered list of subgroup names (legacy leveling pack)
SLG.GuidesBySubgroup = {} -- subgroup -> { guide, ... } (legacy leveling pack)
SLG.PackSubgroups = {}   -- pack -> ordered list of subgroup names
SLG.PackGuides = {}      -- pack -> subgroup -> { guide, ... }
SLG.PendingPacks = {}    -- deferred faction/completionist loaders run at PLAYER_LOGIN

-- ============================================================================
-- WoW Classic / Forever 16001 API Compatibility Wrappers
-- ============================================================================
-- WoW Forever / 12.0+ secret-value guard: returns nil if v is non-numeric or a secret number.
function SLG.SafeNumber(v)
    if type(v) ~= "number" then return nil end
    if issecretvalue and issecretvalue(v) then return nil end
    if canaccessvalue and not canaccessvalue(v) then return nil end
    return v
end

SLG.sessionCompleted = {} -- immediate turn-in cache (guards against server flag lag on QUEST_TURNED_IN)
local _apiQuestCompleted = (C_QuestLog and C_QuestLog.IsQuestFlaggedCompleted) or IsQuestFlaggedCompleted or function() return false end
SLG.IsQuestCompleted = function(qid)
    if not qid then return false end
    if SLG.sessionCompleted[qid] then return true end
    return _apiQuestCompleted(qid) and true or false
end
SLG.GetQuestObjectives = (C_QuestLog and C_QuestLog.GetQuestObjectives) or function() return nil end
SLG.GetItemCount = (C_Item and C_Item.GetItemCount) or GetItemCount or function() return 0 end
SLG.GetItemInfo = (C_Item and C_Item.GetItemInfo) or GetItemInfo
SLG.GetItemIcon = (C_Item and C_Item.GetItemIconByID) or GetItemIcon
SLG.GetSpellInfo = (C_Spell and C_Spell.GetSpellInfo) and function(id)
    local info = C_Spell.GetSpellInfo(id)
    if info then return info.name, nil, info.iconID end
end or GetSpellInfo
SLG.IsSpellKnown = function(spellId)
    if not spellId then return false end
    if IsPlayerSpell and IsPlayerSpell(spellId) then return true end
    if IsSpellKnown and IsSpellKnown(spellId) then return true end
    if C_SpellBook and C_SpellBook.IsSpellKnown and C_SpellBook.IsSpellKnown(spellId) then return true end
    return false
end

function SLG:IsOnQuest(qid)
    if not qid then return false end
    if C_QuestLog and C_QuestLog.IsOnQuest then
        return C_QuestLog.IsOnQuest(qid) and true or false
    end
    if GetQuestLogIndexByID then
        local idx = GetQuestLogIndexByID(qid)
        return idx and idx > 0
    end
    local num = GetNumQuestLogEntries and select(1, GetNumQuestLogEntries()) or 0
    for i = 1, num do
        local _, _, _, isHeader, _, _, _, id = GetQuestLogTitle(i)
        if not isHeader and id == qid then return true end
    end
    return false
end

function SLG:GetQuestObjectiveState(qid, objIdx)
    if not qid then return false, 0, 1, "" end
    -- done: no text, so the line keeps the objective's own name
    if SLG.IsQuestCompleted(qid) then
        return true, 1, 1, ""
    end
    if C_QuestLog and C_QuestLog.IsComplete and C_QuestLog.IsComplete(qid) then
        return true, 1, 1, ""
    end
    if C_QuestLog and C_QuestLog.IsReadyForTurnIn and C_QuestLog.IsReadyForTurnIn(qid) then
        return true, 1, 1, ""
    end
    if IsQuestComplete and IsQuestComplete(qid) then
        return true, 1, 1, ""
    end
    local objs = SLG.GetQuestObjectives(qid)
    if objs and objs[objIdx] then
        local o = objs[objIdx]
        return o.finished and true or false, o.numFulfilled or 0, o.numRequired or 1, o.text or ""
    end
    -- Fallback for older log API
    if GetQuestLogIndexByID and GetQuestLogLeaderBoard then
        local logIdx = GetQuestLogIndexByID(qid)
        if logIdx and logIdx > 0 then
            local desc, _, done = GetQuestLogLeaderBoard(objIdx, logIdx)
            if desc then
                local cur, req = string.match(desc, "(%d+)%s*/%s*(%d+)")
                return done and true or false, tonumber(cur) or (done and 1 or 0), tonumber(req) or 1, desc
            end
        end
    end
    return false, 0, 1, ""
end

-- ============================================================================
-- SavedVariables Defaults & Profile System
-- ============================================================================
local DEFAULT_PROFILE = {
    locked = false,
    showArrow = true,
    showMapPins = true,
    showMinimapPins = true,
    showFishPools = true,
    showRoute = true,
    useGameMarker = true,
    useNav = true,
    useTravel = true,
    showHUD = true,
    showUpcoming = true,
    upcomingCount = 3,
    upcomingCollapsed = false,
    shopScope = "all",
    shopHideOwned = false,
    profMode = "leveling", -- "leveling" (As You Go) | "power" (Power-Level AH)
    flightPaths = {},
    showItemBar = true,
    itemBarScanBags = false,
    arrowScale = 1.0,
    hudScale = 1.0,
    hudAlpha = 1.0,
    itemBarScale = 1.0,
    autoAccept = true,
    autoTurnIn = true,
    autoReward = true,
    autoTrain = true,
    trainSaveRiding = true,    -- from level 30, keep 100g for riding before buying less important spells
    trainSituational = false,  -- also train the situational spells
    autoFly = true,
    autoBind = true,
    useTomTom = false,
    proximityAlertYd = 95,
    hudPoint = { "TOPRIGHT", "UIParent", "TOPRIGHT", -40, -180 },
    arrowPoint = { "CENTER", "UIParent", "CENTER", 0, 160 },
    itemBarPoint = { "CENTER", "UIParent", "CENTER", 0, -140 },
    shopPoint = { "CENTER", "UIParent", "CENTER", 0, 20 },
    compOpts = {
        openworld   = true,
        dungeon     = true,
        class       = true,
        profession  = true,
        event       = false,
        repeatable  = false,
        hideDone    = false,
        followLevel = true,
    },
}

local DEFAULT_CHAR_DB = {
    activePack = nil,      -- per-character: "leveling" or "completionist"
    currentGuideId = nil,
    lastQuestGuideId = nil, -- last non-profession guide (for 1-click swap back!)
    lastGuideId = nil,      -- previous guide before last switch
    lastGuideByPack = {},   -- packId -> last opened guideId in that pack
    stepByGuide = {},      -- guideId -> current step index
    manualDone = {},       -- guideId -> { [stepIdx] = true }
    manualActions = {},    -- guideId -> { [stepIdx] = { [actIdx] = true } }
    visitedCamps = {},     -- guideId -> { [stepIdx] = { [wpIdx] = true } }
    visitedPath = {},      -- guideId -> { [stepIdx] = highestClearedBreadcrumbIdx }
    fps = {},              -- [nodeNameLower] = true
}

local function DeepCopy(src)
    if type(src) ~= "table" then return src end
    local copy = {}
    for k, v in pairs(src) do
        copy[k] = DeepCopy(v)
    end
    return copy
end

local function ApplyDefaults(target, defaults)
    for k, v in pairs(defaults) do
        if target[k] == nil then
            target[k] = DeepCopy(v)
        elseif type(v) == "table" and type(target[k]) == "table" then
            ApplyDefaults(target[k], v)
        end
    end
end

function SLG:GetCharKey()
    local name = (UnitName and UnitName("player")) or "Player"
    -- Forever can give an empty realm name for a whole login: use the one this character saw
    -- last time (per-character saved data), so its profile isn't lost for that login.
    local realm = GetRealmName and GetRealmName() or ""
    if realm ~= "" then
        if type(SLG_CharDB) == "table" then SLG_CharDB.realm = realm end
    else
        realm = type(SLG_CharDB) == "table" and SLG_CharDB.realm or "Forever"
    end
    return name .. " - " .. realm
end

local function BindProfileProxy()
    local root = SLG_DB
    setmetatable(root, {
        __index = function(_, k)
            return SLG.profile and SLG.profile[k]
        end,
        __newindex = function(t, k, v)
            if k == "profiles" or k == "profileKeys" then
                rawset(t, k, v)
            elseif SLG.profile then
                SLG.profile[k] = v
            end
        end,
    })
end

function SLG:InitProfiles()
    SLG_DB = SLG_DB or {}
    local rawProfiles = rawget(SLG_DB, "profiles")
    if type(rawProfiles) ~= "table" then
        -- Migrate flat legacy SLG_DB keys into profiles["Default"] cleanly
        local migrated = {}
        for k, v in pairs(SLG_DB) do
            if k ~= "profiles" and k ~= "profileKeys" and k ~= "activePack" then
                migrated[k] = DeepCopy(v)
            end
        end
        for k in pairs(SLG_DB) do
            SLG_DB[k] = nil
        end
        rawset(SLG_DB, "profiles", { Default = migrated })
        rawset(SLG_DB, "profileKeys", {})
    end
    if type(rawget(SLG_DB, "profileKeys")) ~= "table" then
        rawset(SLG_DB, "profileKeys", {})
    end
    local profiles = rawget(SLG_DB, "profiles")
    if not profiles["Default"] then
        profiles["Default"] = DeepCopy(DEFAULT_PROFILE)
    end
    local charKey = self:GetCharKey()
    local pName = rawget(SLG_DB, "profileKeys")[charKey] or "Default"
    if not profiles[pName] then
        pName = "Default"
    end
    rawget(SLG_DB, "profileKeys")[charKey] = pName
    self.profileName = pName
    self.profile = profiles[pName]
    ApplyDefaults(self.profile, DEFAULT_PROFILE)
    BindProfileProxy()
end

function SLG:GetProfileName()
    return self.profileName or "Default"
end

function SLG:GetProfileNames()
    local names = {}
    local profiles = rawget(SLG_DB, "profiles") or {}
    for k in pairs(profiles) do
        table.insert(names, k)
    end
    table.sort(names, function(a, b)
        if a == "Default" then return true end
        if b == "Default" then return false end
        return a < b
    end)
    return names
end

function SLG:SetProfile(name)
    name = (name and string.match(name, "^%s*(.-)%s*$")) or ""
    if name == "" then return false end
    local profiles = rawget(SLG_DB, "profiles")
    if not profiles[name] then
        profiles[name] = DeepCopy(self.profile or DEFAULT_PROFILE)
    end
    ApplyDefaults(profiles[name], DEFAULT_PROFILE)
    rawget(SLG_DB, "profileKeys")[self:GetCharKey()] = name
    self.profileName = name
    self.profile = profiles[name]
    self:ApplyProfileSettings()
    self:Print("Profile switched to |cff00ff00" .. name .. "|r")
    return true
end

function SLG:CopyProfile(srcName)
    local profiles = rawget(SLG_DB, "profiles")
    if not srcName or not profiles[srcName] or srcName == self.profileName then return false end
    local copy = DeepCopy(profiles[srcName])
    ApplyDefaults(copy, DEFAULT_PROFILE)
    profiles[self.profileName] = copy
    self.profile = copy
    self:ApplyProfileSettings()
    self:Print("Copied settings from |cffffff00" .. srcName .. "|r into |cff00ff00" .. self.profileName .. "|r")
    return true
end

function SLG:ResetProfile()
    local profiles = rawget(SLG_DB, "profiles")
    local fresh = DeepCopy(DEFAULT_PROFILE)
    profiles[self.profileName] = fresh
    self.profile = fresh
    self:ApplyProfileSettings()
    self:Print("Reset profile |cffffff00" .. self.profileName .. "|r to defaults.")
    return true
end

function SLG:DeleteProfile(name)
    if not name or name == "Default" then return false end
    local profiles = rawget(SLG_DB, "profiles")
    if not profiles[name] then return false end
    profiles[name] = nil
    local keys = rawget(SLG_DB, "profileKeys")
    for ck, pn in pairs(keys) do
        if pn == name then keys[ck] = "Default" end
    end
    if self.profileName == name then
        self:SetProfile("Default")
    else
        if self.Options then self.Options:Refresh() end
    end
    self:Print("Deleted profile |cffff7777" .. name .. "|r")
    return true
end

function SLG:ResetPositions()
    SLG_DB.hudPoint = DeepCopy(DEFAULT_PROFILE.hudPoint)
    SLG_DB.arrowPoint = DeepCopy(DEFAULT_PROFILE.arrowPoint)
    SLG_DB.itemBarPoint = DeepCopy(DEFAULT_PROFILE.itemBarPoint)
    SLG_DB.shopPoint = DeepCopy(DEFAULT_PROFILE.shopPoint)
    self:ApplyProfileSettings()
    self:Print("Reset HUD, Arrow, Quest Item Bar & Shopping List positions.")
end

function SLG:ApplyProfileSettings()
    local inCombat = InCombatLockdown and InCombatLockdown()
    if self.UI and self.UI.frame then
        local f = self.UI.frame
        if not inCombat then
            local pt = SLG_DB.hudPoint or DEFAULT_PROFILE.hudPoint
            f:ClearAllPoints()
            f:SetPoint(pt[1], UIParent, pt[3], pt[4], pt[5])
            f:SetScale(SLG_DB.hudScale or 1.0)
        end
        if self.UI.ApplyOpacity then self.UI:ApplyOpacity() end
        self.UI:RefreshVisibility()
        self.UI:UpdateHeader()
        if self.UI.RefreshUpcoming then self.UI:RefreshUpcoming() end
        if self.UI.RebuildChapterList then self.UI:RebuildChapterList() end
        if self.UI.shopFrame then
            local spt = SLG_DB.shopPoint or DEFAULT_PROFILE.shopPoint
            self.UI.shopFrame:ClearAllPoints()
            self.UI.shopFrame:SetPoint(spt[1], UIParent, spt[3], spt[4], spt[5])
            if self.UI.shopFrame:IsShown() then self.UI:RefreshShoppingList() end
        end
    end
    if self.Arrow and self.Arrow.frame then
        local af = self.Arrow.frame
        local pt = SLG_DB.arrowPoint or DEFAULT_PROFILE.arrowPoint
        af:ClearAllPoints()
        af:SetPoint(pt[1], UIParent, pt[3], pt[4], pt[5])
        af:SetScale(SLG_DB.arrowScale or 1.0)
        self.Arrow:RefreshVisibility()
    end
    if self.ItemBar then
        self.ItemBar:ApplyLayout()
        self.ItemBar:Refresh()
    end
    if self.Pins and self.Pins.RefreshVisibility then
        self.Pins:RefreshVisibility()
    end
    if self.Nav and self.Nav.Plan then
        self.Nav:Plan(self.Arrow and self.Arrow.currentTarget)
    end
    if self.Engine and self.Engine.currentGuide then
        local cur = self.Engine.currentGuide
        if cur.pack == "completionist" then
            cur._dirty = true
            self.Engine:LoadGuide(cur.id, true)
        else
            self.Engine:Evaluate(false)
        end
    end
    if self.Options and self.Options.Refresh then
        self.Options:Refresh()
    end
end

function SLG:GetActivePack()
    if SLG_CharDB and SLG_CharDB.activePack then
        return SLG_CharDB.activePack
    end
    -- Auto-default per character:
    --   Alliance / Horde Mage -> AoE Mage 1-60 ("leveling")
    --   Other Alliance        -> Universal Alliance 1-60 ("alliance")
    --   Other Horde           -> Universal Horde 1-60 ("horde")
    local fac = self:GetPlayerFaction()
    local def
    if fac == "Alliance" then
        def = (self:GetPlayerClassBit() == 128) and "leveling" or "alliance"
    else
        def = (self:GetPlayerClassBit() == 128) and "leveling" or "horde"
    end
    if SLG_CharDB then SLG_CharDB.activePack = def end
    return def
end

function SLG:SetActivePack(pack)
    if SLG_CharDB then
        SLG_CharDB.activePack = pack
    end
end

function SLG:IncludeDungeons()
    return (SLG_CharDB and SLG_CharDB.includeDungeons == true) or false
end

function SLG:SetIncludeDungeons(enabled, silent)
    if not SLG_CharDB then return end
    local on = enabled and true or false
    SLG_CharDB.includeDungeons = on
    SLG_CharDB.onboarded = true
    if SLG.Engine then
        SLG.Engine.manualBrowse = false
        SLG.Engine.browseStepWasDone = false
        SLG.Engine:Evaluate(true)
    end
    if SLG.UI then
        if SLG.UI.Refresh then SLG.UI:Refresh() end
        if SLG.UI.menu and SLG.UI.menu:IsShown() and SLG.UI.RebuildChapterList then
            SLG.UI:RebuildChapterList()
        end
    end
    if SLG.Options and SLG.Options.RefreshAll then SLG.Options:RefreshAll() end
    if not silent then
        SLG:Print("Route mode: " .. (on and "|cff33ff99Leveling + Woven Dungeons|r (Classic & Forever dungeons included)" or "|cffffcc00Solo Speedrun|r (dungeons hidden)"))
    end
end

-- ============================================================================
-- Player Faction / Class / Race Helpers (Classic + WoW Forever)
-- ============================================================================
local CLASS_BITS = {
    WARRIOR = 1, PALADIN = 2, HUNTER = 4, ROGUE = 8,
    PRIEST = 16, SHAMAN = 64, MAGE = 128, WARLOCK = 256, DRUID = 1024,
}

local RACE_BITS = {
    Human = 1, Orc = 2, Dwarf = 4, NightElf = 8, Scourge = 16,
    Tauren = 32, Gnome = 64, Troll = 128, BloodElf = 512, Draenei = 1024,
    -- Skyborne (WoW Forever) is one race name for both factions: see GetPlayerRaceBit
}

function SLG:GetPlayerFaction()
    if UnitFactionGroup then
        local fac = UnitFactionGroup("player")
        if fac == "Alliance" or fac == "Horde" then return fac end
    end
    return "Alliance"
end

local classBit -- your class can't change during a session: read once (asked for every guide step)
function SLG:GetPlayerClassBit()
    if classBit then return classBit end
    if UnitClass then
        local _, cls = UnitClass("player")
        if cls then classBit = CLASS_BITS[cls] or 0; return classBit end
    end
    return 0
end

local raceBit
function SLG:GetPlayerRaceBit()
    if raceBit then return raceBit end
    local bit = self:ReadPlayerRaceBit()
    -- Not kept while unknown (early in loading), nor for Skyborne: theirs follows the faction they pick.
    local _, raceFile = UnitRace and UnitRace("player")
    if bit ~= 0 and raceFile and raceFile ~= "Skyborne" then raceBit = bit end
    return bit
end
function SLG:ReadPlayerRaceBit()
    if UnitRace then
        local _, raceFile, raceID = UnitRace("player")
        if raceFile and RACE_BITS[raceFile] then return RACE_BITS[raceFile] end
        if raceFile == "Skyborne" then
            return self:GetPlayerFaction() == "Horde" and 8589934592 or 4294967296
        end
        if raceID and raceID >= 1 and raceID <= 40 then
            return 2 ^ (raceID - 1)
        end
    end
    return 0
end

-- Safe 53-bit integer bitwise-AND (works in Lua 5.1 without bit32/bit overflow on 34-bit Forever race masks!)
function SLG.HasBitOverlap(mask, playerBit)
    if not mask or mask == 0 or not playerBit or playerBit == 0 then return true end
    return (math.floor(mask / playerBit) % 2) == 1
end

-- A profession's rank by its skill line ID (Fishing 356, Blacksmithing 164 ...): the same in every client language.
-- Forever has GetProfessions/GetProfessionInfo (7th return = skill line); no skill-line API answers 0, 0.
function SLG:GetProfessionSkillByLine(lineId)
    if not lineId or not (GetProfessions and GetProfessionInfo) then return 0, 0 end
    local ok, a, b, c, d, e, f = pcall(GetProfessions)
    if not ok then return 0, 0 end
    for _, idx in ipairs({ a or 0, b or 0, c or 0, d or 0, e or 0, f or 0 }) do
        if idx > 0 then
            local ok2, _, _, rank, maxRank, _, _, line = pcall(GetProfessionInfo, idx)
            if ok2 and line == lineId then return rank or 0, maxRank or 0 end
        end
    end
    return 0, 0
end

function SLG:GetProfessionSkill(profName)
    if not profName or profName == "" then return 0, 0 end
    local target = string.lower(profName)
    if GetNumSkillLines and GetSkillLineInfo then
        local n = GetNumSkillLines() or 0
        for i = 1, n do
            local name, isHeader, _, rank, _, _, maxRank = GetSkillLineInfo(i)
            if name and not isHeader and string.lower(name) == target then
                return rank or 0, maxRank or 0
            end
        end
    end
    if GetProfessions and GetProfessionInfo then
        -- GetProfessions() returns (prof1, prof2, firstAid/arch, fishing, cooking) with nil holes for unlearned slots!
        -- Never use ipairs() here — it stops at the first nil slot!
        local slots = { GetProfessions() }
        local n = math.max(5, select("#", GetProfessions()))
        for i = 1, n do
            local idx = slots[i]
            if idx then
                local ok, name, _, rank, maxRank = pcall(GetProfessionInfo, idx)
                if ok and name and string.lower(name) == target then
                    return rank or 0, maxRank or 0
                end
            end
        end
    end
    return 0, 0
end

-- Another race's start chapter stays open once a character is well into it (a Gnome Mage in Elwynn)
local function StartedChapter(guide)
    local db = SLG_CharDB
    if not db then return false end
    return (db.stepByGuide and db.stepByGuide[guide.id] or 1) > 10
        or ((guide.minLevel or 1) > 1 and (db.currentGuideId == guide.id or db.lastQuestGuideId == guide.id
            or (db.lastGuideByPack and db.lastGuideByPack[guide.pack] == guide.id)))
end

function SLG:IsGuideEligible(guide)
    if not guide then return false end
    if guide.faction and guide.faction ~= self:GetPlayerFaction() then
        return false
    end
    if guide.classMask and guide.classMask ~= 0 then
        local pBit = self:GetPlayerClassBit()
        if pBit ~= 0 and not SLG.HasBitOverlap(guide.classMask, pBit) then
            return false
        end
    end
    if guide.raceMask and guide.raceMask ~= 0 and not SLG.HasBitOverlap(guide.raceMask, self:GetPlayerRaceBit())
        and not StartedChapter(guide) then
        return false
    end
    return true
end

-- ============================================================================
-- Guide Registration API
-- ============================================================================
function SLG:RegisterDeferredPack(faction, loaderFn)
    table.insert(self.PendingPacks, { faction = faction, fn = loaderFn })
end

function SLG:RegisterGuide(guide)
    if type(guide) ~= "table" or not guide.name then return end
    guide.id = guide.id or guide.name
    guide.pack = guide.pack or "leveling"
    guide.group = guide.group or "Sharpie's Forever AoE Mage"
    guide.subgroup = guide.subgroup or "Main"
    guide.steps = guide.steps or {}
    if guide.pack == "leveling" and guide.group == "Sharpie's Forever AoE Mage" then
        guide.faction = guide.faction or "Alliance"
        guide.classMask = guide.classMask or 128 -- Mage
    end

    if not SLG.GuidesById[guide.id] then
        table.insert(SLG.Guides, guide)
    end
    SLG.GuidesById[guide.id] = guide
    SLG.GuidesByName[guide.name] = guide

    if guide.pack ~= "completionist" then
        local p = guide.pack
        SLG.PackSubgroups[p] = SLG.PackSubgroups[p] or {}
        SLG.PackGuides[p] = SLG.PackGuides[p] or {}
        if not SLG.PackGuides[p][guide.subgroup] then
            SLG.PackGuides[p][guide.subgroup] = {}
            table.insert(SLG.PackSubgroups[p], guide.subgroup)
        end
        local foundP = false
        for _, g in ipairs(SLG.PackGuides[p][guide.subgroup]) do
            if g.id == guide.id then foundP = true; break end
        end
        if not foundP then
            table.insert(SLG.PackGuides[p][guide.subgroup], guide)
        end
    end

    if guide.pack == "leveling" then
        if not SLG.GuidesBySubgroup[guide.subgroup] then
            SLG.GuidesBySubgroup[guide.subgroup] = {}
            table.insert(SLG.Subgroups, guide.subgroup)
        end
        local found = false
        for _, g in ipairs(SLG.GuidesBySubgroup[guide.subgroup]) do
            if g.id == guide.id then found = true; break end
        end
        if not found then
            table.insert(SLG.GuidesBySubgroup[guide.subgroup], guide)
        end
    end
end

-- ============================================================================
-- Chat Output & Slash Commands
-- ============================================================================
function SLG:Print(msg)
    DEFAULT_CHAT_FRAME:AddMessage("|cff00ccff[SLG]|r " .. tostring(msg))
end

SLASH_SHARPIESLEVELINGGUIDE1 = "/slg"
SLASH_SHARPIESLEVELINGGUIDE2 = "/sharpieguide"
SlashCmdList["SHARPIESLEVELINGGUIDE"] = function(raw)
    local cmd = string.lower(string.match(raw or "", "^%s*(%S*)") or "")
    if cmd == "" or cmd == "toggle" then
        SLG_DB.showHUD = not SLG_DB.showHUD
        if SLG.UI then SLG.UI:RefreshVisibility() end
    elseif cmd == "show" then
        SLG_DB.showHUD = true
        if SLG.UI then SLG.UI:RefreshVisibility() end
    elseif cmd == "hide" then
        SLG_DB.showHUD = false
        if SLG.UI then SLG.UI:RefreshVisibility() end
    elseif cmd == "arrow" then
        SLG_DB.showArrow = not SLG_DB.showArrow
        if SLG.Arrow then SLG.Arrow:RefreshVisibility() end
        SLG:Print("Arrow: " .. (SLG_DB.showArrow and "|cff00ff00ON|r" or "|cffff5555OFF|r"))
    elseif cmd == "pins" or cmd == "map" then
        SLG_DB.showMapPins = not SLG_DB.showMapPins
        if SLG.Pins then SLG.Pins:RefreshVisibility() end
        SLG:Print("World map pins: " .. (SLG_DB.showMapPins and "|cff00ff00ON|r" or "|cffff5555OFF|r"))
    elseif cmd == "route" then
        SLG_DB.showRoute = not SLG_DB.showRoute
        if SLG.Pins then SLG.Pins:RefreshVisibility() end
        SLG:Print("Route line: " .. (SLG_DB.showRoute and "|cff00ff00ON|r" or "|cffff5555OFF|r"))
    elseif cmd == "navcheck" then
        if SLG.Nav then SLG.Nav:Check() end
    elseif cmd == "roads" then
        -- /slg roads <0.45-1>: how much routes favour roads (lower = stick to roads more, 1 = no preference)
        local v = tonumber(string.match(raw or "", "^%s*%S+%s+([%d%.]+)"))
        if v then
            SLG_DB.roadCost = math.max(0.45, math.min(1.0, v))
            if SLG.Nav then
                SLG.Nav:ClearLegs()
                SLG.Nav:Plan(SLG.Arrow and SLG.Arrow.currentTarget)
            end
        end
        SLG:Print(string.format("Road preference: %.2f (0.45 sticks to roads, 1.0 ignores them; default 0.55). Use |cffffff00/slg roads <0.45-1>|r",
            SLG_DB.roadCost or 0.55))
    elseif cmd == "travel" then
        SLG_DB.useTravel = not SLG_DB.useTravel
        if SLG.Nav then SLG.Nav:Plan(SLG.Arrow and SLG.Arrow.currentTarget) end
        SLG:Print("Flights and boats in routes: " .. (SLG_DB.useTravel and "|cff00ff00ON|r" or "|cffff5555OFF|r"))
    elseif cmd == "nav" then
        SLG_DB.useNav = not SLG_DB.useNav
        if SLG.Nav then SLG.Nav:Plan(SLG.Arrow and SLG.Arrow.currentTarget) end
        SLG:Print("Walking routes: " .. (SLG_DB.useNav and "|cff00ff00ON|r" or "|cffff5555OFF|r"))
    elseif cmd == "marker" then
        SLG_DB.useGameMarker = not SLG_DB.useGameMarker
        if SLG.Pins then SLG.Pins:RefreshVisibility() end
        SLG:Print("Game waypoint marker: " .. (SLG_DB.useGameMarker and "|cff00ff00ON|r" or "|cffff5555OFF|r"))
    elseif cmd == "minimap" then
        SLG_DB.showMinimapPins = not SLG_DB.showMinimapPins
        if SLG.Pins then SLG.Pins:RefreshVisibility() end
        SLG:Print("Minimap pins: " .. (SLG_DB.showMinimapPins and "|cff00ff00ON|r" or "|cffff5555OFF|r"))
    elseif cmd == "pools" or cmd == "fishpools" then
        SLG_DB.showFishPools = not SLG_DB.showFishPools
        if SLG.Pins then SLG.Pins:RefreshVisibility() end
        SLG:Print("Saved fishing pools on maps: " .. (SLG_DB.showFishPools and "|cff00ff00ON|r" or "|cffff5555OFF|r"))
    elseif cmd == "markpool" then
        if SLG.FishPools then SLG.FishPools:MarkPool() end
    elseif cmd == "run" then
        -- /slg run <questID> starts an upgrade run; /slg run stop leaves it
        local arg = string.match(raw or "", "^%s*%S+%s+(%S+)")
        if not SLG.UpgradeRun then return end
        if arg and string.lower(arg) == "stop" then
            if SLG.UpgradeRun.IsActive() then SLG.UpgradeRun.Stop(false) else SLG:Print("No upgrade run.") end
        elseif tonumber(arg) then
            SLG.UpgradeRun.Start(tonumber(arg))
        else
            SLG:Print("Usage: |cffffff00/slg run <questID>|r or |cffffff00/slg run stop|r")
        end
    elseif cmd == "pooldebug" then
        if SLG.FishPools then
            SLG.FishPools.debug = not SLG.FishPools.debug
            SLG:Print("Fishing pool debug: " .. (SLG.FishPools.debug and "|cff00ff00ON|r (fish a pool)" or "|cffff5555OFF|r"))
        end
    elseif cmd == "dungeons" or cmd == "dungeon" then
        local arg = string.match(raw or "", "^%s*%S+%s+(%S+)")
        if arg and (string.lower(arg) == "on" or arg == "1" or string.lower(arg) == "true") then
            SLG:SetIncludeDungeons(true)
        elseif arg and (string.lower(arg) == "off" or arg == "0" or string.lower(arg) == "false") then
            SLG:SetIncludeDungeons(false)
        else
            SLG:SetIncludeDungeons(not SLG:IncludeDungeons())
        end
    elseif cmd == "setup" or cmd == "onboard" or cmd == "wizard" then
        if SLG.UI and SLG.UI.ShowOnboarding then SLG.UI:ShowOnboarding(true) end
    elseif cmd == "auto" then
        local newState = not SLG_DB.autoAccept
        SLG_DB.autoAccept = newState
        SLG_DB.autoTurnIn = newState
        SLG_DB.autoTrain = newState
        SLG:Print("Automation (accept/turnin/train): " .. (newState and "|cff00ff00ON|r" or "|cffff5555OFF|r"))
        if SLG.UI then SLG.UI:UpdateHeader() end
    elseif cmd == "lock" then
        SLG_DB.locked = not SLG_DB.locked
        SLG:Print("Frames " .. (SLG_DB.locked and "|cffffcc00LOCKED|r" or "|cff00ff00UNLOCKED|r"))
        if SLG.UI then SLG.UI:UpdateHeader() end
    elseif cmd == "opacity" or cmd == "alpha" then
        local v = tonumber(string.match(raw or "", "^%s*%S+%s+(%S+)"))
        if v then
            if v > 1 then v = v / 100 end
            v = math.max(0.20, math.min(1.0, math.floor(v * 20 + 0.5) / 20))
            SLG_DB.hudAlpha = v
            if SLG.UI and SLG.UI.ApplyOpacity then SLG.UI:ApplyOpacity() end
            if SLG.Options and SLG.Options.frame and SLG.Options.frame:IsShown() then SLG.Options:Refresh() end
            SLG:Print(string.format("HUD opacity set to |cff00ff00%d%%|r.", math.floor(v * 100 + 0.5)))
        else
            SLG:Print(string.format("HUD opacity: |cffffff00%d%%|r. Use |cffffff00/slg opacity <20-100>|r or adjust the slider in |cffffff00/slg options|r.",
                math.floor((SLG_DB.hudAlpha or 1.0) * 100 + 0.5)))
        end
    elseif cmd == "skip" or cmd == "next" then
        if SLG.Engine then SLG.Engine:AdvanceStep(true) end
    elseif cmd == "prev" or cmd == "back" then
        if SLG.Engine then SLG.Engine:PreviousStep() end
    elseif cmd == "reset" then
        if SLG.Engine then SLG.Engine:ResetCurrentGuide() end
    elseif cmd == "upcoming" or cmd == "upnext" then
        SLG_DB.showUpcoming = not (SLG_DB.showUpcoming ~= false)
        if SLG.UI then SLG.UI:RefreshUpcoming() end
        SLG:Print("Upcoming steps box: " .. (SLG_DB.showUpcoming and "|cff00ff00ON|r" or "|cffff5555OFF|r"))
    elseif cmd == "swap" or cmd == "return" then
        if SLG.Engine then SLG.Engine:SwapBackGuide() end
    elseif cmd == "shop" or cmd == "shopping" or cmd == "shoppinglist" then
        if SLG.UI and SLG.UI.ToggleShoppingList then
            SLG.UI:ToggleShoppingList()
        end
    elseif cmd == "prof" or cmd == "profs" or cmd == "profession" or cmd == "professions" then
        local sub = string.lower(string.match(raw or "", "^%s*%S+%s+(%S+)") or "")
        if sub == "refresh" or sub == "price" or sub == "prices" then
            if SLG.Professions then SLG.Professions:RefreshAll(true) end
        elseif sub == "mode" or sub == "leveling" or sub == "power" or sub == "ah" then
            if SLG.Professions then
                local want = (sub == "power" or sub == "ah") and "power" or ((sub == "leveling") and "leveling" or nil)
                SLG.Professions:ToggleMode(want)
            end
        elseif sub == "shop" or sub == "list" or sub == "shopping" then
            if SLG.UI and SLG.UI.ToggleShoppingList then SLG.UI:ToggleShoppingList() end
        else
            SLG:SetActivePack("professions")
            SLG_DB.showHUD = true
            if SLG.UI then
                SLG.UI:RefreshVisibility()
                if SLG.UI.menu then
                    SLG.UI:RebuildChapterList()
                    SLG.UI.menu:Show()
                end
            end
        end
    elseif cmd == "comp" or cmd == "completionist" or cmd == "loremaster" then
        SLG:SetActivePack("completionist")
        SLG_DB.showHUD = true
        if SLG.UI then
            SLG.UI:RefreshVisibility()
            if SLG.UI.menu then
                SLG.UI:RebuildChapterList()
                SLG.UI.menu:Show()
            end
        end
    elseif cmd == "itembar" or cmd == "items" then
        local sub = string.lower(string.match(raw or "", "^%s*%S+%s+(%S+)") or "")
        if sub == "test" or sub == "move" then
            if SLG.ItemBar then SLG.ItemBar:ToggleTestMode() end
        else
            SLG_DB.showItemBar = not (SLG_DB.showItemBar ~= false)
            if SLG.ItemBar then SLG.ItemBar:Refresh() end
            SLG:Print("Floating Quest Item Bar: " .. (SLG_DB.showItemBar and "|cff00ff00ON|r" or "|cffff5555OFF|r") .. " (use |cffffff00/slg itembar test|r to position)")
        end
    elseif cmd == "opt" or cmd == "options" or cmd == "config" or cmd == "profiles" or cmd == "profile" then
        if SLG.Options then
            SLG.Options:Toggle(cmd == "profiles" or cmd == "profile")
        end
    else
        SLG:Print("Commands: |cffffff00/slg|r (toggle), |cffffff00options|r, |cffffff00opacity <20-100>|r, |cffffff00profiles|r, |cffffff00prof [refresh|shop]|r, |cffffff00shop|r, |cffffff00swap|r, |cffffff00upcoming|r, |cffffff00itembar [test]|r, |cffffff00comp|r, |cffffff00show|r, |cffffff00hide|r, |cffffff00arrow|r, |cffffff00pins|r, |cffffff00route|r, |cffffff00marker|r, |cffffff00nav|r, |cffffff00travel|r, |cffffff00roads|r, |cffffff00minimap|r, |cffffff00pools|r, |cffffff00markpool|r, |cffffff00run|r, |cffffff00auto|r, |cffffff00lock|r, |cffffff00skip|r, |cffffff00prev|r, |cffffff00reset|r")
    end
end

-- ============================================================================
-- Initialization Event Bootstrap
-- ============================================================================
local bootFrame = CreateFrame("Frame")
bootFrame:RegisterEvent("ADDON_LOADED")
bootFrame:RegisterEvent("PLAYER_LOGIN")
bootFrame:SetScript("OnEvent", function(self, event, arg1)
    if event == "ADDON_LOADED" and arg1 == addonName then
        SLG:InitProfiles()
        SLG_CharDB = SLG_CharDB or {}
        ApplyDefaults(SLG_CharDB, DEFAULT_CHAR_DB)
        -- XP/hr is per login now (Engine); drop the old saved fields
        SLG_CharDB.sessionStart, SLG_CharDB.sessionXP = nil, nil
        -- flight paths saved before the strict CURRENT/REACHABLE check could include undiscovered "DISTANT"/"UNREACHABLE"
        -- nodes: clear once (they cleanly repopulate the next time you open any flight master)
        if not SLG_CharDB.fpsKnownV2 then
            SLG_CharDB.fps = {}
            SLG_CharDB.fpsKnownOnly = true
            SLG_CharDB.fpsKnownV2 = true
        end
    elseif event == "PLAYER_LOGIN" then
        -- Materialize deferred faction-matched packs (saves memory by skipping opposite faction)
        local pFac = SLG:GetPlayerFaction()
        for _, entry in ipairs(SLG.PendingPacks) do
            if not entry.faction or entry.faction == pFac then
                entry.fn()
            end
        end
        SLG.PendingPacks = {}

        if SLG.MapData then SLG.MapData:Init() end
        if SLG.Engine then SLG.Engine:Init() end
        if SLG.Arrow then SLG.Arrow:Init() end
        if SLG.AutoHelper then SLG.AutoHelper:Init() end
        if SLG.UI then SLG.UI:Init() end
        if SLG.ItemBar then SLG.ItemBar:Init() end
        if SLG.Options then SLG.Options:Init() end
        if SLG.Pins then SLG.Pins:Init() end   -- after UI: it takes the theme from there

        -- TSM / Auctionator price DBs often finish loading 1-2s after PLAYER_LOGIN; sync live prices silently once ready.
        if C_Timer and C_Timer.After and SLG.Professions then
            C_Timer.After(2.5, function()
                local cur = SLG.Engine and SLG.Engine.currentGuide
                if cur and cur.isDynamicProf and (cur._lastPriceSource or "Est.") == "Est." then
                    local _, probeSrc = SLG.Professions:GetItemPrice(2592)
                    if probeSrc == "AH Live" or probeSrc == "TSM" or probeSrc == "Auctionator" then
                        SLG.Professions:RefreshAll(false)
                    end
                end
            end)
        end

        local sgj = _G.SharpiesGearJudgeAPI
        local sgjTag = (sgj and sgj.IsReady and sgj.IsReady()) and " |cff00ff00+ SGJ Connected|r" or ""
        SLG:Print("v" .. SLG.VERSION .. " loaded (" .. #SLG.Guides .. " chapters · Profile: " .. SLG:GetProfileName() .. ")" .. sgjTag .. ". Type |cffffff00/slg|r or |cffffff00/slg options|r.")
    end
end)
