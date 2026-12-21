-- ============================================================================
-- Sharpie's Leveling Guide — Professions.lua
-- Live AH-aware dynamic profession route compiler (TSM + Auctionator + Bags/Bank).
-- Evaluates candidate recipes per skill bracket in real time and automatically
-- builds the cheapest route for your current server economy & bag inventory!
-- Copyright (c) 2026 SuperSharpie. All Rights Reserved.
-- ============================================================================

local _, SLG = ...
local Prof = {}
SLG.Professions = Prof

Prof.Guides = {}

-- Vendor-sold staples (priced at vendor cost and grouped under "Vendor / Recipes" in the Shopping List)
Prof.VendorItems = {
    [159]   = 5,     -- Refreshing Spring Water
    [2678]  = 10,    -- Mild Spices
    [2692]  = 40,    -- Hot Spices
    [3713]  = 160,   -- Soothing Spices
    [8932]  = 2000,  -- Alterac Swiss
    [2320]  = 10,    -- Coarse Thread
    [2321]  = 100,   -- Fine Thread
    [4291]  = 500,   -- Silken Thread
    [8343]  = 2000,  -- Heavy Silken Thread
    [14341] = 5000,  -- Rune Thread
    [2324]  = 25,    -- Bleach
    [2604]  = 50,    -- Red Dye
    [6260]  = 50,    -- Blue Dye
    [4341]  = 500,   -- Yellow Dye
    [4340]  = 350,   -- Gray Dye
    [3371]  = 5,     -- Empty Vial
    [3372]  = 40,    -- Leaded Vial
    [8925]  = 500,   -- Crystal Vial
    [4289]  = 50,    -- Salt
    [4290]  = 250,   -- Curing Salt
    [2880]  = 100,   -- Weak Flux
    [3466]  = 2000,  -- Strong Flux
    [4400]  = 100,   -- Wooden Stock
    [6217]  = 124,   -- Copper Rod
}

-- Sensible Forever-US copper baselines when neither TSM nor Auctionator has data for an item
Prof.DefaultCosts = {
    -- Vendor staples (always priced at vendor cost when marked vendor = true)
    [159]   = 5,     -- Refreshing Spring Water
    [2678]  = 10,    -- Mild Spices
    [2692]  = 40,    -- Hot Spices
    [3713]  = 160,   -- Soothing Spices
    [8932]  = 2000,  -- Alterac Swiss (Innkeeper ~20s)
    [2320]  = 10,    -- Coarse Thread
    [2321]  = 100,   -- Fine Thread
    [4291]  = 500,   -- Silken Thread
    [8343]  = 2000,  -- Heavy Silken Thread
    [14341] = 5000,  -- Rune Thread
    [2324]  = 25,    -- Bleach
    [2604]  = 50,    -- Red Dye
    [6260]  = 50,    -- Blue Dye
    [4341]  = 500,   -- Yellow Dye
    [4340]  = 350,   -- Gray Dye
    [3371]  = 5,     -- Empty Vial
    [3372]  = 40,    -- Leaded Vial
    [8925]  = 500,   -- Crystal Vial
    [4289]  = 50,    -- Salt
    [4290]  = 250,   -- Curing Salt (Deeprock Salt / Heavy)
    [2880]  = 100,   -- Weak Flux
    [3466]  = 2000,  -- Strong Flux
    [4400]  = 100,   -- Wooden Stock
    [6217]  = 124,   -- Copper Rod
    -- Cloth & Bolts
    [2589]  = 27,    -- Linen Cloth
    [2996]  = 56,    -- Bolt of Linen Cloth
    [2592]  = 159,   -- Wool Cloth
    [2997]  = 498,   -- Bolt of Woolen Cloth
    [4306]  = 199,   -- Silk Cloth
    [4305]  = 874,   -- Bolt of Silk Cloth
    [4338]  = 536,   -- Mageweave Cloth
    [4339]  = 2657,  -- Bolt of Mageweave
    [14047] = 618,   -- Runecloth
    [14048] = 3278,  -- Bolt of Runecloth
    -- Enchanting
    [10940] = 111,   -- Strange Dust
    [10938] = 159,   -- Lesser Magic Essence
    [10939] = 375,   -- Greater Magic Essence
    [11083] = 453,   -- Soul Dust
    [10998] = 634,   -- Lesser Astral Essence
    [11082] = 1876,  -- Greater Astral Essence
    [11137] = 948,   -- Vision Dust
    [11134] = 982,   -- Lesser Mystic Essence
    [11135] = 2764,  -- Greater Mystic Essence
    [11176] = 2682,  -- Dream Dust
    [11174] = 4268,  -- Lesser Nether Essence
    [11175] = 12871, -- Greater Nether Essence
    [16204] = 3793,  -- Illusion Dust
    [16202] = 11788, -- Lesser Eternal Essence
    [16203] = 33124, -- Greater Eternal Essence
    [10978] = 489,   -- Small Glimmering Shard
    [11138] = 1317,  -- Small Glowing Shard
    [11177] = 10747, -- Small Radiant Shard
    [14343] = 9156,  -- Small Brilliant Shard
    [14344] = 31712, -- Large Brilliant Shard
    -- Herbs & Oils
    [2447]  = 57,    -- Peacebloom
    [765]   = 20,    -- Silverleaf
    [2449]  = 84,    -- Earthroot
    [785]   = 70,    -- Mageroyal
    [2450]  = 133,   -- Briarthorn
    [2452]  = 516,   -- Swiftthistle
    [2453]  = 104,   -- Bruiseweed
    [3820]  = 233,   -- Stranglekelp
    [3355]  = 126,   -- Wild Steelbloom
    [3356]  = 128,   -- Kingsblood
    [3357]  = 259,   -- Liferoot
    [3818]  = 548,   -- Fadeleaf
    [3821]  = 530,   -- Goldthorn
    [3358]  = 417,   -- Khadgar's Whisker
    [3819]  = 1400,  -- Wintersbite
    [8831]  = 719,   -- Purple Lotus
    [8836]  = 2251,  -- Arthas' Tears
    [8838]  = 1685,  -- Sungrass
    [8839]  = 1362,  -- Blindweed
    [8845]  = 4660,  -- Ghost Mushroom
    [8846]  = 2704,  -- Gromsblood
    [13463] = 1881,  -- Dreamfoil
    [13464] = 1465,  -- Golden Sansam
    [13465] = 1459,  -- Mountain Silversage
    [13466] = 2805,  -- Plaguebloom
    [13467] = 1628,  -- Icecap
    [6370]  = 242,   -- Blackmouth Oil
    [6371]  = 53,    -- Fire Oil
    [6358]  = 120,   -- Oily Blackmouth
    [6359]  = 50,    -- Firefin Snapper
    -- Leathers & Hides
    [2934]  = 15,    -- Ruined Leather Scraps
    [2318]  = 45,    -- Light Leather
    [783]   = 140,   -- Light Hide
    [4231]  = 210,   -- Cured Light Hide
    [2319]  = 110,   -- Medium Leather
    [4232]  = 345,   -- Medium Hide
    [4233]  = 420,   -- Cured Medium Hide
    [4234]  = 244,   -- Heavy Leather
    [4235]  = 1226,  -- Heavy Hide
    [4236]  = 1420,  -- Cured Heavy Hide
    [4304]  = 648,   -- Thick Leather
    [8169]  = 593,   -- Thick Hide
    [8172]  = 920,   -- Cured Thick Hide
    [8170]  = 1943,  -- Rugged Leather
    [8171]  = 693,   -- Rugged Hide
    [15407] = 50000, -- Cured Rugged Hide (Salt Shaker cooldown)
    -- Bars, Stones & Engineering Parts
    [2840]  = 127,   -- Copper Bar
    [2841]  = 196,   -- Bronze Bar
    [2842]  = 527,   -- Silver Bar
    [3575]  = 334,   -- Iron Bar
    [3859]  = 924,   -- Steel Bar
    [3577]  = 1020,  -- Gold Bar
    [3860]  = 1159,  -- Mithril Bar
    [6037]  = 1834,  -- Truesilver Bar
    [12359] = 2470,  -- Thorium Bar
    [2835]  = 9,     -- Rough Stone
    [3470]  = 22,    -- Rough Grinding Stone
    [2836]  = 93,    -- Coarse Stone
    [3478]  = 195,   -- Coarse Grinding Stone
    [2838]  = 366,   -- Heavy Stone
    [3486]  = 750,   -- Heavy Grinding Stone
    [7912]  = 194,   -- Solid Stone
    [7966]  = 800,   -- Solid Grinding Stone
    [12365] = 409,   -- Dense Stone
    [4357]  = 15,    -- Rough Blasting Powder
    [4364]  = 91,    -- Coarse Blasting Powder
    [4377]  = 427,   -- Heavy Blasting Powder
    [10505] = 527,   -- Solid Blasting Powder
    [15992] = 829,   -- Dense Blasting Powder
    [4359]  = 160,   -- Handful of Copper Bolts
    [4361]  = 135,   -- Copper Tube
    [4404]  = 115,   -- Silver Contact
    [4375]  = 260,   -- Whirring Bronze Gizmo
    [4371]  = 350,   -- Bronze Tube
    [4382]  = 600,   -- Bronze Framework
    [4387]  = 680,   -- Iron Strut
    [10559] = 1200,  -- Mithril Tube
    [10560] = 1200,  -- Unstable Trigger
    [10561] = 1800,  -- Mithril Casing
    [15994] = 2600,  -- Thorium Widget
    [16000] = 3200,  -- Thorium Tube
    [1210]  = 292,   -- Shadowgem
    [1705]  = 630,   -- Lesser Moonstone
    [3864]  = 1060,  -- Citrine
    [7909]  = 1565,  -- Aquamarine
    [7910]  = 6004,  -- Star Ruby
    -- Cooking & Gold-Making Fish
    [6291]  = 44,    -- Raw Brilliant Smallfish
    [6289]  = 5,     -- Raw Longjaw Mud Snapper
    [6308]  = 19,    -- Raw Bristle Whisker Catfish
    [8365]  = 91,    -- Raw Mithril Head Trout
    [4603]  = 57,    -- Raw Spotted Yellowtail
    [13759] = 339,   -- Raw Nightfin Snapper
    [13760] = 363,   -- Raw Sunscale Salmon
    [13893] = 2485,  -- Large Raw Mightfish
    [6522]  = 1800,  -- Deviate Fish (Savory Deviate Delight)
    [6358]  = 750,   -- Oily Blackmouth (Blackmouth Oil / Free Action Potion)
    [6359]  = 1200,  -- Firefin Snapper (Fire Oil / Elixir of Firepower)
    [13422] = 3500,  -- Stonescale Eel (Stonescale Oil / Flask of the Titans)
    [13755] = 3200,  -- Winter Squid (Grilled Squid +10 Agi raid food)
    [13756] = 400,   -- Raw Summer Bass (Hot Smoked Bass)
    [13754] = 350,   -- Raw Glossy Mightfish
    [7080]  = 18000, -- Essence of Water (Azshara Elemental Water pools)
    -- Cooking Meats / Eggs / Clams
    [2672]  = 102,   -- Stringy Wolf Meat
    [769]   = 104,   -- Chunk of Boar Meat
    [2673]  = 100,   -- Coyote Meat
    [3173]  = 39,    -- Bear Meat
    [2251]  = 40,    -- Gooey Spider Leg
    [5503]  = 80,    -- Clam Meat
    [1015]  = 120,   -- Lean Wolf Flank
    [3730]  = 140,   -- Big Bear Meat
    [12037] = 270,   -- Mystery Meat
    [3685]  = 109,   -- Raptor Egg
    [12184] = 307,   -- Raptor Flesh
    [12203] = 296,   -- Red Wolf Meat
    [12202] = 600,   -- Tiger Meat
    [12204] = 775,   -- Heavy Kodo Meat
    [12205] = 271,   -- White Spider Meat
    [12208] = 278,   -- Tender Wolf Meat
    [12207] = 1434,  -- Giant Egg
    [7974]  = 91,    -- Zesty Clam Meat
}

