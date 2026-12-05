-- ============================================================================
-- Sharpie's Leveling Guide — Guides\Professions_Crafting_Casters.lua
-- WoW Forever 1-300 Live AH-Smart Routes: Tailoring, Enchanting, Alchemy.
-- Copyright (c) 2026 SuperSharpie. All Rights Reserved.
-- ============================================================================

local _, SLG = ...

-- ============================================================================
-- 1. Tailoring (1-300 · Live AH-Smart — Bolts + Disenchant Synergy!)
-- ============================================================================
SLG.Professions:RegisterDynamicGuide({
    id = "prof_tailoring",
    name = "Tailoring (1-300 · Live AH-Smart)",
    profName = "Tailoring",
    group = "WoW Forever Professions",
    subgroup = "Primary Crafting (1-300)",
    minLevel = 1, maxLevel = 60,
    entries = {
        { kind = "step", faction = "Alliance",
          locs = {
              { npc = "Georgio Bolero", zone = "Stormwind City", x = 53.1, y = 81.3 },
              { npc = "Jormund Stonebrow", zone = "Ironforge", x = 43.1, y = 29.4 },
          },
          step = {
            target = "Georgio Bolero",
            trainGoal = "Learn |cSLG_WARN_Apprentice Tailoring|r.",
            notes = { "Talk to |cSLG_NPC_Georgio Bolero|r in Stormwind Mage Quarter (or |cSLG_NPC_Jormund Stonebrow|r in Ironforge 43.1, 29.4) to learn |cSLG_WARN_Apprentice Tailoring|r.", "TIP: Save every Bolt you craft — they feed the next bracket! If paired with Enchanting, disenchant green Tailoring armor for free Dust & Essences." },
            waypoints = { { zone = "Stormwind City", x = 53.1, y = 81.3 } },
            actions = { { type = "skill", prof = "Tailoring", maxRank = 75, text = "Learn Apprentice Tailoring" } },
        } },
        { kind = "step", faction = "Horde",
          locs = {
              { npc = "Magar", zone = "Orgrimmar", x = 63.6, y = 49.9 },
              { npc = "Josef Gregorian", zone = "Undercity", x = 70.8, y = 30.7 },
          },
          step = {
            target = "Magar",
            trainGoal = "Learn |cSLG_WARN_Apprentice Tailoring|r.",
            notes = { "Talk to |cSLG_NPC_Magar|r in Orgrimmar The Drag (or |cSLG_NPC_Josef Gregorian|r in Undercity 70.8, 30.7) to learn |cSLG_WARN_Apprentice Tailoring|r.", "TIP: Save every Bolt you craft — they feed the next bracket! If paired with Enchanting, disenchant green Tailoring armor for free Dust & Essences." },
            waypoints = { { zone = "Orgrimmar", x = 63.6, y = 49.9 } },
            actions = { { type = "skill", prof = "Tailoring", maxRank = 75, text = "Learn Apprentice Tailoring" } },
        } },

        { kind = "bracket", fromSkill = 1, toSkill = 45, charLvl = { 1, 12 },
          headerNote = "|cSLG_WARN_1-45 (LINEN BOLTS OR GEAR FROM BOLTS):|r",
          milestone = "Linen Bag (6-slot, Skill 45) & Heavy Linen Gloves (Skill 35) — turn looted Linen into Bolts, or craft gear directly if you already have Linen Bolts!",
          recipes = {
              { kind = "drop", name = "Pattern: Red Linen Bag", skill = 40, itemId = 4292, source = "World Drop L5-15", note = "6-slot bag" },
          },
          farm = {
              Alliance = {
                  { zone = "Westfall", x = 44.0, y = 68.5, radius = 50, short = "Defias", note = "Moonbrook / Gold Coast Defias (L11-16 melee) — fast Linen + raw silver!" },
                  { zone = "Loch Modan", x = 36.5, y = 19.5, radius = 50, short = "Troggs/Kobolds", note = "Stonesplinter Troggs & Kobolds (L11-16) — fast Linen Cloth!" },
                  { zone = "Darkshore", x = 41.0, y = 58.0, radius = 50, short = "Grells/Satyr", note = "Darkshore Greymist & Blackwood humanoids (L11-16, Kalimdor)!" },
                  { zone = "Elwynn Forest", x = 74.9, y = 52.1, radius = 50, short = "Defias", note = "Eastvale / Brackwell Defias (L8-12) — super easy starter Linen!" },
              },
              Horde = {
                  { zone = "The Barrens", x = 57.0, y = 24.5, radius = 50, short = "Quilboars", note = "Razormane Quilboars (L11-16 melee) — fast Linen + silver!" },
                  { zone = "Silverpine Forest", x = 61.0, y = 62.0, radius = 50, short = "Dalaran", note = "Ambermill / Dalaran humanoids (L12-16, EK)!" },
                  { zone = "Durotar", x = 44.2, y = 39.2, radius = 50, short = "Razormane", note = "Razormane / Skull Rock (L8-12) — easy starter Linen!" },
              },
          },
          options = {
              { name = "Bolt of Linen Cloth", crafts = 55, tip = "Turn raw Linen Cloth into Bolts and save them for 45-75!",
                produces = { itemId = 2996, perCraft = 1 },
                mats = { { itemId = 2589, name = "Linen Cloth", perCraft = 2 } } },
              { name = "Linen Cloak (15) -> Brown Linen Robe (30) -> Heavy Linen Gloves (35)", crafts = 38, tip = "Uses Bolts of Linen Cloth ALREADY in your bags — no extra Linen needed! Equip or vendor/disenchant extras.",
                mats = {
                    { itemId = 2996, name = "Bolt of Linen Cloth", perCraft = 2 },
                    { itemId = 2320, name = "Coarse Thread", perCraft = 1, vendorCost = 10 },
                } },
          } },

        { kind = "step", faction = "Alliance",
          locs = {
              { npc = "Georgio Bolero", zone = "Stormwind City", x = 53.1, y = 81.3 },
              { npc = "Jormund Stonebrow", zone = "Ironforge", x = 43.1, y = 29.4 },
          },
          step = {
            target = "Georgio Bolero",
            trainGoal = "Train |cSLG_WARN_Journeyman Tailoring (cap 150)|r.",
            notes = { "Train |cSLG_WARN_Journeyman Tailoring (cap 150)|r at 50 + Heavy Linen Gloves / Linen Belt with |cSLG_NPC_Georgio Bolero|r (or Ironforge trainer)." },
            waypoints = { { zone = "Stormwind City", x = 53.1, y = 81.3 } },
            actions = { { type = "skill", prof = "Tailoring", maxRank = 150, text = "Train Journeyman Tailoring" } },
        } },
        { kind = "step", faction = "Horde",
          locs = {
              { npc = "Magar", zone = "Orgrimmar", x = 63.6, y = 49.9 },
              { npc = "Josef Gregorian", zone = "Undercity", x = 70.8, y = 30.7 },
          },
          step = {
            target = "Magar",
            trainGoal = "Train |cSLG_WARN_Journeyman Tailoring (cap 150)|r.",
            notes = { "Train |cSLG_WARN_Journeyman Tailoring (cap 150)|r at 50 + Heavy Linen Gloves / Linen Belt with |cSLG_NPC_Magar|r (or Undercity trainer)." },
            waypoints = { { zone = "Orgrimmar", x = 63.6, y = 49.9 } },
            actions = { { type = "skill", prof = "Tailoring", maxRank = 150, text = "Train Journeyman Tailoring" } },
        } },

        { kind = "bracket", fromSkill = 45, toSkill = 75, charLvl = { 10, 16 },
          headerNote = "|cSLG_WARN_45-75 (LINEN CRAFTS):|r",
          milestone = "Linen Bags (6-slot, Skill 45) for extra bag space & Heavy Linen Gloves / Linen Belt (disenchant extras if Enchanting!).",
          recipes = {
              { kind = "vendor", faction = "Alliance", name = "Pattern: Blue Linen Robe", skill = 70, itemId = 6270, npc = "Rann Flamespinner", zone = "Loch Modan", x = 36.0, y = 46.0, limited = true },
              { kind = "vendor", faction = "Horde",    name = "Pattern: Blue Linen Robe", skill = 70, itemId = 6270, npc = "Borya", zone = "Orgrimmar", x = 63.0, y = 51.2, limited = true },
              { kind = "drop", name = "Pattern: Barbaric Linen Vest", skill = 70, itemId = 5771, source = "World Drop L10-20", note = "easy 70-85 craft" },
          },
          options = {
              { name = "Linen Belt / Heavy Linen Gloves", crafts = 35, tip = "Disenchant green crafts if you have Enchanting!",
                mats = {
                    { itemId = 2996, name = "Bolt of Linen Cloth", perCraft = 2 },
                    { itemId = 2320, name = "Coarse Thread", perCraft = 1, vendorCost = 10 },
                } },
              { name = "Linen Bag (6-slot)", crafts = 35, tip = "Sells well or handy for bank alts!",
                mats = {
                    { itemId = 2996, name = "Bolt of Linen Cloth", perCraft = 3 },
                    { itemId = 2320, name = "Coarse Thread", perCraft = 3, vendorCost = 10 },
                } },
          } },

        { kind = "bracket", fromSkill = 75, toSkill = 105, charLvl = { 16, 23 },
          headerNote = "|cSLG_WARN_75-105 (WOOL BOLTS OR GEAR FROM BOLTS!):|r",
          milestone = "Pearl-clasped Cloak (Skill 90) & Green Woolen Vest (85) right now, then Double-stitched Woolen Shoulders at 110 (L17: +4 Sta, +4 SP) & Spidersilk Boots at 125!",
          recipes = {
              { kind = "vendor", faction = "Alliance", name = "Pattern: Blue Overalls", skill = 100, itemId = 6274, npc = "Sheri Zipstitch", zone = "Duskwood", x = 75.7, y = 45.5, limited = true },
              { kind = "vendor", faction = "Horde",    name = "Pattern: Blue Overalls", skill = 100, itemId = 6274, npc = "Werg Thickblade", zone = "Tirisfal Glades", x = 83.2, y = 69.7, limited = true },
              { kind = "drop", name = "Pattern: Red Woolen Boots", skill = 95, itemId = 4345, source = "World Drop L15-25", note = "+2 Sta/+2 Spi" },
              { kind = "drop", name = "Pattern: Heavy Woolen Cloak", skill = 100, itemId = 4346, source = "World Drop L15-25" },
          },
          farm = {
              Alliance = {
                  { zone = "Wetlands", x = 61.6, y = 73.0, radius = 55, short = "Mosshide Gnolls", note = "Mosshide Gnolls (L20-22 melee) — great XP + Wool Cloth + silver!" },
                  { zone = "Redridge Mountains", x = 27.4, y = 82.8, radius = 55, short = "Redridge Gnolls", note = "Redridge Gnolls (L16-20 pure melee) — easiest low-gear Wool farm!" },
                  { zone = "Westfall", x = 42.0, y = 72.0, radius = 50, short = "Deadmines Defias", note = "Deadmines tunnel Defias (L16-19) — fast respawns, zero threat!" },
                  { zone = "Duskwood", x = 22.0, y = 70.7, radius = 55, short = "Defias/Worgen", note = "Defias Night Runners & Nightbane Worgen (L20-23)!" },
                  { zone = "Ashenvale", x = 31.0, y = 31.0, radius = 55, short = "Thistlefur", note = "Thistlefur Furbolgs (L19-22, Kalimdor) — steady Wool drops!" },
              },
              Horde = {
                  { zone = "The Barrens", x = 44.5, y = 80.5, radius = 55, short = "Bristlebacks", note = "Southern Barrens Bristleback Quilboars (L18-22 melee) — fast Wool!" },
                  { zone = "Hillsbrad Foothills", x = 36.0, y = 38.0, radius = 55, short = "Farmers/Syndicate", note = "Hillsbrad Farmers & Syndicate (L20-24, EK) — fast Wool + silver!" },
                  { zone = "Stonetalon Mountains", x = 64.0, y = 56.0, radius = 55, short = "Venture Co.", note = "Windshear Crag Venture Co. (L19-23, Kalimdor)!" },
                  { zone = "Silverpine Forest", x = 47.0, y = 72.0, radius = 50, short = "Pyrewood", note = "Pyrewood Village humanoids (L18-22)!" },
              },
          },
          options = {
              { name = "Bolt of Woolen Cloth", crafts = 45, tip = "Turn raw Wool Cloth into Bolts (or craft Woolen Cape / Green Woolen Vest / Pearl-clasped Cloak directly if you already have Wool Bolts!).",
                produces = { itemId = 2997, perCraft = 1 },
                mats = { { itemId = 2592, name = "Wool Cloth", perCraft = 3 } } },
              { name = "Woolen Cape (75) -> Green Woolen Vest (85) / Heavy Woolen Cloak", crafts = 26, tip = "Uses the Bolts of Woolen Cloth ALREADY in your bags — zero extra Wool Cloth! Craft 1x Pearl-clasped Cloak (90) if it's an upgrade, and vendor/disenchant extra capes & vests for silver back!",
                mats = {
                    { itemId = 2997, name = "Bolt of Woolen Cloth", perCraft = 2 },
                    { itemId = 2321, name = "Fine Thread", perCraft = 2, vendorCost = 100 },
                } },
          } },

        { kind = "bracket", fromSkill = 105, toSkill = 125, charLvl = { 18, 24 },
          headerNote = "|cSLG_WARN_105-125 (WOOL CRAFTS — CASTER GEAR UPGRADES!):|r",
          milestone = "EQUIP 1x Double-stitched Woolen Shoulders (Skill 110, L17: +4 Sta, +4 SP) & Spidersilk Boots (125, L20: +4 Int, +4 Sta, +7 Spi) — or Woolen Bags (8-slot) for bag space!",
          recipes = {
              { kind = "vendor", faction = "Alliance", name = "Pattern: Greater Adept's Robe", skill = 115, itemId = 6275, npc = "Micha Yance", zone = "Hillsbrad Foothills", x = 49.0, y = 55.1, limited = true, note = "+4 Int/+4 Spi" },
              { kind = "vendor", faction = "Horde",    name = "Pattern: Greater Adept's Robe", skill = 115, itemId = 6275, npc = "Borya", zone = "Orgrimmar", x = 63.0, y = 51.2, limited = true, note = "+4 Int/+4 Spi" },
              { kind = "vendor", name = "Pattern: Stylish Blue Shirt", skill = 120, itemId = 6390, npc = "Narkk", zone = "Stranglethorn Vale", x = 28.2, y = 74.4, limited = true },
              { kind = "drop", name = "Pattern: Spidersilk Boots", skill = 125, itemId = 4349, source = "World Drop / AH Watch", note = "BiS L20 caster boots!" },
              { kind = "drop", name = "Pattern: Phoenix Gloves / Pants", skill = 125, itemId = 4348, source = "World Drop L18-28", note = "+9 Fire SP" },
          },
          options = {
              { name = "Double-stitched Woolen Shoulders (110) / Gray Woolen Shirt", crafts = 24, tip = "EQUIP 1x Double-stitched Woolen Shoulders (Skill 110, L17: +4 Sta, +4 SP — fills empty Shoulders!) & optional Spidersilk Boots (Skill 125, L20: +4 Int, +4 Sta, +7 Spi)! Disenchant extras for Strange Dust & Essences.",
                mats = {
                    { itemId = 2997, name = "Bolt of Woolen Cloth", perCraft = 3 },
                    { itemId = 2321, name = "Fine Thread", perCraft = 2, vendorCost = 100 },
                } },
              { name = "Woolen Bag (8-slot)", crafts = 24,
                mats = {
                    { itemId = 2997, name = "Bolt of Woolen Cloth", perCraft = 3 },
                    { itemId = 2321, name = "Fine Thread", perCraft = 1, vendorCost = 100 },
                } },
          } },

        { kind = "step", faction = "Alliance",
          locs = {
              { npc = "Georgio Bolero", zone = "Stormwind City", x = 53.1, y = 81.3 },
              { npc = "Jormund Stonebrow", zone = "Ironforge", x = 43.1, y = 29.4 },
          },
          step = {
            target = "Georgio Bolero",
            trainGoal = "Train |cSLG_WARN_Expert Tailoring (cap 225)|r + |cSLG_OBJ_Bolt of Silk Cloth|r.",
            notes = { "Train |cSLG_WARN_Expert Tailoring (cap 225)|r + |cSLG_OBJ_Bolt of Silk Cloth|r with |cSLG_NPC_Georgio Bolero|r (Stormwind) or |cSLG_NPC_Jormund Stonebrow|r (Ironforge)." },
            waypoints = { { zone = "Stormwind City", x = 53.1, y = 81.3 } },
            actions = { { type = "skill", prof = "Tailoring", maxRank = 225, text = "Train Expert Tailoring" } },
        } },
        { kind = "step", faction = "Horde",
          locs = {
              { npc = "Josef Gregorian", zone = "Undercity", x = 70.8, y = 30.7 },
              { npc = "Magar", zone = "Orgrimmar", x = 63.6, y = 49.9 },
          },
          step = {
            target = "Josef Gregorian",
            trainGoal = "Train |cSLG_WARN_Expert Tailoring (cap 225)|r + |cSLG_OBJ_Bolt of Silk Cloth|r.",
            notes = { "Train |cSLG_WARN_Expert Tailoring (cap 225)|r + |cSLG_OBJ_Bolt of Silk Cloth|r with |cSLG_NPC_Josef Gregorian|r (Undercity) or |cSLG_NPC_Magar|r (Orgrimmar)." },
            waypoints = { { zone = "Undercity", x = 70.8, y = 30.7 } },
            actions = { { type = "skill", prof = "Tailoring", maxRank = 225, text = "Train Expert Tailoring" } },
        } },

        { kind = "bracket", fromSkill = 125, toSkill = 145, charLvl = { 23, 30 },
          headerNote = "|cSLG_WARN_125-145 (SILK BOLTS OR GEAR FROM BOLTS!):|r",
          milestone = "Azure Silk Pants (140, L23: +6 Int, +10 Frost SP), Azure Silk Hood (145, L24: +8 Int), & Azure Silk Vest (150, L25: +9 Int, +7 Frost SP) = +345 Mana & +17 Frost SP!",
          recipes = {
              { kind = "vendor", faction = "Alliance", name = "Pattern: Azure Silk Cloak", skill = 175, itemId = 7088, npc = "Neal Allen", zone = "Wetlands", x = 10.7, y = 56.8, limited = true, note = "grab right in Menethil!" },
              { kind = "vendor", faction = "Horde",    name = "Pattern: Azure Silk Cloak", skill = 175, itemId = 7088, npc = "Jun'ha", zone = "Arathi Highlands", x = 72.7, y = 36.5, limited = true },
              { kind = "drop", name = "Pattern: Gloves of Meditation", skill = 140, itemId = 4351, source = "World Drop L22-32", note = "+7 Spi" },
          },
          farm = {
              Alliance = {
                  { zone = "Wetlands", x = 47.5, y = 46.5, radius = 55, short = "Dragonmaw Orcs", note = "Dragonmaw Orcs (L22-26 melee) — drops Wool + Silk + silver!" },
                  { zone = "Duskwood", x = 18.0, y = 42.0, radius = 55, short = "Raven Hill", note = "Raven Hill Undead & Worgen (L24-29) — steady Silk + XP!" },
                  { zone = "Arathi Highlands", x = 26.0, y = 62.0, radius = 55, short = "Stromgarde", note = "Stromgarde Syndicate (L31-36) — dense humanoid Silk farm (SM at L32+!)!" },
                  { zone = "Stranglethorn Vale", x = 35.0, y = 24.0, radius = 55, short = "Kurzen/Trolls", note = "Kurzen Rebels & Bloodscalp Trolls (L30-35) — fast Silk!" },
                  { zone = "Thousand Needles", x = 32.0, y = 36.0, radius = 55, short = "Grimtotem", note = "Grimtotem & Galak Centaur (L25-30, Kalimdor)!" },
              },
              Horde = {
                  { zone = "Hillsbrad Foothills", x = 78.7, y = 43.5, radius = 55, short = "Durnholde", note = "Durnholde Keep Syndicate (L24-28 melee) — fast Silk!" },
                  { zone = "Thousand Needles", x = 32.0, y = 36.0, radius = 55, short = "Galak Centaur", note = "Galak Centaur camps (L25-30, Kalimdor)!" },
                  { zone = "Arathi Highlands", x = 26.0, y = 62.0, radius = 55, short = "Stromgarde", note = "Stromgarde Syndicate (L31-36) — dense Silk (SM Library/Armory at L32+!)!" },
                  { zone = "Desolace", x = 71.0, y = 75.1, radius = 55, short = "Centaur", note = "Magram / Gelkis Centaur (L32-36, Kalimdor)!" },
                  { zone = "Stranglethorn Vale", x = 35.0, y = 24.0, radius = 55, short = "Bloodscalp", note = "Bloodscalp Trolls (L30-35) — great Silk drops!" },
              },
          },
          options = {
              { name = "Bolt of Silk Cloth", crafts = 35, tip = "Turn raw Silk Cloth into Bolts (or craft Azure Silk Pants / Reinforced Woolen Shoulders directly if you already have Bolts!).",
                produces = { itemId = 4305, perCraft = 1 },
                mats = { { itemId = 4306, name = "Silk Cloth", perCraft = 4 } } },
              { name = "Reinforced Woolen Shoulders (120) -> Azure Silk Pants (140)", crafts = 24, tip = "Uses Bolts of Silk Cloth ALREADY in your bags! Equip 1x Azure Silk Pants at 140 (+6 Int, +10 Frost SP)!",
                mats = {
                    { itemId = 4305, name = "Bolt of Silk Cloth", perCraft = 3 },
                    { itemId = 2321, name = "Fine Thread", perCraft = 2, vendorCost = 100 },
                } },
          } },

        { kind = "bracket", fromSkill = 145, toSkill = 185, charLvl = { 25, 35 },
          headerNote = "|cSLG_WARN_145-185 (SILK CRAFTS — MASSIVE FROST MAGE AZURE SILK SET + 150 LEGACY!):|r",
          milestone = "EQUIP Azure Silk Pants (140, +10 Frost SP), Azure Silk Hood (145, +8 Int) & Azure Silk Vest (150, +9 Int, +7 Frost SP) — all straight from the trainer!",
          recipes = {
              { kind = "vendor", faction = "Alliance", name = "Pattern: Enchanter's Cowl", skill = 165, itemId = 14630, npc = "Dalria", zone = "Ashenvale", x = 35.1, y = 52.1, limited = true, note = "+8 Int/+9 Spi" },
              { kind = "vendor", faction = "Horde",    name = "Pattern: Enchanter's Cowl", skill = 165, itemId = 14630, npc = "Millie Gregorian", zone = "Undercity", x = 70.6, y = 30.1, limited = true, note = "+8 Int/+9 Spi" },
              { kind = "vendor", name = "Pattern: Crimson Silk Shoulders", skill = 190, itemId = 7087, npc = "Narkk", zone = "Stranglethorn Vale", x = 28.2, y = 74.4, limited = true },
              { kind = "drop", name = "Pattern: Robe of Power", skill = 190, itemId = 7092, source = "World Drop / AH Watch", note = "+14 SP L33 chest!" },
          },
          options = {
              { name = "Azure Silk Hood -> Silk Headband -> Formal White Shirt", crafts = 45, tip = "CASTER GEAR SPIKE (ALL TRAINER!): Craft & EQUIP 1x Azure Silk Pants (140, L23: +6 Int, +10 Frost SP), Azure Silk Hood (145, L24: +8 Int — fills empty Head!), and Azure Silk Vest (150, L25: +9 Int, +7 Frost SP) = +345 Mana & +17 Frost SP! Disenchant extra Hoods/Headbands for Soul Dust.",
                mats = {
                    { itemId = 4305, name = "Bolt of Silk Cloth", perCraft = 3 },
                    { itemId = 2321, name = "Fine Thread", perCraft = 2, vendorCost = 100 },
                } },
              { name = "Small Silk Pack (10-slot)", crafts = 45,
                mats = {
                    { itemId = 4305, name = "Bolt of Silk Cloth", perCraft = 3 },
                    { itemId = 4234, name = "Heavy Leather", perCraft = 2 },
                    { itemId = 2321, name = "Fine Thread", perCraft = 3, vendorCost = 100 },
                } },
          } },

        { kind = "bracket", fromSkill = 185, toSkill = 205, charLvl = { 35, 42 },
          headerNote = "|cSLG_WARN_185-205 (MAGEWEAVE BOLTS OR SILK GEAR!):|r",
          milestone = "Dreamweave Gloves (225, L40: +4 Int, +18 SP), Dreamweave Vest (225, L40: +9 Int, +18 SP) & Dreamweave Circlet (250, L45: +12 Int, +21 SP)!",
          recipes = {
              { kind = "vendor", name = "Pattern: Crimson Silk Robe", skill = 215, itemId = 7084, npc = "Narkk", zone = "Stranglethorn Vale", x = 28.2, y = 74.4, limited = true },
              { kind = "drop", name = "Pattern: Red Mageweave Vest / Pants", skill = 215, itemId = 10301, source = "World Drop L38-48", note = "great skill-up + DE!" },
          },
          farm = {
              { zone = "Tanaris", x = 62.5, y = 34.5, radius = 60, short = "Wastewanders", note = "Wastewander Bandits (L40-44 melee) — fast Mageweave + gold (or Zul'Farrak AoE!)!" },
              { zone = "Badlands", x = 42.0, y = 26.0, radius = 55, short = "Shadowforge", note = "Angor Fortress Shadowforge Dwarves (L38-42, EK) — dense Mageweave!" },
              { zone = "Feralas", x = 72.0, y = 56.0, radius = 55, short = "Woodpaw Gnolls", note = "Woodpaw Gnolls (L41-45, Kalimdor) — pure melee Mageweave!" },
              { zone = "The Hinterlands", x = 62.0, y = 65.0, radius = 55, short = "Witherbark Trolls", note = "Witherbark / Vilebranch Trolls (L43-48, EK)!" },
              { zone = "Swamp of Sorrows", x = 48.0, y = 38.0, radius = 55, short = "Lost Ones", note = "Lost One camps (L38-42, EK) — steady Mageweave!" },
          },
          options = {
              { name = "Bolt of Mageweave", crafts = 30, tip = "Turn raw Mageweave into Bolts (or craft Crimson Silk Vest/Pantaloons if you still have leftover Silk Bolts!).",
                produces = { itemId = 4339, perCraft = 1 },
                mats = { { itemId = 4338, name = "Mageweave Cloth", perCraft = 5 } } },
              { name = "Crimson Silk Vest (185) -> Crimson Silk Pantaloons (195)", crafts = 24, tip = "Uses leftover Bolts of Silk Cloth ALREADY in your bags — no Mageweave needed yet!",
                mats = {
                    { itemId = 4305, name = "Bolt of Silk Cloth", perCraft = 4 },
                    { itemId = 2321, name = "Fine Thread", perCraft = 2, vendorCost = 100 },
                } },
          } },

        { kind = "step", faction = "Alliance", step = {
            target = "Timothy Worthington",
            notes = { "|cSLG_WARN_ARTISAN TAILORING (L35+):|r Travel to Theramore Isle, Dustwallow Marsh and train |cSLG_WARN_Artisan Tailoring (cap 300)|r from |cSLG_NPC_Timothy Worthington|r!" },
            waypoints = { { zone = "Dustwallow Marsh", x = 66.2, y = 51.8 } },
            actions = { { type = "skill", prof = "Tailoring", maxRank = 300, text = "Train Artisan Tailoring (cap 300)" } },
        } },
        { kind = "step", faction = "Horde", step = {
            target = "Daryl Stack",
            notes = { "|cSLG_WARN_ARTISAN TAILORING (L35+):|r Travel to Tarren Mill, Hillsbrad Foothills and train |cSLG_WARN_Artisan Tailoring (cap 300)|r from |cSLG_NPC_Daryl Stack|r!" },
            waypoints = { { zone = "Hillsbrad Foothills", x = 63.8, y = 20.8 } },
            actions = { { type = "skill", prof = "Tailoring", maxRank = 300, text = "Train Artisan Tailoring (cap 300)" } },
        } },

        { kind = "bracket", fromSkill = 205, toSkill = 250, charLvl = { 38, 48 },
          headerNote = "|cSLG_WARN_205-250 (MAGEWEAVE CRAFTS — DREAMWEAVE L40-45 BiS!):|r",
          milestone = "EQUIP Dreamweave Gloves (225, +18 SP), Dreamweave Vest (225, +18 SP) & Dreamweave Circlet (250, +21 SP) — massive L40-45 caster power spike!",
          recipes = {
              { kind = "vendor", faction = "Alliance", name = "Pattern: Tuxedo Jacket / Pants", skill = 245, itemId = 10326, npc = "Outfitter Eric", zone = "Ironforge", x = 43.2, y = 29.3, limited = true },
              { kind = "vendor", faction = "Horde",    name = "Pattern: Tuxedo Jacket / Pants", skill = 245, itemId = 10326, npc = "Millie Gregorian", zone = "Undercity", x = 70.6, y = 30.1, limited = true },
              { kind = "drop", name = "Pattern: Cindercloth Robe / Boots", skill = 245, itemId = 14466, source = "Searing Gorge / BRD Drops", note = "+27 Fire SP" },
          },
          options = {
              { name = "Crimson Silk Vest -> Black Mageweave Leggings -> Gloves/Headband", crafts = 52, tip = "CASTER GEAR SPIKE: Craft & EQUIP Dreamweave Gloves (225, L40: +4 Int, +18 SP), Dreamweave Vest (225, L40: +9 Int, +14 Spi, +18 SP) & Dreamweave Circlet (250, L45: +12 Int, +21 SP)! Disenchant Black Mageweave extras for Vision Dust.",
                mats = {
                    { itemId = 4339, name = "Bolt of Mageweave", perCraft = 3 },
                    { itemId = 4291, name = "Silken Thread", perCraft = 3, vendorCost = 500 },
                } },
              { name = "Mageweave Bag (12-slot)", crafts = 52, tip = "Easy to sell back on AH to recoup cost!",
                mats = {
                    { itemId = 4339, name = "Bolt of Mageweave", perCraft = 4 },
                    { itemId = 4291, name = "Silken Thread", perCraft = 2, vendorCost = 500 },
                } },
          } },

        { kind = "bracket", fromSkill = 250, toSkill = 265, charLvl = { 48, 55 },
          headerNote = "|cSLG_WARN_250-265 (RUNECLOTH BOLTS OR RUNECLOTH BELT!):|r",
          milestone = "Runecloth Bags (14-slot, Skill 260) & Robe of the Archmage / Felcloth pre-BiS at 300!",
          farm = {
              { zone = "Western Plaguelands", x = 50.5, y = 78.5, radius = 60, short = "Sorrow Hill", note = "Sorrow Hill Undead / Scarlet Crusade (L51-56, EK) — fast Runecloth + gold!" },
              { zone = "Azshara", x = 54.0, y = 28.0, radius = 55, short = "Blood Elves", note = "Legash / Blood Elf camps (L52-55, Kalimdor) — great Runecloth!" },
              { zone = "Winterspring", x = 64.0, y = 40.0, radius = 55, short = "Winterfall", note = "Winterfall Furbolgs (L55-59, Kalimdor) — Runecloth + Firewater!" },
              { zone = "Eastern Plaguelands", x = 75.1, y = 71.5, radius = 55, short = "Tyr's Hand", note = "Tyr's Hand / Corin's Crossing (L55-60, EK)!" },
              { zone = "Felwood", x = 40.0, y = 56.0, radius = 55, short = "Jadefire Satyrs", note = "Jadefire Satyrs (L50-55, Kalimdor) — Runecloth + Felcloth!" },
          },
          options = {
              { name = "Bolt of Runecloth", crafts = 30, tip = "Turn raw Runecloth into Bolts (or craft Runecloth Belt directly if you already have Runecloth Bolts!).",
                produces = { itemId = 14048, perCraft = 1 },
                mats = { { itemId = 14047, name = "Runecloth", perCraft = 5 } } },
              { name = "Runecloth Belt (255)", crafts = 18, tip = "Uses Bolts of Runecloth ALREADY in your bags — disenchant extras for Illusion Dust!",
                mats = {
                    { itemId = 14048, name = "Bolt of Runecloth", perCraft = 3 },
                    { itemId = 14341, name = "Rune Thread", perCraft = 1, vendorCost = 5000 },
                } },
          } },

        { kind = "bracket", fromSkill = 265, toSkill = 300, charLvl = { 52, 60 },
          headerNote = "|cSLG_WARN_265-300 (FINAL PUSH — PATTERN: RUNECLOTH BAG/GLOVES AT QIA IN EVERLOOK!):|r",
          milestone = "Runecloth Bag (14-slot), Felcloth Gloves (+33 Shadow SP), & Robe of the Archmage (Mage pre-BiS!)",
          recipes = {
              { kind = "vendor", name = "Pattern: Runecloth Bag & Gloves", skill = 260, itemId = 14468, npc = "Qia", zone = "Winterspring", x = 61.2, y = 37.2, limited = true },
              { kind = "vendor", name = "Pattern: Mooncloth", skill = 250, itemId = 14526, npc = "Qia", zone = "Winterspring", x = 61.2, y = 37.2, note = "4-day gold cooldown!" },
              { kind = "drop", name = "Pattern: Robe of the Archmage", skill = 300, itemId = 14512, source = "Firebrand Pyromancer (LBRS)", note = "Mage pre-BiS!" },
              { kind = "drop", name = "Pattern: Mooncloth Bag", skill = 300, itemId = 14510, source = "World Drop L55-60", note = "16-slot bag!" },
          },
          options = {
              { name = "Runecloth Belt -> Runecloth Gloves -> Runecloth Headband", crafts = 42, tip = "Belt (265-275), Gloves (275-285, Pattern at Qia in Everlook 61.2, 37.2), Headband (285-300). Disenchant extras for Illusion Dust!",
                vendor = { npc = "Qia", zone = "Winterspring", x = 61.2, y = 37.2, note = "Pattern: Runecloth Bag & Gloves (limited supply)" },
                mats = {
                    { itemId = 14048, name = "Bolt of Runecloth", perCraft = 4 },
                    { itemId = 14341, name = "Rune Thread", perCraft = 1, vendorCost = 5000 },
                } },
              { name = "Runecloth Bag (14-slot)", crafts = 42, tip = "Requires Rugged Leather — sells well on AH!",
                mats = {
                    { itemId = 14048, name = "Bolt of Runecloth", perCraft = 5 },
                    { itemId = 8170,  name = "Rugged Leather", perCraft = 2 },
                    { itemId = 14341, name = "Rune Thread", perCraft = 1, vendorCost = 5000 },
                } },
          } },
    },
})