function Prof:FormatCopper(c)
    c = math.floor((c or 0) + 0.5)
    if c <= 0 then return "0c" end
    local g = math.floor(c / 10000)
    local s = math.floor((c % 10000) / 100)
    local cp = c % 100
    if g > 0 then
        return (s > 0) and string.format("%dg %ds", g, s) or string.format("%dg", g)
    elseif s > 0 then
        return (cp > 0 and s < 10) and string.format("%ds %dc", s, cp) or string.format("%ds", s)
    end
    return string.format("%dc", cp)
end

local LIVE_AH_TTL = 21600 -- 6 hours freshness window for direct C_AuctionHouse search captures

local function IsLiveSource(src)
    return src == "AH Live" or src == "TSM" or src == "Auctionator"
end

function Prof:GetMode()
    return (SLG_DB and SLG_DB.profMode == "power") and "power" or "leveling"
end

function Prof:IsLevelingMode()
    return self:GetMode() == "leveling"
end

function Prof:ToggleMode(explicit)
    SLG_DB = SLG_DB or {}
    if explicit == "power" or explicit == "leveling" then
        SLG_DB.profMode = explicit
    else
        SLG_DB.profMode = (self:GetMode() == "leveling") and "power" or "leveling"
    end
    local lbl = (SLG_DB.profMode == "leveling")
        and "|cff44dd66As You Go|r (level-paced, live bag crafts, no giant mat wall)"
        or "|cffffcc44Power-Level (AH)|r (full AH buyout checklist per bracket)"
    SLG:Print("Profession mode: " .. lbl .. ".")
    self:RefreshAll(false)
    if SLG.UI then SLG.UI:UpdateHeader() end
end

local ZONE_MOB_LEVELS = {
    ["Elwynn Forest"] = { 1, 12 }, ["Dun Morogh"] = { 1, 12 }, ["Teldrassil"] = { 1, 12 },
    ["Durotar"] = { 1, 12 }, ["Mulgore"] = { 1, 12 }, ["Tirisfal Glades"] = { 1, 12 },
    ["Westfall"] = { 10, 20 }, ["Loch Modan"] = { 10, 20 }, ["Darkshore"] = { 10, 20 },
    ["The Barrens"] = { 10, 25 }, ["Silverpine Forest"] = { 10, 20 },
    ["Redridge Mountains"] = { 15, 25 }, ["Stonetalon Mountains"] = { 15, 27 },
    ["Ashenvale"] = { 18, 30 }, ["Duskwood"] = { 18, 30 }, ["Wetlands"] = { 20, 30 },
    ["Hillsbrad Foothills"] = { 20, 30 }, ["Thousand Needles"] = { 25, 35 },
    ["Alterac Mountains"] = { 30, 40 }, ["Arathi Highlands"] = { 30, 40 },
    ["Desolace"] = { 30, 40 }, ["Stranglethorn Vale"] = { 30, 45 },
    ["Dustwallow Marsh"] = { 35, 45 }, ["Badlands"] = { 35, 45 },
    ["Swamp of Sorrows"] = { 35, 45 }, ["Feralas"] = { 40, 50 },
    ["Tanaris"] = { 40, 50 }, ["The Hinterlands"] = { 40, 50 },
    ["Searing Gorge"] = { 43, 50 }, ["Azshara"] = { 48, 55 },
    ["Felwood"] = { 48, 55 }, ["Un'Goro Crater"] = { 48, 55 },
    ["Burning Steppes"] = { 50, 58 }, ["Western Plaguelands"] = { 51, 58 },
    ["Eastern Plaguelands"] = { 53, 60 }, ["Winterspring"] = { 53, 60 },
    ["Silithus"] = { 55, 60 }, ["Moonglade"] = { 50, 60 },
}

local function FormatFarmLevelTag(farm, playerLvl)
    if not farm then return "", nil, nil end
    local lo, hi
    if type(farm.lvl) == "table" then
        lo, hi = farm.lvl[1], farm.lvl[2]
    elseif farm.note then
        local a, b = string.match(farm.note, "L(%d+)%-(%d+)")
        if a and b then lo, hi = tonumber(a), tonumber(b) end
    end
    if not lo and farm.zone and ZONE_MOB_LEVELS[farm.zone] then
        lo, hi = ZONE_MOB_LEVELS[farm.zone][1], ZONE_MOB_LEVELS[farm.zone][2]
    end
    if not lo then return "", nil, nil end
    hi = hi or lo
    local p = playerLvl or 1
    local col
    if p >= hi + 3 then
        col = "|cff44dd66" -- easy green
    elseif p >= lo - 1 then
        col = "|cffffd040" -- on-level yellow
    elseif p >= lo - 4 then
        col = "|cffff8833" -- tough orange
    else
        col = "|cffff4444" -- high-level red
    end
    return string.format("%sL%d-%d|r", col, lo, hi), lo, hi
end

local function ResolveSpellTokens(str)
    if not str or not string.find(str, "{spell:", 1, true) then return str end
    return (string.gsub(str, "{spell:(%d+)|([^}]+)}", function(idStr, fallback)
        local live = SLG.GetSpellInfo and SLG.GetSpellInfo(tonumber(idStr))
        return (live and live ~= "") and live or fallback
    end))
end

local function BracketCharLevelRange(fromSkill, toSkill, explicit)
    if type(explicit) == "table" and explicit[1] and explicit[2] then
        return explicit[1], explicit[2]
    end
    local function skillToLvl(s)
        if s <= 1 then return 1 end
        if s <= 75 then return math.max(5, math.floor(5 + (s / 75) * 11 + 0.5)) end
        if s <= 150 then return math.floor(16 + ((s - 75) / 75) * 12 + 0.5) end
        if s <= 225 then return math.floor(28 + ((s - 150) / 75) * 14 + 0.5) end
        return math.min(60, math.floor(42 + ((s - 225) / 75) * 18 + 0.5))
    end
    return skillToLvl(fromSkill or 1), skillToLvl(toSkill or 75)
end

-- Pick the closest NPC location to the player's current map/world position.
-- Accepts a single { npc, zone, x, y }, a faction table { Alliance = ..., Horde = ... }, or an array of candidates.
function Prof:PickClosestLocation(spec, faction)
    if not spec then return nil, nil end
    local raw = spec
    if faction and (raw.Alliance or raw.Horde) then
        raw = raw[faction]
    end
    if not raw then return nil, nil end
    local list
    if raw[1] and type(raw[1]) == "table" then
        list = raw
    elseif raw.zone then
        list = { raw }
    else
        return nil, nil
    end
    if #list == 1 then
        return list[1], {}
    end

    local pCont, px, py, pMapID
    if SLG.MapData and SLG.MapData.GetPlayerWorldPos then
        pCont, px, py, pMapID = SLG.MapData:GetPlayerWorldPos()
    end

    local bestIdx, bestScore = 1, math.huge
    local scored = {}
    for i, cand in ipairs(list) do
        local score = 2000000 + i
        if cand.zone and cand.x and cand.y and SLG.MapData and SLG.MapData.GetWaypointWorldPos then
            local tCont, tx, ty, tMapID = SLG.MapData:GetWaypointWorldPos(cand.zone, cand.x, cand.y)
            if pMapID and tMapID and pMapID == tMapID then
                local dx = (tx and px) and (tx - px) or 0
                local dy = (ty and py) and (ty - py) or 0
                score = math.sqrt(dx * dx + dy * dy)
            elseif pCont and tCont and pCont == tCont and px and py and tx and ty then
                local dx, dy = tx - px, ty - py
                score = 500 + math.sqrt(dx * dx + dy * dy)
            elseif pCont and tCont and pCont == tCont then
                score = 50000 + i
            end
        end
        score = score + (cand.penalty or 0)
        scored[i] = { cand = cand, score = score, idx = i }
        if score < bestScore then
            bestScore = score
            bestIdx = i
        end
    end

    table.sort(scored, function(a, b)
        if a.score ~= b.score then return a.score < b.score end
        return a.idx < b.idx
    end)

    local best = scored[1].cand
    local alts = {}
    for i = 2, #scored do
        table.insert(alts, scored[i].cand)
    end
    return best, alts
end

-- ----------------------------------------------------------------------------
-- Profession trainers (ProfTrainers.lua): the nearest one that really teaches the rank, town and zone trainers included
-- ----------------------------------------------------------------------------
local RANK_OF_CAP = { [75] = 1, [150] = 2, [225] = 3, [300] = 4 }
local RANK_NAME = { "Apprentice", "Journeyman", "Expert", "Artisan" }
local TRAIN_MIN_SKILL = { [150] = 50, [225] = 125, [300] = 200 }    -- skill a trainer wants before the next rank
local MAX_TRAINER_PINS = 3
local trainerList = {}
Prof.trainerPick = {}            -- [prof:rank] = the trainer the player clicked, kept until the rank is learned

local function TrainersOf(prof)
    local list = trainerList[prof]
    if list then return list end
    list = {}
    trainerList[prof] = list
    for line in string.gmatch(SLG.ProfTrainers and SLG.ProfTrainers[prof] or "", "[^\n]+") do
        local npc, f, top, zone, x, y, low, note = strsplit("|", line)
        list[#list + 1] = { npc = npc, A = f:find("A") ~= nil, H = f:find("H") ~= nil, top = tonumber(top), zone = zone,
            x = tonumber(x), y = tonumber(y), low = tonumber(low), note = (note and note ~= "") and note or nil }
    end
    return list
end