-- ============================================================================
-- 2. Enchanting (1-300 · Live AH-Smart — Auto-Avoids Overpriced Essences!)
-- ============================================================================
SLG.Professions:RegisterDynamicGuide({
    id = "prof_enchanting",
    name = "Enchanting (1-300 · Live AH-Smart)",
    profName = "Enchanting",
    group = "WoW Forever Professions",
    subgroup = "Primary Crafting (1-300)",
    minLevel = 1, maxLevel = 60,
    entries = {
        { kind = "step", faction = "Alliance",
          locs = {
              { npc = "Lucan Cordell", zone = "Stormwind City", x = 52.9, y = 74.5 },
              { npc = "Gimble Thistlefuzz", zone = "Ironforge", x = 59.8, y = 45.5 },
          },
          step = {
            target = "Lucan Cordell",
            trainGoal = "Learn |cSLG_WARN_Apprentice Enchanting|r.",
            notes = { "Talk to |cSLG_NPC_Lucan Cordell|r in Stormwind Mage Quarter (or |cSLG_NPC_Gimble Thistlefuzz|r in Ironforge 59.8, 45.5) to learn |cSLG_WARN_Apprentice Enchanting|r.", "Buy a |cSLG_LOOT_Copper Rod|r right next to the trainer and craft |cSLG_OBJ_Runed Copper Rod|r first!" },
            waypoints = { { zone = "Stormwind City", x = 52.9, y = 74.5 } },
            actions = { { type = "skill", prof = "Enchanting", maxRank = 75, text = "Learn Apprentice Enchanting" } },
        } },
        { kind = "step", faction = "Horde",
          locs = {
              { npc = "Godan", zone = "Orgrimmar", x = 53.9, y = 38.7 },
              { npc = "Lavinia Crowe", zone = "Undercity", x = 62.5, y = 61.8 },
          },
          step = {
            target = "Godan",
            trainGoal = "Learn |cSLG_WARN_Apprentice Enchanting|r.",
            notes = { "Talk to |cSLG_NPC_Godan|r in Orgrimmar The Drag (or |cSLG_NPC_Lavinia Crowe|r in Undercity 62.5, 61.8) to learn |cSLG_WARN_Apprentice Enchanting|r.", "Buy a |cSLG_LOOT_Copper Rod|r right next to the trainer and craft |cSLG_OBJ_Runed Copper Rod|r first!" },
            waypoints = { { zone = "Orgrimmar", x = 53.9, y = 38.7 } },
            actions = { { type = "skill", prof = "Enchanting", maxRank = 75, text = "Learn Apprentice Enchanting" } },
        } },

        { kind = "bracket", fromSkill = 1, toSkill = 75, charLvl = { 1, 16 },
          headerNote = "|cSLG_WARN_1-75 (APPRENTICE — DISENCHANT GREENS TO 50 FOR FREE!):|r",
          milestone = "Lesser Magic Wand (Skill 10, L5 BiS caster wand!), {spell:7418|Enchant Bracer - Inferior Stamina} (+2 Sta), & {spell:7443|Enchant Chest - Minor Intellect} (+2 Int)!",
          recipes = {
              { kind = "drop", name = "Formula: Enchant Chest - Minor Absorption", skill = 40, itemId = 6342, source = "World Drop L5-18" },
              { kind = "drop", name = "Formula: Enchant Bracer - Minor Spirit", skill = 60, itemId = 6344, source = "World Drop L10-20" },
          },
          options = {
              { name = "{spell:7418|Enchant Bracer - Inferior Stamina}", crafts = 78, tip = "Re-enchant the same white bracer over and over using Strange Dust! Train Journeyman at 50.",
                mats = { { itemId = 10940, name = "Strange Dust", perCraft = 1 } } },
              { name = "Lesser Magic Wand (10-50) / {spell:7443|Enchant Chest - Minor Intellect} (20)", crafts = 40, tip = "Trainer recipes! Uses Lesser Magic Essences ALREADY in your bags from disenchanting — craft 1x Lesser Magic Wand at 10 for casters!",
                mats = { { itemId = 10938, name = "Lesser Magic Essence", perCraft = 1 } } },
              { name = "{spell:7420|Enchant Chest - Inferior Stamina}", crafts = 78,
                mats = { { itemId = 10940, name = "Strange Dust", perCraft = 1 } } },
          } },

        { kind = "step", faction = "Alliance",
          locs = {
              { npc = "Lucan Cordell", zone = "Stormwind City", x = 52.9, y = 74.5 },
              { npc = "Gimble Thistlefuzz", zone = "Ironforge", x = 59.8, y = 45.5 },
          },
          step = {
            target = "Lucan Cordell",
            trainGoal = "Train |cSLG_WARN_Journeyman Enchanting (cap 150)|r + |cSLG_OBJ_Runed Silver Rod|r (at 100).",
            notes = { "Train |cSLG_WARN_Journeyman Enchanting (cap 150)|r + |cSLG_OBJ_Runed Silver Rod|r (at 100) with |cSLG_NPC_Lucan Cordell|r (Stormwind) or Ironforge trainer." },
            waypoints = { { zone = "Stormwind City", x = 52.9, y = 74.5 } },
            actions = { { type = "skill", prof = "Enchanting", maxRank = 150, text = "Train Journeyman Enchanting" } },
        } },
        { kind = "step", faction = "Horde",
          locs = {
              { npc = "Godan", zone = "Orgrimmar", x = 53.9, y = 38.7 },
              { npc = "Lavinia Crowe", zone = "Undercity", x = 62.5, y = 61.8 },
          },
          step = {
            target = "Godan",
            trainGoal = "Train |cSLG_WARN_Journeyman Enchanting (cap 150)|r + |cSLG_OBJ_Runed Silver Rod|r (at 100).",
            notes = { "Train |cSLG_WARN_Journeyman Enchanting (cap 150)|r + |cSLG_OBJ_Runed Silver Rod|r (at 100) with |cSLG_NPC_Godan|r (Orgrimmar) or Undercity trainer." },
            waypoints = { { zone = "Orgrimmar", x = 53.9, y = 38.7 } },
            actions = { { type = "skill", prof = "Enchanting", maxRank = 150, text = "Train Journeyman Enchanting" } },
        } },

        { kind = "bracket", fromSkill = 75, toSkill = 110, charLvl = { 15, 22 },
          headerNote = "|cSLG_WARN_75-110 (JOURNEYMAN — CRAFT RUNED SILVER ROD AT 100!):|r",
          milestone = "Greater Magic Wand (Skill 70, L13 BiS!), Runed Silver Rod at 100, & {spell:7748|Enchant Chest - Lesser Stamina} (+3 Sta)!",
          recipes = {
              { kind = "vendor", faction = "Alliance", name = "Formula: Enchant Bracer - Minor Agility", skill = 80, itemId = 6349, npc = "Dalria", zone = "Ashenvale", x = 35.1, y = 52.1, limited = true },
              { kind = "vendor", faction = "Horde",    name = "Formula: Enchant Bracer - Minor Agility", skill = 80, itemId = 6349, npc = "Kulwia", zone = "Stonetalon Mountains", x = 45.4, y = 59.4, limited = true },
              { kind = "drop", name = "Formula: Enchant Chest - Minor Intellect (+3 Int)", skill = 80, itemId = 6346, source = "World Drop L12-22", note = "+3 Int on Forever!" },
          },
          options = {
              { name = "{spell:7457|Enchant Bracer - Minor Stamina} (75-90) -> {spell:7782|Enchant Bracer - Minor Strength} (80-110)", crafts = 40, tip = "100% trainer Strange Dust path — avoids expensive Essences!",
                mats = { { itemId = 10940, name = "Strange Dust", perCraft = 4 } } },
              { name = "Greater Magic Wand (70-105) / {spell:7771|Enchant Cloak - Minor Protection} (70-100)", crafts = 38, tip = "Trainer recipes using Greater Magic Essences ALREADY in your bags! (Greater Magic Wand goes grey at 110.)",
                mats = {
                    { itemId = 10939, name = "Greater Magic Essence", perCraft = 1 },
                    { itemId = 10940, name = "Strange Dust", perCraft = 2 },
                } },
              { name = "{spell:7748|Enchant Chest - Lesser Stamina} (60-95) -> {spell:13380|Enchant Shield - Minor Spirit} (105-110)", crafts = 40, tip = "100% trainer recipes using Lesser Magic Essences ALREADY in your bags!",
                mats = {
                    { itemId = 10938, name = "Lesser Magic Essence", perCraft = 2 },
                    { itemId = 10940, name = "Strange Dust", perCraft = 3 },
                } },
          } },

        { kind = "bracket", fromSkill = 110, toSkill = 135, charLvl = { 20, 26 },
          headerNote = "|cSLG_WARN_110-135 (JOURNEYMAN -> EXPERT — REQUIRES RUNED SILVER ROD!):|r",
          milestone = "{spell:7857|Enchant Chest - Stamina} (+4 Sta on Forever!), {spell:13380|Enchant Shield - Minor Spirit}, & {spell:7863|Enchant Boots - Minor Stamina} (125) — all from trainer!",
          recipes = {
              { kind = "vendor", faction = "Alliance", name = "Formula: Enchant Shield - Minor Stamina", skill = 105, itemId = 6377, npc = "Mythrin'dir", zone = "Darnassus", x = 60.7, y = 19.3, limited = true },
              { kind = "vendor", faction = "Horde",    name = "Formula: Enchant Shield - Minor Stamina", skill = 105, itemId = 6377, npc = "Daniel Bartlett", zone = "Undercity", x = 64.2, y = 37.5, limited = true },
              { kind = "drop", name = "Formula: Enchant Cloak - Minor Agility", skill = 110, itemId = 11039, source = "World Drop L18-28", note = "1x Lesser Astral!" },
              { kind = "drop", name = "Formula: Enchant Boots - Minor Agility", skill = 125, itemId = 6375, source = "World Drop L18-28" },
          },
          options = {
              { name = "{spell:13380|Enchant Shield - Minor Spirit} (105-125) -> {spell:7863|Enchant Boots - Minor Stamina} (125-135)", crafts = 30, tip = "100% trainer Dust + Lesser Magic Essence path — no Astral Essences needed!",
                mats = {
                    { itemId = 10940, name = "Strange Dust", perCraft = 5 },
                    { itemId = 10938, name = "Lesser Magic Essence", perCraft = 1 },
                } },
              { name = "{spell:7857|Enchant Chest - Stamina} (110-135) (2x Strange Dust + 1x Lesser Astral)", crafts = 28, tip = "100% trainer recipe (+4 Stamina on WoW Forever — great self-enchant too!).",
                mats = {
                    { itemId = 10940, name = "Strange Dust", perCraft = 2 },
                    { itemId = 10998, name = "Lesser Astral Essence", perCraft = 1 },
                } },
              { name = "{spell:7859|Enchant Bracer - Lesser Spirit} (120-135) (2x Lesser Astral Essence)", crafts = 28, tip = "100% trainer recipe at 120 (use Shield - Minor Spirit / Chest - Stamina to hit 120 first!).",
                mats = { { itemId = 10998, name = "Lesser Astral Essence", perCraft = 2 } } },
          } },

        { kind = "step", faction = "Alliance", step = {
            target = "Kitta Firewind",
            notes = { "|cSLG_WARN_EXPERT ENCHANTING (CAP 225):|r Inside the Tower of Azora, Elwynn Forest, train |cSLG_WARN_Expert Enchanting|r from |cSLG_NPC_Kitta Firewind|r!" },
            waypoints = { { zone = "Elwynn Forest", x = 64.9, y = 70.7 } },
            actions = { { type = "skill", prof = "Enchanting", maxRank = 225, text = "Train Expert Enchanting (cap 225)" } },
        } },
        { kind = "step", faction = "Horde", step = {
            target = "Hgarth",
            notes = { "|cSLG_WARN_EXPERT ENCHANTING (CAP 225):|r At Sun Rock Retreat, Stonetalon Mountains, train |cSLG_WARN_Expert Enchanting|r from |cSLG_NPC_Hgarth|r!" },
            waypoints = { { zone = "Stonetalon Mountains", x = 49.2, y = 57.2 } },
            actions = { { type = "skill", prof = "Enchanting", maxRank = 225, text = "Train Expert Enchanting (cap 225)" } },
        } },

        { kind = "bracket", fromSkill = 135, toSkill = 165, charLvl = { 25, 32 },
          headerNote = "|cSLG_WARN_135-165 (CRAFT RUNED GOLDEN ROD AT 150!):|r",
          milestone = "Runed Golden Rod (150) & Lesser Mystic Wand (155, L25 caster wand) + Lesser Stamina/Strength bracer enchants!",
          recipes = {
              { kind = "vendor", faction = "Alliance", name = "Formula: Enchant Bracer - Lesser Strength", skill = 140, itemId = 11101, npc = "Dalria", zone = "Ashenvale", x = 35.1, y = 52.1, limited = true },
              { kind = "vendor", faction = "Horde",    name = "Formula: Enchant Bracer - Lesser Strength", skill = 140, itemId = 11101, npc = "Kulwia", zone = "Stonetalon Mountains", x = 45.4, y = 59.4, limited = true },
              { kind = "drop", name = "Formula: Enchant Weapon - Lesser Beastslayer", skill = 175, itemId = 11150, source = "World Drop L25-35" },
          },
          options = {
              { name = "{spell:13501|Enchant Bracer - Lesser Stamina} (130) -> {spell:13640|Enchant Chest - Greater Stamina} (160)", crafts = 35, tip = "100% trainer Soul Dust path (2x Soul Dust -> 3x Soul Dust)!",
                mats = { { itemId = 11083, name = "Soul Dust", perCraft = 2 } } },
              { name = "{spell:7863|Enchant Boots - Minor Stamina} (125) -> {spell:13501|Enchant Bracer - Lesser Stamina} (130)", crafts = 35,
                mats = { { itemId = 10940, name = "Strange Dust", perCraft = 8 } } },
              { name = "{spell:7857|Enchant Chest - Stamina} -> {spell:7859|Enchant Bracer - Lesser Spirit}", crafts = 35,
                mats = {
                    { itemId = 10998, name = "Lesser Astral Essence", perCraft = 1 },
                    { itemId = 10940, name = "Strange Dust", perCraft = 2 },
                } },
          } },

        { kind = "bracket", fromSkill = 165, toSkill = 200, charLvl = { 30, 38 },
          headerNote = "|cSLG_WARN_165-200 (EXPERT -> ARTISAN PREP):|r",
          milestone = "Greater Mystic Wand (175, L30 caster wand) & Runed Truesilver Rod at 200!",
          options = {
              { name = "Enchant Bracer - Spirit -> Enchant Shield - Lesser Stamina", crafts = 40, tip = "Soul Dust is ~4x cheaper than Greater Astral Essence on Forever-US!",
                mats = { { itemId = 11083, name = "Soul Dust", perCraft = 3 } } },
              { name = "Enchant Boots - Lesser Stamina (4x Soul Dust)", crafts = 40,
                mats = { { itemId = 11083, name = "Soul Dust", perCraft = 4 } } },
              { name = "Enchant Cloak - Defense (3x Soul Dust + 1x Lesser Astral)", crafts = 40,
                mats = {
                    { itemId = 11083, name = "Soul Dust", perCraft = 3 },
                    { itemId = 10998, name = "Lesser Astral Essence", perCraft = 1 },
                } },
          } },

        { kind = "step", step = {
            target = "Annora",
            notes = { "|cSLG_WARN_ARTISAN ENCHANTING (CAP 300 — ULDAMAN, L35+):|r Enter Uldaman in Badlands (42.8, 13.4), clear the scorpids in the hall just past the entrance, and train |cSLG_WARN_Artisan Enchanting|r from |cSLG_NPC_Annora|r! Also craft |cSLG_OBJ_Runed Truesilver Rod|r at 200." },
            waypoints = { { zone = "Badlands", x = 42.8, y = 13.4 } },
            actions = { { type = "skill", prof = "Enchanting", maxRank = 300, text = "Train Artisan Enchanting (cap 300)" } },
        } },

        { kind = "bracket", fromSkill = 200, toSkill = 250, charLvl = { 38, 48 },
          headerNote = "|cSLG_WARN_200-250 (VISION DUST BRACKET):|r",
          milestone = "Enchant Boots - Minor Speed (225, permanent +8% run speed — huge leveling QOL!) & Bracer - Intellect/Strength!",
          recipes = {
              { kind = "vendor", faction = "Alliance", name = "Formula: Enchant Bracer - Greater Stamina", skill = 245, itemId = 11223, npc = "Mythrin'dir", zone = "Darnassus", x = 60.7, y = 19.3, limited = true },
              { kind = "vendor", faction = "Horde",    name = "Formula: Enchant Bracer - Greater Stamina", skill = 245, itemId = 11223, npc = "Daniel Bartlett", zone = "Undercity", x = 64.2, y = 37.5, limited = true },
              { kind = "drop", name = "Formula: Enchant Boots - Minor Speed", skill = 225, itemId = 11164, source = "World Drop / AH Watch", note = "+8% run speed!" },
              { kind = "drop", name = "Formula: Enchant Weapon - Fiery Weapon", skill = 265, itemId = 11207, source = "Pyromancer Loregrain (BRD)", note = "iconic glow!" },
          },
          options = {
              { name = "Enchant Cloak - Greater Defense -> Bracer - Strength -> Gloves - Agility", crafts = 55, tip = "Pure Vision Dust crafts save huge gold over Mystic Essences!",
                mats = { { itemId = 11137, name = "Vision Dust", perCraft = 3 } } },
              { name = "Enchant Boots - Stamina (5x Vision Dust)", crafts = 55,
                mats = { { itemId = 11137, name = "Vision Dust", perCraft = 5 } } },
              { name = "Enchant Bracer - Greater Spirit", crafts = 55,
                mats = {
                    { itemId = 11134, name = "Lesser Mystic Essence", perCraft = 3 },
                    { itemId = 11137, name = "Vision Dust", perCraft = 1 },
                } },
          } },

        { kind = "bracket", fromSkill = 250, toSkill = 285, charLvl = { 48, 56 },
          headerNote = "|cSLG_WARN_250-285 (DREAM DUST BRACKET):|r",
          milestone = "Lesser Mana Oil (250) & Bracer - Greater Intellect / Shield - Greater Stamina!",
          recipes = {
              { kind = "vendor", name = "Formula: Lesser Mana Oil", skill = 250, itemId = 20753, npc = "Kania", zone = "Silithus", x = 52.0, y = 39.2 },
              { kind = "drop", name = "Formula: Enchant Gloves - Riding Skill", skill = 250, itemId = 11163, source = "World Drop L45-55", note = "+2% mount speed!" },
          },
          options = {
              { name = "{spell:20020|Enchant Boots - Greater Stamina} (260) / {spell:20008|Enchant Bracer - Greater Intellect}", crafts = 40, tip = "100% trainer Dream Dust path — Dream Dust (~27s) beats Greater Nether Essence (~1g 28s) by ~5x!",
                mats = { { itemId = 11176, name = "Dream Dust", perCraft = 5 } } },
              { name = "{spell:13858|Enchant Chest - Superior Stamina} (6x Vision Dust)", crafts = 40,
                mats = { { itemId = 11137, name = "Vision Dust", perCraft = 6 } } },
              { name = "Lesser Mana Oil (3x Dream Dust + 2x Purple Lotus)", crafts = 40, tip = "Formula sold by Kania in Silithus — actually useful & sells on AH!",
                recipeItem = "Formula: Lesser Mana Oil", recipeItemId = 20753, recipeCost = 30000,
                vendor = { npc = "Kania", zone = "Silithus", x = 52.0, y = 39.2, note = "Cenarion Hold" },
                mats = {
                    { itemId = 11176, name = "Dream Dust", perCraft = 3 },
                    { itemId = 8831,  name = "Purple Lotus", perCraft = 2 },
                    { itemId = 8925,  name = "Crystal Vial", perCraft = 1, vendorCost = 500 },
                } },
          } },

        { kind = "bracket", fromSkill = 285, toSkill = 300, charLvl = { 55, 60 },
          headerNote = "|cSLG_WARN_285-300 (FINAL PUSH — CRAFT RUNED ARCANITE ROD AT 290!):|r",
          milestone = "Runed Arcanite Rod (290) unlocks all endgame raid & BiS enchants!",
          recipes = {
              { kind = "vendor", name = "Formula: Enchant Cloak - Superior Defense", skill = 285, itemId = 16224, npc = "Lorelae Wintersong", zone = "Moonglade", x = 48.3, y = 40.1 },
              { kind = "vendor", name = "Formula: Runed Arcanite Rod", skill = 290, itemId = 16221, npc = "Lorelae Wintersong", zone = "Moonglade", x = 48.3, y = 40.1, note = "required for 300 enchants!" },
              { kind = "drop", name = "Formula: Enchant Weapon - Crusader", skill = 300, itemId = 16252, source = "Scarlet Spellbinder (WPL)", note = "BiS melee enchant!" },
          },
          options = {
              { name = "Enchant Cloak - Superior Defense (8x Illusion Dust)", crafts = 18, tip = "Formula sold by Lorelae Wintersong in Moonglade! Illusion Dust (~38s) is ~9x cheaper than Greater Eternal Essence (~3g 31s)!",
                recipeItem = "Formula: Enchant Cloak - Superior Defense", recipeItemId = 16224, recipeCost = 20000,
                vendor = { npc = "Lorelae Wintersong", zone = "Moonglade", x = 48.3, y = 40.1, note = "Nighthaven" },
                mats = { { itemId = 16204, name = "Illusion Dust", perCraft = 8 } } },
              { name = "Enchant Bracer - Superior Stamina (15x Illusion Dust)", crafts = 18,
                mats = { { itemId = 16204, name = "Illusion Dust", perCraft = 15 } } },
              { name = "Enchant Shield - Greater Spirit (4x Illusion Dust + 2x Greater Eternal)", crafts = 18,
                mats = {
                    { itemId = 16204, name = "Illusion Dust", perCraft = 4 },
                    { itemId = 16203, name = "Greater Eternal Essence", perCraft = 2 },
                } },
          } },
    },
})

-- ============================================================================
-- 3. Alchemy (1-300 · Live AH-Smart — WoW Forever: NO Healing Potions!)
-- ============================================================================
SLG.Professions:RegisterDynamicGuide({
    id = "prof_alchemy",
    name = "Alchemy (1-300 · Live AH-Smart)",
    profName = "Alchemy",
    group = "WoW Forever Professions",
    subgroup = "Primary Crafting (1-300)",
    minLevel = 1, maxLevel = 60,
    entries = {
        { kind = "step", faction = "Alliance",
          locs = {
              { npc = "Lilyssia Nightbreeze", zone = "Stormwind City", x = 55.7, y = 86.1 },
              { npc = "Tally Berryfizz", zone = "Ironforge", x = 66.6, y = 55.7 },
          },
          step = {
            target = "Lilyssia Nightbreeze",
            trainGoal = "Learn |cSLG_WARN_Apprentice Alchemy|r.",
            notes = { "Talk to |cSLG_NPC_Lilyssia Nightbreeze|r in Stormwind Mage Quarter (or |cSLG_NPC_Tally Berryfizz|r in Ironforge 66.6, 55.7) to learn |cSLG_WARN_Apprentice Alchemy|r.", "|cSLG_WARN_WOW FOREVER NOTE:|r Healing Potions moved to First Aid — this route uses Forever's cheapest Elixirs, Oils & Mana Potions instead!" },
            waypoints = { { zone = "Stormwind City", x = 55.7, y = 86.1 } },
            actions = { { type = "skill", prof = "Alchemy", maxRank = 75, text = "Learn Apprentice Alchemy" } },
        } },
        { kind = "step", faction = "Horde",
          locs = {
              { npc = "Yelmak", zone = "Orgrimmar", x = 56.8, y = 33.0 },
              { npc = "Doctor Herbert Halsey", zone = "Undercity", x = 47.8, y = 73.3 },
          },
          step = {
            target = "Yelmak",
            trainGoal = "Learn |cSLG_WARN_Apprentice Alchemy|r.",
            notes = { "Talk to |cSLG_NPC_Yelmak|r in Orgrimmar The Drag (or |cSLG_NPC_Doctor Herbert Halsey|r in Undercity 47.8, 73.3) to learn |cSLG_WARN_Apprentice Alchemy|r.", "|cSLG_WARN_WOW FOREVER NOTE:|r Healing Potions moved to First Aid — this route uses Forever's cheapest Elixirs, Oils & Mana Potions instead!" },
            waypoints = { { zone = "Orgrimmar", x = 56.8, y = 33.0 } },
            actions = { { type = "skill", prof = "Alchemy", maxRank = 75, text = "Learn Apprentice Alchemy" } },
        } },

        { kind = "bracket", fromSkill = 1, toSkill = 60, charLvl = { 1, 14 },
          headerNote = "|cSLG_WARN_1-60 (APPRENTICE — NO HEALING POTIONS ON FOREVER!):|r",
          milestone = "Elixir of Lion's Strength (+4 Str), Minor Mana Potion (25), & Weak Troll's Blood — drink while leveling!",
          farm = {
              Alliance = {
                  { zone = "Elwynn Forest", x = 48.0, y = 54.0, radius = 60, short = "Herbs", note = "Peacebloom, Silverleaf & Earthroot loop across Elwynn!" },
                  { zone = "Dun Morogh", x = 54.0, y = 48.0, radius = 60, short = "Herbs", note = "Peacebloom, Silverleaf & Earthroot along Dun Morogh hills!" },
                  { zone = "Teldrassil", x = 54.0, y = 52.0, radius = 60, short = "Herbs", note = "Dense Peacebloom & Silverleaf around Dolanaar (Kalimdor)!" },
              },
              Horde = {
                  { zone = "Tirisfal Glades", x = 54.0, y = 52.0, radius = 60, short = "Herbs", note = "Dense Peacebloom, Silverleaf & Earthroot across Tirisfal!" },
                  { zone = "Durotar", x = 48.0, y = 44.0, radius = 60, short = "Herbs", note = "Peacebloom, Silverleaf & Earthroot loop across Durotar!" },
                  { zone = "Mulgore", x = 52.0, y = 48.0, radius = 60, short = "Herbs", note = "Open plains Peacebloom, Silverleaf & Earthroot!" },
              },
          },
          options = {
              { name = "Elixir of Lion's Strength / Minor Rejuvenation Potion", crafts = 65, tip = "Uses cheap Peacebloom + Silverleaf + Empty Vials (Train Journeyman at 50!).",
                mats = {
                    { itemId = 2447, name = "Peacebloom", perCraft = 1 },
                    { itemId = 765,  name = "Silverleaf", perCraft = 1 },
                    { itemId = 3371, name = "Empty Vial", perCraft = 1, vendorCost = 5 },
                } },
              { name = "Weak Troll's Blood Potion (Peacebloom + Earthroot)", crafts = 65,
                mats = {
                    { itemId = 2447, name = "Peacebloom", perCraft = 1 },
                    { itemId = 2449, name = "Earthroot", perCraft = 2 },
                    { itemId = 3371, name = "Empty Vial", perCraft = 1, vendorCost = 5 },
                } },
          } },

        { kind = "step", faction = "Alliance",
          locs = {
              { npc = "Lilyssia Nightbreeze", zone = "Stormwind City", x = 55.7, y = 86.1 },
              { npc = "Tally Berryfizz", zone = "Ironforge", x = 66.6, y = 55.7 },
          },
          step = {
            target = "Lilyssia Nightbreeze",
            trainGoal = "Train |cSLG_WARN_Journeyman Alchemy (cap 150)|r.",
            notes = { "Train |cSLG_WARN_Journeyman Alchemy (cap 150)|r with |cSLG_NPC_Lilyssia Nightbreeze|r (Stormwind) or |cSLG_NPC_Tally Berryfizz|r (Ironforge)." },
            waypoints = { { zone = "Stormwind City", x = 55.7, y = 86.1 } },
            actions = { { type = "skill", prof = "Alchemy", maxRank = 150, text = "Train Journeyman Alchemy" } },
        } },
        { kind = "step", faction = "Horde",
          locs = {
              { npc = "Yelmak", zone = "Orgrimmar", x = 56.8, y = 33.0 },
              { npc = "Doctor Herbert Halsey", zone = "Undercity", x = 47.8, y = 73.3 },
          },
          step = {
            target = "Yelmak",
            trainGoal = "Train |cSLG_WARN_Journeyman Alchemy (cap 150)|r.",
            notes = { "Train |cSLG_WARN_Journeyman Alchemy (cap 150)|r with |cSLG_NPC_Yelmak|r (Orgrimmar) or |cSLG_NPC_Doctor Herbert Halsey|r (Undercity)." },
            waypoints = { { zone = "Orgrimmar", x = 56.8, y = 33.0 } },
            actions = { { type = "skill", prof = "Alchemy", maxRank = 150, text = "Train Journeyman Alchemy" } },
        } },

        { kind = "bracket", fromSkill = 60, toSkill = 110, charLvl = { 14, 22 },
          headerNote = "|cSLG_WARN_60-110 (JOURNEYMAN — ELIXIRS & OILS):|r",
          milestone = "Elixir of Wisdom (+6 Int for casters!), Swiftness Potion (60), & Swim Speed Potion (100)!",
          farm = {
              Alliance = {
                  { zone = "Westfall", x = 34.9, y = 18.5, radius = 60, short = "Herbs/Coast", note = "Mageroyal, Briarthorn & Oily Blackmouth along Westfall coast!" },
                  { zone = "Darkshore", x = 38.0, y = 46.0, radius = 60, short = "Herbs/Coast", note = "Mageroyal, Briarthorn & Oily Blackmouth pools along Darkshore (Kalimdor)!" },
                  { zone = "Loch Modan", x = 52.0, y = 52.0, radius = 60, short = "Herbs", note = "Mageroyal & Briarthorn loop around the Loch!" },
                  { zone = "Redridge Mountains", x = 42.0, y = 52.0, radius = 60, short = "Herbs", note = "Mageroyal & Briarthorn along Redridge roads!" },
              },
              Horde = {
                  { zone = "The Barrens", x = 50.0, y = 44.0, radius = 60, short = "Herbs/Coast", note = "Mageroyal, Briarthorn & Ratchet Oily Blackmouth pools!" },
                  { zone = "Silverpine Forest", x = 37.0, y = 44.0, radius = 60, short = "Herbs/Coast", note = "Mageroyal, Briarthorn & Oily Blackmouth along Silverpine coast!" },
                  { zone = "Hillsbrad Foothills", x = 48.0, y = 48.0, radius = 60, short = "Herbs", note = "Briarthorn & Mageroyal across central Hillsbrad!" },
              },
          },
          recipes = {
              { kind = "vendor", faction = "Alliance", name = "Recipe: Rage Potion", skill = 60, itemId = 5640, npc = "Xandar Goodbeard", zone = "Loch Modan", x = 82.6, y = 63.1, limited = true },
              { kind = "vendor", faction = "Horde",    name = "Recipe: Rage Potion", skill = 60, itemId = 5640, npc = "Hagrus", zone = "Orgrimmar", x = 46.0, y = 45.9, limited = true },
              { kind = "drop", name = "Recipe: Swiftness Potion", skill = 60, itemId = 2555, source = "World Drop / AH Watch", note = "+50% run speed!" },
              { kind = "drop", name = "Recipe: Elixir of Minor Agility", skill = 50, itemId = 2553, source = "World Drop L10-20" },
          },
          options = {
              { name = "Elixir of Wisdom (Mageroyal + Briarthorn)", crafts = 55, tip = "Great leveling elixir (+Int) and avoids overpriced Swiftthistle!",
                mats = {
                    { itemId = 785,  name = "Mageroyal", perCraft = 1 },
                    { itemId = 2450, name = "Briarthorn", perCraft = 2 },
                    { itemId = 3371, name = "Empty Vial", perCraft = 1, vendorCost = 5 },
                } },
              { name = "Blackmouth Oil (2x Oily Blackmouth)", crafts = 55, tip = "Save Blackmouth Oil for Water Breathing / Free Action Potion!",
                produces = { itemId = 6370, perCraft = 1 },
                mats = {
                    { itemId = 6358, name = "Oily Blackmouth", perCraft = 2 },
                    { itemId = 3371, name = "Empty Vial", perCraft = 1, vendorCost = 5 },
                } },
              { name = "Elixir of Water Breathing (90) / Swim Speed Potion (Blackmouth Oil)", crafts = 35, tip = "Uses Blackmouth Oil ALREADY in your bags — great utility pots!",
                mats = {
                    { itemId = 6370, name = "Blackmouth Oil", perCraft = 2 },
                    { itemId = 3820, name = "Stranglekelp", perCraft = 1 },
                    { itemId = 3371, name = "Empty Vial", perCraft = 1, vendorCost = 5 },
                } },
              { name = "Elixir of Minor Agility (Silverleaf + Swiftthistle)", crafts = 55,
                mats = {
                    { itemId = 765,  name = "Silverleaf", perCraft = 1 },
                    { itemId = 2452, name = "Swiftthistle", perCraft = 1 },
                    { itemId = 3371, name = "Empty Vial", perCraft = 1, vendorCost = 5 },
                } },
          } },

        { kind = "bracket", fromSkill = 110, toSkill = 155, charLvl = { 22, 30 },
          headerNote = "|cSLG_WARN_110-155 (JOURNEYMAN -> EXPERT):|r",
          milestone = "Lesser Mana Potion (120), Elixir of Firepower (140, +10 Fire SP), & Free Action Potion (150 — PvP/AoE lifesaver!)!",
          farm = {
              { zone = "Wetlands", x = 22.0, y = 42.0, radius = 60, short = "Coast/Herbs", note = "Stranglekelp, Firefin Snapper pools & Wild Steelbloom along Wetlands coast!" },
              { zone = "Hillsbrad Foothills", x = 50.4, y = 66.3, radius = 60, short = "Coast/Herbs", note = "Stranglekelp & Firefin Snapper along Southshore/Hillsbrad coast!" },
              { zone = "Ashenvale", x = 15.2, y = 20.4, radius = 60, short = "Coast/Herbs", note = "Zoram Strand Stranglekelp & Wild Steelbloom (Kalimdor)!" },
              { zone = "Stranglethorn Vale", x = 28.0, y = 44.0, radius = 60, short = "Coast/Herbs", note = "Stranglekelp, Firefin Snapper & Wild Steelbloom along STV coast!" },
          },
          recipes = {
              { kind = "vendor", faction = "Alliance", name = "Recipe: Free Action Potion", skill = 150, itemId = 5642, npc = "Soolie Berryfizz", zone = "Ironforge", x = 66.6, y = 55.2, limited = true, note = "PvP/AoE lifesaver!" },
              { kind = "vendor", faction = "Horde",    name = "Recipe: Free Action Potion", skill = 150, itemId = 5642, npc = "Kor'geld", zone = "Orgrimmar", x = 55.6, y = 34.4, limited = true, note = "PvP/AoE lifesaver!" },
              { kind = "drop", name = "Recipe: Elixir of Firepower", skill = 140, itemId = 6053, source = "World Drop L22-32", note = "+10 Fire SP!" },
          },
          options = {
              { name = "Fire Oil (2x Firefin Snapper)", crafts = 50, tip = "Firefin Snapper is dirt cheap (~50c) — save Fire Oil for Elixir of Firepower!",
                produces = { itemId = 6371, perCraft = 1 },
                mats = {
                    { itemId = 6359, name = "Firefin Snapper", perCraft = 2 },
                    { itemId = 3371, name = "Empty Vial", perCraft = 1, vendorCost = 5 },
                } },
              { name = "Elixir of Firepower (140) / Free Action Potion (from Oils in bags)", crafts = 40, tip = "Uses Fire Oil ALREADY in your bags — great caster DPS elixir!",
                mats = {
                    { itemId = 6371, name = "Fire Oil", perCraft = 2 },
                    { itemId = 3356, name = "Kingsblood", perCraft = 1 },
                    { itemId = 3372, name = "Leaded Vial", perCraft = 1, vendorCost = 40 },
                } },
              { name = "Lesser Mana Potion (Mageroyal + Stranglekelp)", crafts = 50,
                mats = {
                    { itemId = 785,  name = "Mageroyal", perCraft = 1 },
                    { itemId = 3820, name = "Stranglekelp", perCraft = 1 },
                    { itemId = 3371, name = "Empty Vial", perCraft = 1, vendorCost = 5 },
                } },
              { name = "Elixir of Defense (Wild Steelbloom + Stranglekelp)", crafts = 50,
                mats = {
                    { itemId = 3355, name = "Wild Steelbloom", perCraft = 1 },
                    { itemId = 3820, name = "Stranglekelp", perCraft = 1 },
                    { itemId = 3372, name = "Leaded Vial", perCraft = 1, vendorCost = 40 },
                } },
          } },

        { kind = "step", faction = "Alliance",
          locs = {
              { npc = "Lilyssia Nightbreeze", zone = "Stormwind City", x = 55.7, y = 86.1 },
              { npc = "Tally Berryfizz", zone = "Ironforge", x = 66.6, y = 55.7 },
          },
          step = {
            target = "Lilyssia Nightbreeze",
            trainGoal = "Train |cSLG_WARN_Expert Alchemy (cap 225)|r.",
            notes = { "Train |cSLG_WARN_Expert Alchemy (cap 225)|r with |cSLG_NPC_Lilyssia Nightbreeze|r (Stormwind) or |cSLG_NPC_Tally Berryfizz|r (Ironforge)." },
            waypoints = { { zone = "Stormwind City", x = 55.7, y = 86.1 } },
            actions = { { type = "skill", prof = "Alchemy", maxRank = 225, text = "Train Expert Alchemy (cap 225)" } },
        } },
        { kind = "step", faction = "Horde",
          locs = {
              { npc = "Doctor Herbert Halsey", zone = "Undercity", x = 47.8, y = 73.3 },
              { npc = "Yelmak", zone = "Orgrimmar", x = 56.8, y = 33.0 },
          },
          step = {
            target = "Doctor Herbert Halsey",
            trainGoal = "Train |cSLG_WARN_Expert Alchemy (cap 225)|r.",
            notes = { "Train |cSLG_WARN_Expert Alchemy (cap 225)|r with |cSLG_NPC_Doctor Herbert Halsey|r (Undercity) or |cSLG_NPC_Yelmak|r (Orgrimmar)." },
            waypoints = { { zone = "Undercity", x = 47.8, y = 73.3 } },
            actions = { { type = "skill", prof = "Alchemy", maxRank = 225, text = "Train Expert Alchemy (cap 225)" } },
        } },

        { kind = "bracket", fromSkill = 155, toSkill = 215, charLvl = { 30, 42 },
          headerNote = "|cSLG_WARN_155-215 (EXPERT — MANA POTS, AGILITY & FIRE OIL):|r",
          milestone = "Mana Potion (160), Elixir of Agility (185), & Greater Mana Potion (205) — use while questing or sell fast on AH!",
          farm = {
              { zone = "Arathi Highlands", x = 48.0, y = 52.0, radius = 60, short = "Herbs", note = "Kingsblood, Goldthorn & Wild Steelbloom loop!" },
              { zone = "Stranglethorn Vale", x = 36.0, y = 42.0, radius = 60, short = "Herbs", note = "Dense Kingsblood, Goldthorn & Stranglekelp!" },
              { zone = "Swamp of Sorrows", x = 54.0, y = 48.0, radius = 60, short = "Herbs", note = "Kingsblood, Goldthorn & Fadeleaf loop!" },
              { zone = "Feralas", x = 58.0, y = 48.0, radius = 60, short = "Herbs", note = "Goldthorn, Kingsblood & Khadgar's Whisker (Kalimdor)!" },
          },
          recipes = {
              { kind = "vendor", name = "Recipe: Nature Protection Potion", skill = 190, itemId = 6056, npc = "Glyx Brewright", zone = "Stranglethorn Vale", x = 28.0, y = 78.0, limited = true },
              { kind = "vendor", name = "Recipe: Frost Oil", skill = 200, itemId = 14634, npc = "Bro'kin", zone = "Alterac Mountains", x = 38.3, y = 38.8, limited = true },
              { kind = "drop", name = "Recipe: Invisibility Potion", skill = 235, itemId = 9298, source = "World Drop L35-48" },
          },
          options = {
              { name = "Mana Potion (Stranglekelp + Kingsblood)", crafts = 65, tip = "Kingsblood (~1.3s) is super cheap and Mana Potions sell fast!",
                mats = {
                    { itemId = 3820, name = "Stranglekelp", perCraft = 1 },
                    { itemId = 3356, name = "Kingsblood", perCraft = 1 },
                    { itemId = 3372, name = "Leaded Vial", perCraft = 1, vendorCost = 40 },
                } },
              { name = "Elixir of Firepower / Oil of Immolation (Fire Oil in bags)", crafts = 55, tip = "Uses Fire Oil ALREADY in your bags from 110-155!",
                mats = {
                    { itemId = 6371, name = "Fire Oil", perCraft = 2 },
                    { itemId = 3356, name = "Kingsblood", perCraft = 1 },
                    { itemId = 3372, name = "Leaded Vial", perCraft = 1, vendorCost = 40 },
                } },
              { name = "Elixir of Greater Defense (Wild Steelbloom + Goldthorn)", crafts = 65,
                mats = {
                    { itemId = 3355, name = "Wild Steelbloom", perCraft = 1 },
                    { itemId = 3821, name = "Goldthorn", perCraft = 1 },
                    { itemId = 3372, name = "Leaded Vial", perCraft = 1, vendorCost = 40 },
                } },
              { name = "Elixir of Agility (Stranglekelp + Goldthorn)", crafts = 65,
                mats = {
                    { itemId = 3820, name = "Stranglekelp", perCraft = 1 },
                    { itemId = 3821, name = "Goldthorn", perCraft = 1 },
                    { itemId = 3372, name = "Leaded Vial", perCraft = 1, vendorCost = 40 },
                } },
          } },

        { kind = "step", faction = "Alliance", step = {
            target = "Kylanna Windwhisper",
            notes = { "|cSLG_WARN_ARTISAN ALCHEMY (L35+):|r Travel to Feathermoon Stronghold, Feralas and train |cSLG_WARN_Artisan Alchemy (cap 300)|r from |cSLG_NPC_Kylanna Windwhisper|r!" },
            waypoints = { { zone = "Feralas", x = 32.6, y = 43.8 } },
            actions = { { type = "skill", prof = "Alchemy", maxRank = 300, text = "Train Artisan Alchemy (cap 300)" } },
        } },
        { kind = "step", faction = "Horde", step = {
            target = "Rogvar",
            notes = { "|cSLG_WARN_ARTISAN ALCHEMY (L35+):|r Travel to Stonard, Swamp of Sorrows and train |cSLG_WARN_Artisan Alchemy (cap 300)|r from |cSLG_NPC_Rogvar|r!" },
            waypoints = { { zone = "Swamp of Sorrows", x = 48.5, y = 55.9 } },
            actions = { { type = "skill", prof = "Alchemy", maxRank = 300, text = "Train Artisan Alchemy (cap 300)" } },
        } },

        { kind = "bracket", fromSkill = 215, toSkill = 265, charLvl = { 40, 52 },
          headerNote = "|cSLG_WARN_215-265 (ARTISAN):|r",
          milestone = "Elixir of Greater Intellect (235, +25 Int) & Superior Mana Potion (260) — huge caster leveling/dungeon value!",
          farm = {
              { zone = "Swamp of Sorrows", x = 52.0, y = 48.0, radius = 60, short = "Blindweed", note = "Fastest Blindweed + Khadgar's Whisker loop in EK!" },
              { zone = "The Hinterlands", x = 54.0, y = 48.0, radius = 60, short = "Purple Lotus/Sungrass", note = "Purple Lotus around troll ruins + Sungrass!" },
              { zone = "Feralas", x = 58.0, y = 48.0, radius = 60, short = "Sungrass/Lotus", note = "Sungrass, Purple Lotus & Blindweed (Kalimdor)!" },
              { zone = "Azshara", x = 38.2, y = 42.8, radius = 60, short = "Herbs", note = "Purple Lotus, Sungrass & Golden Sansam (Kalimdor)!" },
          },
          recipes = {
              { kind = "vendor", faction = "Alliance", name = "Recipe: Superior Mana Potion", skill = 260, itemId = 13478, npc = "Ulthir", zone = "Darnassus", x = 55.6, y = 24.4, limited = true },
              { kind = "vendor", faction = "Horde",    name = "Recipe: Superior Mana Potion", skill = 260, itemId = 13478, npc = "Algernon", zone = "Undercity", x = 51.8, y = 74.6, limited = true },
              { kind = "drop", name = "Recipe: Elixir of Greater Agility", skill = 240, itemId = 9301, source = "World Drop L42-52" },
          },
          options = {
              { name = "Elixir of Detect Undead / Catseye Elixir (Purple Lotus / Khadgar's)", crafts = 55, tip = "Purple Lotus (~7s) + Khadgar's Whisker (~4s) beat Arthas' Tears/Sungrass by 3x!",
                mats = {
                    { itemId = 8831, name = "Purple Lotus", perCraft = 1 },
                    { itemId = 3372, name = "Leaded Vial", perCraft = 1, vendorCost = 40 },
                } },
              { name = "Elixir of Greater Intellect (Blindweed + Khadgar's Whisker)", crafts = 55,
                mats = {
                    { itemId = 8839, name = "Blindweed", perCraft = 1 },
                    { itemId = 3358, name = "Khadgar's Whisker", perCraft = 1 },
                    { itemId = 8925, name = "Crystal Vial", perCraft = 1, vendorCost = 500 },
                } },
              { name = "Superior Mana Potion (2x Sungrass + 2x Blindweed)", crafts = 55, tip = "High AH resale value for raid healers/casters!",
                mats = {
                    { itemId = 8838, name = "Sungrass", perCraft = 2 },
                    { itemId = 8839, name = "Blindweed", perCraft = 2 },
                    { itemId = 8925, name = "Crystal Vial", perCraft = 1, vendorCost = 500 },
                } },
          } },

        { kind = "bracket", fromSkill = 265, toSkill = 300, charLvl = { 52, 60 },
          headerNote = "|cSLG_WARN_265-300 (FINAL PUSH — RAID CONSUMABLES THAT SELL!):|r",
          milestone = "Major Mana Potion (295), Elixir of the Mongoose (280), & Transmute: Arcanite (275, daily gold cooldown!)!",
          farm = {
              { zone = "Un'Goro Crater", x = 52.0, y = 50.0, radius = 60, short = "Dreamfoil/Sansam", note = "Dense Dreamfoil, Golden Sansam & Mountain Silversage (Kalimdor)!" },
              { zone = "Winterspring", x = 54.0, y = 48.0, radius = 60, short = "Icecap/Silversage", note = "Icecap & Mountain Silversage mountain loop (Kalimdor)!" },
              { zone = "Eastern Plaguelands", x = 54.0, y = 48.0, radius = 60, short = "Plaguebloom/Dreamfoil", note = "Plaguebloom, Dreamfoil & Mountain Silversage (EK)!" },
              { zone = "Felwood", x = 44.0, y = 44.0, radius = 60, short = "Gromsblood/Sansam", note = "Golden Sansam, Gromsblood & Plaguebloom (Kalimdor)!" },
          },
          recipes = {
              { kind = "vendor", name = "Recipe: Transmute: Arcanite", skill = 275, itemId = 12958, npc = "Alchemist Pestlezugg", zone = "Tanaris", x = 50.9, y = 27.0, note = "daily gold cooldown!" },
              { kind = "vendor", name = "Recipe: Major Mana Potion", skill = 295, itemId = 13480, npc = "Magnus Frostwake", zone = "Western Plaguelands", x = 68.1, y = 77.6 },
              { kind = "drop", name = "Recipe: Elixir of the Mongoose", skill = 280, itemId = 13485, source = "Jadefire Satyrs (Felwood)", note = "raid BiS melee!" },
              { kind = "drop", name = "Recipe: Greater Fire Protection Potion", skill = 290, itemId = 13494, source = "Firebrand Pyromancer (LBRS)" },
          },
          options = {
              { name = "Elixir of the Sages / Greater Agility (Sungrass + Goldthorn / Silversage)", crafts = 40, tip = "Golden Sansam & Mountain Silversage (~14.6s) beat Plaguebloom (~28s) by 2x!",
                mats = {
                    { itemId = 13464, name = "Golden Sansam", perCraft = 1 },
                    { itemId = 13465, name = "Mountain Silversage", perCraft = 1 },
                    { itemId = 8925,  name = "Crystal Vial", perCraft = 1, vendorCost = 500 },
                } },
              { name = "Major Mana Potion (3x Dreamfoil + 2x Icecap)", crafts = 40, tip = "Recipe sold by Magnus Frostwake (Scholomance/WPL) — sells back near cost!",
                recipeItem = "Recipe: Major Mana Potion", recipeItemId = 13480, recipeCost = 40000,
                vendor = { npc = "Magnus Frostwake", zone = "Western Plaguelands", x = 68.1, y = 77.6, note = "Caer Darrow" },
                mats = {
                    { itemId = 13463, name = "Dreamfoil", perCraft = 3 },
                    { itemId = 13467, name = "Icecap", perCraft = 2 },
                    { itemId = 8925,  name = "Crystal Vial", perCraft = 1, vendorCost = 500 },
                } },
              { name = "Elixir of the Mongoose (2x Mountain Silversage + 2x Plaguebloom)", crafts = 40,
                mats = {
                    { itemId = 13465, name = "Mountain Silversage", perCraft = 2 },
                    { itemId = 13466, name = "Plaguebloom", perCraft = 2 },
                    { itemId = 8925,  name = "Crystal Vial", perCraft = 1, vendorCost = 500 },
                } },
          } },
    },
})