-- the step as it should look from where you stand (a copy), or the step itself when it isn't a trainer stop
function Prof:WithNearestTrainer(st, faction)
    local act = st.actions and #st.actions == 1 and st.actions[1]
    if not (act and act.type == "skill" and act.maxRank and act.prof) then return st end
    local rank = RANK_OF_CAP[act.maxRank]
    if not rank or not (SLG.MapData and SLG.MapData.GetPlayerWorldPos and SLG.MapData:GetPlayerWorldPos()) then return st end
    local lvl = UnitLevel and UnitLevel("player") or 60
    local key = (faction == "Horde") and "H" or "A"
    local cands = {}
    for _, t in ipairs(TrainersOf(act.prof)) do
        if t[key] and t.top >= rank then
            -- a zone well above you only when nothing else on this continent teaches it
            t.penalty = ((lvl < t.low - 2) and 20000 or 0) - t.top * 5
            cands[#cands + 1] = t
        end
    end
    if #cands == 0 then return st end    -- learned from a book or a quest
    local best, others = self:PickClosestLocation(cands)
    local pickKey = act.prof .. ":" .. rank
    local pick = self.trainerPick[pickKey]
    local list, zones = { best }, { [best.zone] = true }
    for _, t in ipairs(others or {}) do
        if #list >= MAX_TRAINER_PINS then break end
        if not zones[t.zone] then zones[t.zone] = true; list[#list + 1] = t end
    end
    local sel = best
    for _, t in ipairs(list) do if pick == t.npc .. ":" .. t.zone then sel = t end end
    local c = {}
    for k, v in pairs(st) do c[k] = v end
    c.target = sel.npc
    c.waypoints = { { zone = sel.zone, x = sel.x, y = sel.y } }
    local goal = st.trainGoal or string.format("%s |cSLG_WARN_%s %s%s|r.", rank == 1 and "Learn" or "Train", RANK_NAME[rank],
        act.prof, rank > 1 and string.format(" (cap %d)", act.maxRank) or "")
    local function Note(t)
        return string.format("%s: |cSLG_NPC_%s|r in %s%s (%.1f, %.1f). %s", t == best and "Nearest trainer" or "Trainer",
            t.npc, t.zone, t.note and (", " .. t.note) or "", t.x, t.y, goal)
    end
    if not (#cands == 1 and sel.npc == st.target) then    -- the only trainer, already named: keep the hand-written text
        c.notes = {}
        for i, n in ipairs(st.notes or {}) do c.notes[i] = n end
        c.notes[1] = Note(sel)
    end
    if #list > 1 then
        c.altLocations = {}
        for i, t in ipairs(list) do
            c.altLocations[i] = { npc = t.npc, zone = t.zone, x = t.x, y = t.y, label = t.zone .. " · " .. t.npc,
                isDefault = (i == 1) or nil, trainerKey = pickKey, note1 = Note(t) }
        end
        c._selectedLocKey = sel.npc .. ":" .. sel.zone
    end
    return c
end

-- Gathering and First Aid chapters have fixed steps: point their trainer stops at the nearest trainer too
function Prof:PointTrainers(guide)
    if not (guide and guide.pack == "professions" and not guide.isDynamicProf and guide.steps) then return false end
    local faction = SLG:GetPlayerFaction()
    guide._trainerSteps = guide._trainerSteps or {}
    local any = false
    for i, st in ipairs(guide.steps) do
        local orig = guide._trainerSteps[i] or st
        if not orig.faction or orig.faction == faction then
            local new = self:WithNearestTrainer(orig, faction)
            if new ~= orig then
                guide._trainerSteps[i] = orig
                guide.steps[i] = new
                any = true
            end
        end
    end
    return any
end

function Prof:GetAHPriceBucket(create)
    if not SLG_DB then return nil end
    local realm = (GetRealmName and GetRealmName()) or "Realm"
    local fac = (SLG.GetPlayerFaction and SLG:GetPlayerFaction()) or "Alliance"
    local key = realm .. ":" .. fac
    if not SLG_DB.ahPrices then
        if not create then return nil end
        SLG_DB.ahPrices = {}
    end
    if not SLG_DB.ahPrices[key] then
        if not create then return nil end
        SLG_DB.ahPrices[key] = {}
    end
    return SLG_DB.ahPrices[key]
end

function Prof:RecordLiveAHPrice(itemId, copper)
    itemId = tonumber(itemId)
    copper = tonumber(copper)
    if not itemId or not copper or copper <= 0 then return false end
    local bucket = self:GetAHPriceBucket(true)
    if not bucket then return false end
    local now = (time and time()) or 0
    local prev = bucket[itemId]
    local changed = (not prev) or (prev.p ~= copper)
    bucket[itemId] = { p = math.floor(copper + 0.5), t = now }
    return changed
end

function Prof:ScheduleLiveAHRefresh()
    if self._ahRefreshPending then return end
    self._ahRefreshPending = true
    local function doRefresh()
        self._ahRefreshPending = nil
        local cur = SLG.Engine and SLG.Engine.currentGuide
        if cur and cur.isDynamicProf then
            self:RefreshAll(false)
        elseif SLG.UI and SLG.UI.shopFrame and SLG.UI.shopFrame:IsShown() then
            SLG.UI:RefreshShoppingList()
        end
    end
    if C_Timer and C_Timer.After then
        C_Timer.After(0.25, doRefresh)
    else
        doRefresh()
    end
end

-- Capture real-time server buyout prices whenever the player searches/browses the AH (TSM, Blizzard AH, Auctionator, DaylightUI)
function Prof:CaptureLiveAHResults(event, arg1)
    if not C_AuctionHouse then return false end
    local changed = false
    if event == "COMMODITY_SEARCH_RESULTS_UPDATED" and arg1 then
        local itemId = tonumber(arg1)
        if itemId and C_AuctionHouse.GetNumCommoditySearchResults and C_AuctionHouse.GetCommoditySearchResultInfo then
            local n = C_AuctionHouse.GetNumCommoditySearchResults(itemId) or 0
            if n > 0 then
                local info = C_AuctionHouse.GetCommoditySearchResultInfo(itemId, 1)
                if info and info.unitPrice and info.unitPrice > 0 then
                    if self:RecordLiveAHPrice(itemId, info.unitPrice) then changed = true end
                end
            end
        end
    elseif event == "ITEM_SEARCH_RESULTS_UPDATED" and type(arg1) == "table" and arg1.itemID then
        local itemId = tonumber(arg1.itemID)
        if itemId and C_AuctionHouse.GetNumItemSearchResults and C_AuctionHouse.GetItemSearchResultInfo then
            local n = math.min(C_AuctionHouse.GetNumItemSearchResults(arg1) or 0, 20)
            local best = nil
            for i = 1, n do
                local info = C_AuctionHouse.GetItemSearchResultInfo(arg1, i)
                local b = info and info.buyoutAmount
                if b and b > 0 and (not best or b < best) then
                    best = b
                end
            end
            if best and self:RecordLiveAHPrice(itemId, best) then changed = true end
        end
    elseif event == "AUCTION_HOUSE_BROWSE_RESULTS_UPDATED" and C_AuctionHouse.GetBrowseResults then
        local results = C_AuctionHouse.GetBrowseResults()
        if type(results) == "table" then
            for _, r in ipairs(results) do
                local id = r and r.itemKey and tonumber(r.itemKey.itemID)
                local mp = r and tonumber(r.minPrice)
                if id and mp and mp > 0 then
                    if self:RecordLiveAHPrice(id, mp) then changed = true end
                end
            end
        end
    end
    if changed then
        self:ScheduleLiveAHRefresh()
    end
    return changed
end

-- Query live AH price in copper + source tag ("Vendor" | "AH Live" | "TSM" | "Auctionator" | "Est.")
function Prof:GetItemPrice(itemId, vendorCost)
    if vendorCost and vendorCost > 0 then
        return vendorCost, "Vendor"
    end
    itemId = tonumber(itemId)
    if not itemId then return 0, "Est." end

    -- 1. Direct real-time AH buyout captured from C_AuctionHouse searches this session (fresh within 6h)
    local bucket = self:GetAHPriceBucket(false)
    if bucket then
        local rec = bucket[itemId]
        if rec and rec.p and rec.p > 0 then
            local now = (time and time()) or 0
            if now == 0 or not rec.t or (now - rec.t) <= LIVE_AH_TTL then
                return rec.p, "AH Live"
            end
        end
    end

    -- 2. TradeSkillMaster live price (prefer dbminbuyout / dbrecent BEFORE 14-day dbmarket average!)
    local tsm = _G.TSM_API
    if tsm and type(tsm.GetCustomPriceValue) == "function" then
        local itemStr = "i:" .. tostring(itemId)
        local sources = { "dbminbuyout", "dbrecent", "dbmarket", "dbregionmarketavg", "dbregionhistorical" }
        for _, src in ipairs(sources) do
            local ok, val = pcall(tsm.GetCustomPriceValue, src, itemStr)
            if ok and type(val) == "number" and val > 0 then
                return val, "TSM"
            end
        end
    end

    -- 3. Auctionator live price
    local auc = _G.Auctionator
    if auc and auc.API and auc.API.v1 and type(auc.API.v1.GetAuctionPriceByItemID) == "function" then
        local ok, val = pcall(auc.API.v1.GetAuctionPriceByItemID, "SharpiesLevelingGuide", itemId)
        if ok and type(val) == "number" and val > 0 then
            return val, "Auctionator"
        end
    end

    -- 4. Standalone fallback baseline
    return self.DefaultCosts[itemId] or 500, "Est."
end

-- True once the player has learned the option's vendor recipe (opt.recipeSpell = the cooking/craft spell it teaches)
function Prof:KnowsOptionRecipe(opt)
    local sid = opt and opt.recipeSpell
    if not sid then return false end
    if IsPlayerSpell and IsPlayerSpell(sid) then return true end
    if IsSpellKnown and IsSpellKnown(sid) then return true end
    return false
end

-- Which of a guide's vendor recipes are known, as a short string (changes when one is learned)
function Prof:RecipeSignature(guide)
    local def = guide and (guide.def or guide)
    local parts = {}
    for _, entry in ipairs((def and def.entries) or {}) do
        if entry.kind == "bracket" then
            for _, opt in ipairs(entry.options or {}) do
                if opt.recipeSpell then
                    parts[#parts + 1] = self:KnowsOptionRecipe(opt) and "1" or "0"
                end
            end
        end
    end
    return table.concat(parts)
end

-- Evaluate a single candidate recipe option for a bracket [fromSkill -> toSkill]
function Prof:EvaluateOption(opt, fromSkill, toSkill, curSkill, faction)
    if opt.faction and opt.faction ~= faction then
        return nil
    end
    local span = math.max(1, toSkill - fromSkill)
    local startAt = math.max(fromSkill, curSkill)
    local remPts = math.max(0, toSkill - startAt)
    local baseCrafts = opt.crafts or span
    local needCrafts = (remPts <= 0) and baseCrafts or math.max(1, math.ceil(baseCrafts * (remPts / span)))
    -- skillUp = { yellow, grey }: expected crafts from the skill-up chance (1 while orange, then (grey - skill) / (grey - yellow))
    local su = opt.skillUp
    if remPts > 0 and su and su[1] and su[2] and su[2] > su[1] then
        local sum = 0
        for s = startAt, toSkill - 1 do
            if s < su[1] then
                sum = sum + 1
            else
                sum = sum + (su[2] - su[1]) / math.max(1, su[2] - s)
            end
        end
        needCrafts = math.max(1, math.ceil(sum))
    end

    local buyCost, fullCost = 0, 0
    local primarySrc = nil
    local matDetails = {}
    local craftableNow = nil

    for _, mat in ipairs(opt.mats or {}) do
        local perC = mat.perCraft or 1
        local qty = math.max(1, math.ceil(perC * needCrafts))
        local have = SLG.GetItemCount(mat.itemId, true) or 0
        local missing = math.max(0, qty - have)
        local canMake = math.floor(have / math.max(0.01, perC))
        if craftableNow == nil or canMake < craftableNow then
            craftableNow = canMake
        end
        local unitPrice, src = self:GetItemPrice(mat.itemId, mat.vendorCost)
        if IsLiveSource(src) then
            if src == "AH Live" or not IsLiveSource(primarySrc) then
                primarySrc = src
            end
        elseif not primarySrc then
            primarySrc = src
        end
        buyCost = buyCost + missing * unitPrice
        fullCost = fullCost + qty * unitPrice
        table.insert(matDetails, {
            itemId = mat.itemId,
            name = mat.name,
            qty = qty,
            perCraft = perC,
            have = have,
            missing = missing,
            unitPrice = unitPrice,
            vendorCost = mat.vendorCost,
        })
    end

    -- Include one-time vendor recipe scroll cost if specified (only when you don't own the recipe / haven't passed bracket)
    local recipeFee = (remPts > 0 and not self:KnowsOptionRecipe(opt) and opt.recipeCost) or 0
    return {
        opt = opt,
        needCrafts = needCrafts,
        craftableNow = craftableNow or 0,
        buyCost = buyCost + recipeFee,
        fullCost = fullCost + recipeFee,
        src = primarySrc or "Est.",
        mats = matDetails,
    }
end

-- Build live steps for a dynamic profession guide definition
function Prof:CompileGuide(def)
    local faction = SLG:GetPlayerFaction()
    local curSkill = SLG:GetProfessionSkill(def.profName)
    local playerLvl = (UnitLevel and UnitLevel("player")) or 1
    local levelingMode = self:IsLevelingMode()
    local steps = {}
    local totalEstCost = 0
    local liveSource = nil

    -- a bracket that stops short of the skill the next rank needs runs on to that skill, so the trainer step never comes too early
    local bracketEnd = {}
    local entries = def.entries or {}
    for i, e in ipairs(entries) do
        if e.kind == "bracket" then
            local toS = e.toSkill or 75
            for j = i + 1, #entries do
                local n = entries[j]
                if n.kind ~= "step" then break end
                for _, a in ipairs(n.step and n.step.actions or {}) do
                    local need = a.type == "skill" and a.maxRank and TRAIN_MIN_SKILL[a.maxRank]
                    if need and need > toS then toS = need end
                end
            end
            bracketEnd[e] = toS
        end
    end

    for _, entry in ipairs(entries) do
        if entry.kind == "step" then
            -- Static step (trainers, books, Artisan unlock quests) — auto-pick closest capital trainer if entry.locs provided!
            if not entry.faction or entry.faction == faction then
                local st = entry.step
                local near = self:WithNearestTrainer(st, faction)
                if near ~= st then
                    st = near
                elseif entry.locs then
                    local bestLoc, altLocs = self:PickClosestLocation(entry.locs, faction)
                    if bestLoc then
                        local clone = {}
                        for k, v in pairs(st) do clone[k] = v end
                        clone.target = bestLoc.npc
                        clone.waypoints = { { zone = bestLoc.zone, x = bestLoc.x, y = bestLoc.y } }
                        if bestLoc.note or (altLocs and #altLocs > 0) then
                            local newNotes = {}
                            for _, n in ipairs(st.notes or {}) do table.insert(newNotes, n) end
                            if bestLoc.npc and bestLoc.zone then
                                newNotes[1] = string.format("Nearest trainer: |cSLG_NPC_%s|r in %s (%.1f, %.1f).",
                                    bestLoc.npc, bestLoc.zone, bestLoc.x or 0, bestLoc.y or 0)
                                    .. (st.trainGoal and (" " .. st.trainGoal) or "")
                            end
                            clone.notes = newNotes
                        end
                        if altLocs and #altLocs > 0 then
                            local pins = {
                                { npc = bestLoc.npc, zone = bestLoc.zone, x = bestLoc.x, y = bestLoc.y, label = bestLoc.zone .. " · " .. bestLoc.npc, isDefault = true },
                            }
                            for _, al in ipairs(altLocs) do
                                table.insert(pins, {
                                    npc = al.npc, zone = al.zone, x = al.x, y = al.y,
                                    label = al.zone .. " · " .. al.npc,
                                })
                            end
                            clone.altLocations = pins
                            clone._selectedLocKey = bestLoc.npc .. ":" .. bestLoc.zone
                        end
                        st = clone
                    end
                end
                table.insert(steps, st)
            end
        elseif entry.kind == "bracket" then
            local fromS = entry.fromSkill or 1
            local toS = bracketEnd[entry] or entry.toSkill or 75
            local scored = {}
            for idx, opt in ipairs(entry.options or {}) do
                local res = self:EvaluateOption(opt, fromS, toS, curSkill, faction)
                if res then
                    res._ord = idx
                    table.insert(scored, res)
                end
            end
            table.sort(scored, function(a, b)
                if a.buyCost ~= b.buyCost then return a.buyCost < b.buyCost end
                if a.fullCost ~= b.fullCost then return a.fullCost < b.fullCost end
                return a._ord < b._ord
            end)

            local best = scored[1]
            local runner = scored[2]
            if best then
                local opt = best.opt
                local optName = ResolveSpellTokens(opt.name)
                local optTip = opt.tip and ResolveSpellTokens(opt.tip) or nil
                local runnerName = runner and ResolveSpellTokens(runner.opt.name) or nil
                if curSkill < toS then
                    totalEstCost = totalEstCost + best.buyCost
                end
                if IsLiveSource(best.src) then
                    if best.src == "AH Live" or not liveSource then
                        liveSource = best.src
                    end
                end

                -- Optional vendor recipe pickup step (auto-picks closest faction-matched vendor + clickable alt locations!)
                local vendor, altVendors = self:PickClosestLocation(opt.vendor, faction)
                if vendor and vendor.zone and curSkill < toS and not self:KnowsOptionRecipe(opt) then
                    local altHint = ""
                    if altVendors and #altVendors > 0 then
                        local names = {}
                        for _, av in ipairs(altVendors) do
                            table.insert(names, av.npc .. " in " .. av.zone)
                        end
                        altHint = " (alt: " .. table.concat(names, ", ") .. ")"
                    elseif vendor.note then
                        altHint = " (" .. vendor.note .. ")"
                    end
                    local vNotes = {
                        string.format("Buy |cSLG_LOOT_%s|r from |cSLG_NPC_%s|r in %s%s%s.",
                            opt.recipeItem or ("Recipe: " .. opt.name),
                            vendor.npc, vendor.zone,
                            (vendor.x and vendor.y) and string.format(" (%.1f, %.1f)", vendor.x, vendor.y) or "",
                            altHint)
                    }
                    local vActions = {}
                    if opt.recipeItemId then
                        table.insert(vActions, {
                            type = "collect",
                            itemId = opt.recipeItemId,
                            count = 1,
                            includeBank = true,
                            prof = def.profName,
                            untilSkill = toS,
                            fromSkill = fromS,
                            isVendor = true,
                            vendorCost = opt.recipeCost or 0,
                            vendorNpc = vendor.npc,
                            vendorZone = vendor.zone,
                            text = opt.recipeItem or ("Buy " .. opt.name .. " recipe"),
                        })
                    else
                        table.insert(vActions, {
                            type = "skill",
                            prof = def.profName,
                            level = math.min(toS, math.max(fromS + 1, curSkill + 1)),
                            text = "Learn " .. (opt.recipeItem or opt.name) .. " (or click to check off)",
                        })
                    end
                    local vAltLocs = nil
                    if altVendors and #altVendors > 0 and vendor.x and vendor.y then
                        vAltLocs = {
                            { npc = vendor.npc, zone = vendor.zone, x = vendor.x, y = vendor.y, label = vendor.zone .. " · " .. vendor.npc, isDefault = true },
                        }
                        for _, av in ipairs(altVendors) do
                            if av.x and av.y then -- pins only for vendors with known coordinates
                                table.insert(vAltLocs, {
                                    npc = av.npc, zone = av.zone, x = av.x, y = av.y,
                                    label = av.zone .. " · " .. av.npc,
                                })
                            end
                        end
                        if #vAltLocs < 2 then vAltLocs = nil end
                    end
                    table.insert(steps, {
                        target = vendor.npc,
                        notes = vNotes,
                        -- a vendor without known coordinates gets the step text only, no map pin
                        waypoints = (vendor.x and vendor.y) and { { zone = vendor.zone, x = vendor.x, y = vendor.y } } or nil,
                        actions = vActions,
                        -- the unlearned recipe also goes on the Shopping List (the step is dropped once learned)
                        shopBuys = opt.recipeBuyId and {
                            { itemId = opt.recipeBuyId, name = opt.recipeItem, cost = opt.recipeCost or 0,
                              vendorNpc = vendor.npc, vendorZone = vendor.zone, fromSkill = fromS, untilSkill = toS,
                              label = "Recipe" },
                        } or nil,
                        altLocations = vAltLocs,
                        _selectedLocKey = vAltLocs and (vendor.npc .. ":" .. vendor.zone) or nil,
                    })
                end

                -- Build mode-aware step guidance ("As You Go" vs "Power-Level (AH)")
                local notes = {}
                if entry.headerNote then table.insert(notes, entry.headerNote) end

                local shopMats = {}
                for _, md in ipairs(best.mats) do
                    table.insert(shopMats, {
                        type = "collect",
                        itemId = md.itemId,
                        count = md.qty,
                        perCraft = md.perCraft,
                        includeBank = true,
                        prof = def.profName,
                        untilSkill = toS,
                        fromSkill = fromS,
                        isVendor = (md.vendorCost and md.vendorCost > 0) and true or false,
                        vendorCost = md.vendorCost,
                        text = md.name,
                    })
                end

                local actions = {}
                if levelingMode then
                    local lvlLo, lvlHi = BracketCharLevelRange(fromS, toS, entry.charLvl)
                    if playerLvl < lvlLo then
                        table.insert(notes, string.format("|cSLG_NPC_AHEAD OF LEVEL (L%d-%d bracket):|r No rush — mats drop naturally once you reach Level %d+ zones!", lvlLo, lvlHi, lvlLo))
                    elseif playerLvl <= lvlHi + 2 then
                        table.insert(notes, string.format("|cSLG_OBJ_ON PACE (L%d-%d bracket):|r Keep questing & craft as you loot — no need to buy everything upfront!", lvlLo, lvlHi))
                    else
                        table.insert(notes, string.format("|cSLG_WARN_CATCH-UP (L%d-%d bracket):|r Craft what you have in bags or quick-farm / grab cheap mats on AH.", lvlLo, lvlHi))
                    end

                    local canNow = best.craftableNow or 0
                    if canNow > 0 then
                        table.insert(notes, string.format("|cSLG_OBJ_CRAFT NOW (from bags/bank):|r %dx |cSLG_LOOT_%s|r (~%d total crafts to %d)",
                            canNow, optName, best.needCrafts, toS))
                    else
                        local ahHint = (best.buyCost > 0) and string.format(" · ~%s %s if buying all", self:FormatCopper(best.buyCost), best.src) or ""
                        table.insert(notes, string.format("Craft |cSLG_LOOT_%s|r as you loot mats (~%d crafts to %d%s).", optName, best.needCrafts, toS, ahHint))
                    end

                    local ms = ResolveSpellTokens(opt.milestone or entry.milestone)
                    if ms then
                        table.insert(notes, "|cSLG_WARN_NEXT GEAR:|r " .. ms)
                    elseif optTip then
                        table.insert(notes, optTip)
                    end
                else
                    local priceTag
                    if best.buyCost <= 0 then
                        priceTag = string.format("|cSLG_OBJ_FREE IN BAGS/BANK:|r %s (0c to buy for ~%d crafts!)", optName, best.needCrafts)
                    else
                        priceTag = string.format("|cSLG_OBJ_CHEAPEST (%s):|r %s (~%s for ~%d crafts)",
                            best.src, optName, self:FormatCopper(best.buyCost), best.needCrafts)
                    end
                    if runner then
                        priceTag = priceTag .. string.format("\nAlt: %s (~%s)", runnerName, self:FormatCopper(runner.buyCost))
                    end
                    table.insert(notes, priceTag)
                    if optTip then table.insert(notes, optTip) end
                    for _, sm in ipairs(shopMats) do
                        table.insert(actions, sm)
                    end
                end

                -- Optional faction-matched Vendor-Buyable & World/Dungeon-Drop recipes for this bracket
                local recipePins = nil
                if entry.recipes and #entry.recipes > 0 then
                    local vList, dList = {}, {}
                    for _, rec in ipairs(entry.recipes) do
                        if not rec.faction or rec.faction == faction then
                            local ownedTag = (rec.itemId and (SLG.GetItemCount(rec.itemId, true) or 0) > 0)
                                and "|cSLG_OBJ_[IN BAGS — LEARN!]|r " or ""
                            local skillTag = rec.skill and (" (" .. tostring(rec.skill) .. ")") or ""
                            if rec.kind == "vendor" then
                                local loc = rec.zone or ""
                                if rec.x and rec.y then
                                    loc = loc .. string.format(" %.1f, %.1f", rec.x, rec.y)
                                end
                                local lim = rec.limited and ", Limited" or ""
                                local desc = ownedTag .. "|cSLG_LOOT_" .. rec.name .. "|r" .. skillTag
                                    .. " — |cSLG_NPC_" .. (rec.npc or "Vendor") .. "|r"
                                    .. (loc ~= "" and (" (" .. loc .. lim .. ")") or "")
                                    .. (rec.note and (" [" .. rec.note .. "]") or "")
                                table.insert(vList, desc)
                                if rec.zone and rec.x and rec.y and rec.npc then
                                    recipePins = recipePins or {}
                                    if #recipePins < 3 then
                                        local shortRec = rec.name:gsub("^Pattern:%s*", ""):gsub("^Formula:%s*", ""):gsub("^Recipe:%s*", ""):gsub("^Plans:%s*", ""):gsub("^Schematic:%s*", "")
                                        table.insert(recipePins, {
                                            npc = rec.npc,
                                            zone = rec.zone,
                                            x = rec.x,
                                            y = rec.y,
                                            label = rec.npc .. " (" .. rec.zone .. ") — " .. shortRec,
                                        })
                                    end
                                end
                            else
                                local srcTxt = rec.source and (" — " .. rec.source) or ""
                                local desc = ownedTag .. "|cSLG_LOOT_" .. rec.name .. "|r" .. skillTag
                                    .. srcTxt
                                    .. (rec.note and (" [" .. rec.note .. "]") or "")
                                table.insert(dList, desc)
                            end
                        end
                    end
                    if #vList > 0 then
                        table.insert(notes, "|cff44ddffVENDOR RECIPES:|r " .. table.concat(vList, " · "))
                    end
                    if #dList > 0 then
                        table.insert(notes, "|cSLG_WARN_WORLD / AH DROPS:|r " .. table.concat(dList, " · "))
                    end
                end

                -- Optional 0g self-farm guidance + auto-pick closest farm spot (plus clickable nearby alt farm pins!)
                local bestFarm, altFarms = self:PickClosestLocation(opt.farm or entry.farm, faction)
                local stepWaypoints = nil
                local allPins = nil
                if bestFarm and best.buyCost > 0 then
                    local altFarmNames = {}
                    for i = 1, math.min(2, altFarms and #altFarms or 0) do
                        local af = altFarms[i]
                        table.insert(altFarmNames, af.short and (af.zone .. " (" .. af.short .. ")") or af.zone)
                    end
                    local altSuffix = (#altFarmNames > 0) and (" · Alts: " .. table.concat(altFarmNames, ", ")) or ""
                    if bestFarm.note then
                        table.insert(notes, string.format("|cSLG_OBJ_SELF-FARM (0g, nearest):|r %s (%.1f, %.1f) — %s%s",
                            bestFarm.zone or "", bestFarm.x or 0, bestFarm.y or 0, bestFarm.note, altSuffix))
                    end
                    if bestFarm.zone and bestFarm.x and bestFarm.y then
                        stepWaypoints = { { zone = bestFarm.zone, x = bestFarm.x, y = bestFarm.y, radius = bestFarm.radius or 50 } }
                        local function buildFarmPin(fm, isDef)
                            local lvlTag, lo, hi = FormatFarmLevelTag(fm, playerLvl)
                            local namePart = fm.short and (fm.zone .. " (" .. fm.short .. ")") or fm.zone
                            local lbl = (lvlTag ~= "") and (lvlTag .. " " .. namePart) or ("Farm · " .. namePart)
                            return {
                                npc = nil,
                                zone = fm.zone,
                                x = fm.x,
                                y = fm.y,
                                radius = fm.radius or 50,
                                label = lbl,
                                mobMin = lo,
                                mobMax = hi,
                                note = fm.note,
                                isDefault = isDef and true or nil,
                            }
                        end
                        allPins = { buildFarmPin(bestFarm, true) }
                        for i = 1, math.min(2, altFarms and #altFarms or 0) do
                            local af = altFarms[i]
                            if af.zone and af.x and af.y then
                                table.insert(allPins, buildFarmPin(af, false))
                            end
                        end
                    end
                end
                if recipePins and #recipePins > 0 then
                    allPins = allPins or {}
                    for _, rp in ipairs(recipePins) do
                        if #allPins < 4 then
                            table.insert(allPins, rp)
                        end
                    end
                end

                table.insert(actions, {
                    type = "skill",
                    prof = def.profName,
                    level = toS,
                    text = string.format("Craft %s to %s %d", optName, def.profName, toS),
                })

                local prodInfo
                if opt.produces and opt.produces.itemId then
                    local rawMat = opt.mats and opt.mats[1]
                    prodInfo = {
                        itemId = opt.produces.itemId,
                        count = math.max(1, math.floor((opt.produces.perCraft or 1) * best.needCrafts + 0.5)),
                        untilSkill = toS,
                        rawItemId = rawMat and rawMat.itemId or nil,
                        rawName = rawMat and rawMat.name or nil,
                        rawPerUnit = (rawMat and rawMat.perCraft or 1) / math.max(0.01, opt.produces.perCraft or 1),
                        rawVendorCost = rawMat and rawMat.vendorCost or nil,
                    }
                end

                table.insert(steps, {
                    notes = notes,
                    waypoints = stepWaypoints,
                    actions = actions,
                    shopMats = shopMats,
                    craftableNow = best.craftableNow or 0,
                    produces = prodInfo,
                    altLocations = allPins,
                    _selectedLocKey = (stepWaypoints and allPins) and ("farm:" .. stepWaypoints[1].zone) or nil,
                })
            end
        elseif entry.kind == "fish_bracket" then
            if not entry.faction or entry.faction == faction then
                local fromS = entry.fromSkill or 1
                local toS = entry.toSkill or 75
                local notes = {}
                if entry.header then
                    table.insert(notes, "|cSLG_WARN_" .. entry.header .. "|r")
                end
                -- 1. Live AH gold value of money-making catches in this bracket
                if entry.catches and #entry.catches > 0 then
                    local parts = {}
                    local catchSrc = nil
                    for _, c in ipairs(entry.catches) do
                        local p, s = self:GetItemPrice(c.itemId)
                        if IsLiveSource(s) then
                            if s == "AH Live" or not IsLiveSource(catchSrc) then catchSrc = s end
                            if s == "AH Live" or not IsLiveSource(liveSource) then liveSource = s end
                        elseif not catchSrc then
                            catchSrc = s
                        end
                        table.insert(parts, string.format("|cSLG_LOOT_%s|r (~%s)", c.name, self:FormatCopper(p)))
                    end
                    table.insert(notes, string.format("|cff44dd66GOLD VALUE (%s):|r %s", catchSrc or "Est.", table.concat(parts, " · ")))
                end
                if entry.cookingNote then
                    table.insert(notes, "|cSLG_OBJ_COOKING:|r " .. entry.cookingNote)
                end
                if entry.gearTip then
                    table.insert(notes, "|cff44ddffPOLE / LURE:|r " .. entry.gearTip)
                end
                if entry.extraNote then
                    table.insert(notes, entry.extraNote)
                end

                -- 2. Auto-pick closest fishing spot (and expose up to 4 clickable Gold + Cooking pins!)
                local spotsList = entry.spots
                if type(spotsList) == "table" and (spotsList.Alliance or spotsList.Horde) then
                    spotsList = spotsList[faction] or spotsList.Alliance or spotsList.Horde
                end
                -- Only offer waters you can catch fish in at your skill (falls back to all if none fit)
                if type(spotsList) == "table" and spotsList[1] then
                    local fit = {}
                    for _, sp in ipairs(spotsList) do
                        if (sp.minSkill or 1) <= math.max(1, curSkill or 1) then table.insert(fit, sp) end
                    end
                    if #fit > 0 then spotsList = fit end
                end
                local bestSpot, altSpots = self:PickClosestLocation(spotsList, faction)
                local stepWaypoints, allPins, selKey = nil, nil, nil
                if bestSpot then
                    local function fishTagPrefix(sp)
                        if sp.tag == "GOLD" then return "|cffffcc4d[GOLD]|r "
                        elseif sp.tag == "G+C" then return "|cff44ddff[G+C]|r "
                        elseif sp.tag == "COOK" then return "|cff44dd66[COOK]|r "
                        end
                        return ""
                    end
                    local function buildFishPin(sp, isDef)
                        local lvlTag, lo, hi
                        if sp.safe then
                            lvlTag = "|cff44dd66Safe|r"
                        else
                            lvlTag, lo, hi = FormatFarmLevelTag(sp, playerLvl)
                        end
                        local namePart = sp.short and (sp.zone .. " (" .. sp.short .. ")") or sp.zone
                        local lbl = fishTagPrefix(sp) .. ((lvlTag and lvlTag ~= "") and (lvlTag .. " ") or "") .. namePart
                        local key = "fish:" .. (sp.zone or "") .. ":" .. (sp.short or "")
                        local tipNote = sp.note or ""
                        if sp.minSkill and sp.minSkill > 1 then
                            tipNote = string.format("Skill %d+ (use lure if lower). %s", sp.minSkill, tipNote)
                        end
                        return {
                            npc = nil,
                            key = key,
                            zone = sp.zone,
                            x = sp.x,
                            y = sp.y,
                            radius = sp.radius or 45,
                            label = lbl,
                            mobMin = lo,
                            mobMax = hi,
                            note = tipNote,
                            isDefault = isDef and true or nil,
                        }
                    end

                    -- Ensure at least 1 GOLD/G+C spot and 1 COOK/G+C spot appear in the 4 clickable pins!
                    local chosen = { bestSpot }
                    local seenK = { [(bestSpot.zone or "") .. ":" .. (bestSpot.short or "")] = true }
                    local hasGold = (bestSpot.tag == "GOLD" or bestSpot.tag == "G+C")
                    local hasCook = (bestSpot.tag == "COOK" or bestSpot.tag == "G+C")
                    for _, sp in ipairs(altSpots or {}) do
                        if #chosen >= 4 then break end
                        local k = (sp.zone or "") .. ":" .. (sp.short or "")
                        if not seenK[k] then
                            if not hasGold and (sp.tag == "GOLD" or sp.tag == "G+C") then
                                table.insert(chosen, sp); seenK[k] = true; hasGold = true
                            elseif not hasCook and (sp.tag == "COOK" or sp.tag == "G+C") then
                                table.insert(chosen, sp); seenK[k] = true; hasCook = true
                            end
                        end
                    end
                    for _, sp in ipairs(altSpots or {}) do
                        if #chosen >= 4 then break end
                        local k = (sp.zone or "") .. ":" .. (sp.short or "")
                        if not seenK[k] then
                            table.insert(chosen, sp); seenK[k] = true
                        end
                    end

                    -- If bestSpot is a pure COOK spot but we have a closer/same-continent GOLD spot when preferGold is set, keep closest active and list the rest!
                    stepWaypoints = { { zone = bestSpot.zone, x = bestSpot.x, y = bestSpot.y, radius = bestSpot.radius or 45 } }
                    allPins = {}
                    for i, sp in ipairs(chosen) do
                        table.insert(allPins, buildFishPin(sp, i == 1))
                    end
                    selKey = allPins[1].key
                    if bestSpot.note then
                        table.insert(notes, string.format("|cSLG_OBJ_NEAREST SPOT:|r %s (%.1f, %.1f) — %s",
                            bestSpot.zone or "", bestSpot.x or 0, bestSpot.y or 0, bestSpot.note))
                    end
                end

                -- 3. Pool route: loop the pools this account has fished in one of the bracket's zones
                local fishZones
                if SLG.FishPools and type(spotsList) == "table" then
                    fishZones = {}
                    local order = {}
                    if SLG.MapData and SLG.MapData.GetPlayerWorldPos then
                        local _, _, _, pMapID = SLG.MapData:GetPlayerWorldPos()
                        for _, sp in ipairs(spotsList) do
                            if sp.zone and pMapID and SLG.MapData:GetMapID(sp.zone) == pMapID then
                                order[#order + 1] = sp.zone
                            end
                        end
                    end
                    if bestSpot and bestSpot.zone then order[#order + 1] = bestSpot.zone end
                    for _, sp in ipairs(spotsList) do
                        if sp.zone then
                            order[#order + 1] = sp.zone
                            fishZones[sp.zone] = true
                        end
                    end
                    local route, routeZone, nPools = SLG.FishPools:BestRouteFor(order)
                    if route then
                        local routePin = {
                            key = "fishroute:" .. routeZone,
                            zone = routeZone,
                            x = route[1].x,
                            y = route[1].y,
                            radius = 25,
                            route = route,
                            label = string.format("|cff44ddff[POOLS]|r %s (%d saved)", routeZone, nPools),
                            note = "Loop the pools you have fished here, nearest first.",
                            isDefault = true,
                        }
                        allPins = allPins or {}
                        for _, p in ipairs(allPins) do p.isDefault = nil end
                        table.insert(allPins, 1, routePin)
                        stepWaypoints = route
                        selKey = routePin.key
                        table.insert(notes, string.format("|cSLG_OBJ_POOL ROUTE:|r %d saved pools in %s. The arrow loops them nearest first.",
                            math.min(nPools, #route), routeZone))
                    else
                        table.insert(notes, "|cSLG_OBJ_POOL ROUTE:|r Mouse over a pool as you fish it (or press |cSLG_WARN_Mark Fishing Pool|r on a controller) and the guide saves its spot for all your characters. Two saved pools in a zone make a looping route.")
                    end
                end

                local actions = {}
                if entry.actions then
                    for _, a in ipairs(entry.actions) do table.insert(actions, a) end
                else
                    table.insert(actions, {
                        type = "skill",
                        prof = def.profName,
                        level = toS,
                        text = string.format("Fish to %s %d", def.profName, toS),
                    })
                end

                table.insert(steps, {
                    notes = notes,
                    waypoints = stepWaypoints,
                    actions = actions,
                    altLocations = allPins,
                    _selectedLocKey = selKey,
                    _fishZones = fishZones,
                })
            end
        end
    end

    def._lastCost = totalEstCost
    def._lastPriceSource = liveSource or "Est."
    def._compiledSkill = curSkill
    def._recipeSig = self:RecipeSignature(def)
    if SLG.MapData and SLG.MapData.GetPlayerWorldPos then
        local _, _, _, pMapID = SLG.MapData:GetPlayerWorldPos()
        def._compiledMapId = pMapID
    end
    return steps
end

function Prof:RegisterDynamicGuide(def)
    def.pack = "professions"
    def.isDynamicProf = true
    def.buildSteps = function(g)
        return Prof:CompileGuide(g)
    end
    table.insert(self.Guides, def)
    SLG:RegisterGuide(def)
end

-- Lightweight O(mats) check: returns true if the current step's "Craft Now from bags" count changed after BAG_UPDATE_DELAYED
function Prof:CheckBagCraftableChanged(guide, stepIdx)
    if not guide or not guide.steps then return false end
    local st = guide.steps[stepIdx]
    if not st or not st.shopMats or #st.shopMats == 0 then return false end
    local canNow = nil
    for _, mat in ipairs(st.shopMats) do
        local have = SLG.GetItemCount(mat.itemId, true) or 0
        local perC = math.max(0.01, mat.perCraft or 1)
        local n = math.floor(have / perC)
        if canNow == nil or n < canNow then canNow = n end
    end
    return (canNow or 0) ~= (st.craftableNow or 0)
end

function Prof:RefreshAll(announce)
    for _, g in ipairs(self.Guides) do
        g._dirty = true
    end
    local Engine = SLG.Engine
    if Engine and Engine.currentGuide and Engine.currentGuide.isDynamicProf then
        local g = Engine.currentGuide
        g.steps = g:buildSteps() or {}
        g._dirty = nil
        Engine.stepIdx = 1
        Engine:Evaluate(true)
        if announce then
            SLG:Print(string.format("Re-priced |cff00ff00%s|r (%s · est. remaining: |cffffff00%s|r).",
                g.name, g._lastPriceSource or "Est.", self:FormatCopper(g._lastCost or 0)))
        end
    elseif announce then
        SLG:Print("Profession AH prices refreshed for all dynamic guides.")
    end
    if SLG.UI and SLG.UI.menu and SLG.UI.menu:IsShown() then
        SLG.UI:RebuildChapterList()
    end
    if SLG.UI and SLG.UI.shopFrame and SLG.UI.shopFrame:IsShown() then
        SLG.UI:RefreshShoppingList()
    end
end

-- ============================================================================
-- Profession Shopping List Aggregator (works for ALL 12 dynamic & static guides)
-- scope = "all" (current skill -> 300) | "next" (current/next skill bracket only)
-- ============================================================================
function Prof:BuildShoppingList(guide, scope)
    scope = (scope == "next") and "next" or "all"
    local out = {
        guide = guide,
        profName = guide and guide.profName or "Profession",
        curSkill = 0,
        maxRank = 300,
        scope = scope,
        ahItems = {},
        vendorItems = {},
        totalNeedCount = 0,
        totalMissingCount = 0,
        ahCost = 0,
        vendorCost = 0,
        totalCost = 0,
        priceSource = "Est.",
        bracketLabel = nil,
    }
    if not guide or guide.pack ~= "professions" then return out end

    -- Ensure dynamic guides are compiled before aggregating
    if guide.isDynamicProf and (guide._dirty or not guide.steps or #guide.steps == 0) and guide.buildSteps then
        guide.steps = guide:buildSteps() or {}
        guide._dirty = nil
    end

    local faction = SLG:GetPlayerFaction()
    local curSkill, maxRank = SLG:GetProfessionSkill(guide.profName)
    out.curSkill = curSkill or 0
    out.maxRank = math.max(maxRank or 0, 300)

    -- Determine bracket cap when scope == "next"
    local targetUntil = nil
    if scope == "next" then
        for _, st in ipairs(guide.steps or {}) do
            if not st.faction or st.faction == faction then
                for _, act in ipairs(st.shopMats or st.actions or {}) do
                    if act.type == "collect" and act.itemId and (not act.untilSkill or out.curSkill < act.untilSkill) then
                        local u = act.untilSkill or 300
                        if not targetUntil or u < targetUntil then
                            targetUntil = u
                        end
                    end
                end
            end
        end
        if targetUntil then
            out.bracketLabel = string.format("%d-%d", math.max(1, out.curSkill), targetUntil)
        end
    end

    local byId = {}
    local order = {}
    local seenLiveSrc = nil
    local produced = {}      -- [itemId] = count produced by earlier remaining steps in this scope
    local producerMeta = {}  -- [itemId] = { rawItemId, rawName, rawPerUnit, rawVendorCost }
    local ownedInterLeft = {} -- [itemId] = remaining owned intermediate items not yet credited

    -- Pre-register intermediate craft conversions (e.g. Tailoring Bolts -> raw cloth) from all guide options
    -- so Shopping List converts Bolt shortfalls into raw cloth even when a bolt-consuming gear recipe wins a bracket!
    for _, entry in ipairs(guide.entries or {}) do
        if entry.kind == "bracket" then
            for _, opt in ipairs(entry.options or {}) do
                if opt.produces and opt.produces.itemId then
                    local pid = tonumber(opt.produces.itemId)
                    local rawMat = opt.mats and opt.mats[1]
                    if pid and rawMat and rawMat.itemId and not producerMeta[pid] then
                        producerMeta[pid] = {
                            itemId = pid,
                            rawItemId = rawMat.itemId,
                            rawName = rawMat.name,
                            rawPerUnit = (rawMat.perCraft or 1) / math.max(0.01, opt.produces.perCraft or 1),
                            rawVendorCost = rawMat.vendorCost,
                        }
                    end
                end
            end
        end
    end

    local function AddItemNeed(id, qty, itemName, isVendor, vendorUnit, vendorNpc, vendorZone, untilS, partLabel)
        local entry = byId[id]
        if not entry then
            local unitPrice, src = self:GetItemPrice(id, isVendor and vendorUnit or nil)
            if IsLiveSource(src) then
                if src == "AH Live" or not seenLiveSrc then seenLiveSrc = src end
            end
            if (not itemName or itemName == "") and SLG.GetItemInfo then
                itemName = SLG.GetItemInfo(id)
            end
            entry = {
                itemId = id,
                name = itemName or ("Item #" .. tostring(id)),
                need = 0,
                have = SLG.GetItemCount(id, true) or 0,
                missing = 0,
                unitPrice = unitPrice or 0,
                src = isVendor and "Vendor" or (src or "Est."),
                isVendor = isVendor and true or false,
                vendorNpc = vendorNpc,
                vendorZone = vendorZone,
                minUntil = untilS or 300,
                breakdown = {},
            }
            byId[id] = entry
            table.insert(order, entry)
        end
        entry.need = entry.need + qty
        if partLabel then
            table.insert(entry.breakdown, { label = partLabel, qty = qty })
        end
        if isVendor then entry.isVendor = true; entry.src = "Vendor" end
        if vendorNpc and not entry.vendorNpc then
            entry.vendorNpc = vendorNpc
            entry.vendorZone = vendorZone
        end
        if untilS and untilS < entry.minUntil then entry.minUntil = untilS end
    end

    for _, st in ipairs(guide.steps or {}) do
        if not st.faction or st.faction == faction then
            local stepActive = false
            for _, act in ipairs(st.shopMats or st.actions or {}) do
                if act.type == "collect" and act.itemId then
                    local untilS = act.untilSkill
                    local stillNeeded = (not untilS) or (out.curSkill < untilS)
                    if stillNeeded and (not targetUntil or not untilS or untilS <= targetUntil) then
                        stepActive = true
                        local id = tonumber(act.itemId)
                        if id then
                            local qty = math.max(1, math.floor((act.count or 1) + 0.5))
                            local vendorUnit = act.vendorCost
                            if (not vendorUnit or vendorUnit <= 0) and self.VendorItems[id] then
                                vendorUnit = self.VendorItems[id]
                            end
                            local isVendor = (act.isVendor == true) or (vendorUnit and vendorUnit > 0)
                            local rangeLbl = (act.fromSkill and untilS)
                                and string.format("%d-%d", act.fromSkill, untilS)
                                or (untilS and ("to " .. tostring(untilS)) or "Step")

                            -- Credit intermediate items (e.g. Tailoring Bolts) produced by earlier steps + already in bags/bank,
                            -- converting any remaining shortfall straight into raw cloth instead of double-buying Bolts!
                            if scope == "all" and (producerMeta[id] or (produced[id] and produced[id] > 0)) then
                                if ownedInterLeft[id] == nil then
                                    ownedInterLeft[id] = SLG.GetItemCount(id, true) or 0
                                end
                                local prodAvail = produced[id] or 0
                                local ownAvail = ownedInterLeft[id] or 0
                                local usedProd = math.min(qty, prodAvail)
                                produced[id] = prodAvail - usedProd
                                local remAfterProd = qty - usedProd
                                local usedOwn = math.min(remAfterProd, ownAvail)
                                ownedInterLeft[id] = ownAvail - usedOwn
                                local shortfall = math.max(0, remAfterProd - usedOwn)
                                local meta = producerMeta[id]
                                if shortfall > 0 and meta and meta.rawItemId then
                                    local extraRaw = math.max(1, math.ceil(shortfall * (meta.rawPerUnit or 1)))
                                    local rawV = meta.rawVendorCost
                                    local interName = act.text or "Bolts"
                                    local creditTxt = (usedOwn > 0)
                                        and string.format("%s (+%d %s after %d owned)", rangeLbl, shortfall, interName, usedOwn)
                                        or string.format("%s (+%d extra %s)", rangeLbl, shortfall, interName)
                                    AddItemNeed(meta.rawItemId, extraRaw, meta.rawName, (rawV and rawV > 0) and true or false, rawV, nil, nil, untilS, creditTxt)
                                elseif shortfall > 0 then
                                    AddItemNeed(id, shortfall, act.text, isVendor, vendorUnit, act.vendorNpc, act.vendorZone, untilS, rangeLbl)
                                end
                            else
                                AddItemNeed(id, qty, act.text, isVendor, vendorUnit, act.vendorNpc, act.vendorZone, untilS, rangeLbl)
                            end
                        end
                    end
                end
            end
            if stepActive and st.produces and st.produces.itemId then
                local pid = tonumber(st.produces.itemId)
                if pid then
                    produced[pid] = (produced[pid] or 0) + (st.produces.count or 0)
                    if st.produces.rawItemId then
                        producerMeta[pid] = st.produces
                    end
                end
            end
        end
    end

    -- Vendor buys on a step (skill books that raise the cap, fishing lures, a better pole).
    -- A book stays listed until its cap is learned (untilMaxRank); a lure until untilSkill.
    -- "next" lists one once you reach its fromSkill.
    for _, st in ipairs(guide.steps or {}) do
        if st.shopBuys and (not st.faction or st.faction == faction) then
            for _, bk in ipairs(st.shopBuys) do
                local id = tonumber(bk.itemId)
                local done = (bk.untilMaxRank and (maxRank or 0) >= bk.untilMaxRank)
                    or (bk.untilSkill and out.curSkill >= bk.untilSkill)
                local inScope = scope == "all" or out.curSkill >= (bk.fromSkill or 0)
                if id and not done and inScope then
                    local lbl = bk.label
                        or (bk.untilMaxRank and ("Book for cap " .. tostring(bk.untilMaxRank)))
                        or (bk.untilSkill and ("to " .. tostring(bk.untilSkill)))
                        or "Buy"
                    AddItemNeed(id, bk.count or 1, bk.name, true, bk.cost, bk.vendorNpc, bk.vendorZone, bk.untilSkill, lbl)
                end
            end
        end
    end

    for _, e in ipairs(order) do
        e.missing = math.max(0, e.need - e.have)
        e.totalCost = e.missing * (e.unitPrice or 0)
        out.totalNeedCount = out.totalNeedCount + 1
        if e.missing > 0 then
            out.totalMissingCount = out.totalMissingCount + 1
        end
        if e.isVendor then
            out.vendorCost = out.vendorCost + e.totalCost
            table.insert(out.vendorItems, e)
        else
            out.ahCost = out.ahCost + e.totalCost
            table.insert(out.ahItems, e)
        end
    end

    out.totalCost = out.ahCost + out.vendorCost
    out.priceSource = seenLiveSrc or (guide._lastPriceSource or "Est.")

    -- If TSM/Auctionator just became ready while the guide steps were still compiled with "Est.", sync the HUD silently!
    if seenLiveSrc and guide.isDynamicProf and (guide._lastPriceSource or "Est.") == "Est." and not self._syncingLivePrice then
        self._syncingLivePrice = true
        guide._lastPriceSource = seenLiveSrc
        if C_Timer and C_Timer.After then
            C_Timer.After(0, function()
                self._syncingLivePrice = nil
                self:RefreshAll(false)
            end)
        else
            self._syncingLivePrice = nil
        end
    end
    return out
end

-- Build a clean copyable shopping string (plain checklist + Auctionator/TSM-friendly AH lines)
function Prof:BuildExportText(list, onlyMissing)
    if not list then return "" end
    local lines = {}
    local title = string.format("== %s Shopping List (%s) ==",
        list.profName or "Profession",
        list.scope == "next" and ("Next: " .. (list.bracketLabel or "Current")) or (tostring(list.curSkill or 0) .. " -> 300"))
    table.insert(lines, title)

    local function appendSection(heading, items)
        local sec = {}
        for _, it in ipairs(items or {}) do
            local qty = onlyMissing and it.missing or it.need
            if qty > 0 then
                table.insert(sec, string.format("%dx %s", qty, it.name))
            end
        end
        if #sec > 0 then
            table.insert(lines, "")
            table.insert(lines, heading)
            for _, l in ipairs(sec) do table.insert(lines, l) end
        end
    end

    appendSection("[Auction House]", list.ahItems)
    appendSection("[Vendor / Recipes]", list.vendorItems)

    if list.totalCost and list.totalCost > 0 then
        table.insert(lines, "")
        table.insert(lines, string.format("Est. remaining cost: %s (%s)", self:FormatCopper(list.totalCost), list.priceSource or "Est."))
    end
    return table.concat(lines, "\n")
end
