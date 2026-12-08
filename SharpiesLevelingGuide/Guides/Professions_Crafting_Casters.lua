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
              { kind = "drop", name = "Pattern: Red Linen Bag", skill = 50, itemId = 5771, source = "World Drop L5-15", note = "6-slot bag" },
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

        { kind = "bracket", fromSkill = 45, toSkill = 70, charLvl = { 10, 16 },
          headerNote = "|cSLG_WARN_45-70 (LINEN CRAFTS):|r",
          milestone = "Linen Bags (6-slot) for extra bag space & Heavy Linen Gloves / Reinforced Linen Cape (Barbaric Linen Vest is trainable at the trainer!).",
          recipes = {
              { kind = "vendor", faction = "Alliance", name = "Pattern: Blue Linen Robe", skill = 45, itemId = 6272, npc = "Rann Flamespinner", zone = "Loch Modan", x = 36.0, y = 46.0, limited = true },
              { kind = "vendor", faction = "Horde",    name = "Pattern: Blue Linen Robe", skill = 45, itemId = 6272, npc = "Borya", zone = "Orgrimmar", x = 63.0, y = 51.2, limited = true },
          },
          farm = {
              Alliance = {
                  { zone = "Westfall", x = 44.0, y = 68.5, radius = 50, short = "Defias", note = "Moonbrook / Gold Coast Defias (L11-16 melee) — fast Linen + raw silver!" },
                  { zone = "Loch Modan", x = 36.5, y = 19.5, radius = 50, short = "Troggs/Kobolds", note = "Stonesplinter Troggs & Kobolds (L11-16) — fast Linen Cloth!" },
                  { zone = "Darkshore", x = 41.0, y = 58.0, radius = 50, short = "Grells/Satyr", note = "Darkshore Greymist & Blackwood humanoids (L11-16, Kalimdor)!" },
                  { zone = "Redridge Mountains", x = 27.4, y = 82.8, radius = 55, short = "Redridge Gnolls", note = "Redridge Gnolls (L16-20) — Linen + early Wool Cloth!" },
              },
              Horde = {
                  { zone = "The Barrens", x = 57.0, y = 24.5, radius = 50, short = "Quilboars", note = "Razormane Quilboars (L11-16 melee) — fast Linen + silver!" },
                  { zone = "Silverpine Forest", x = 61.0, y = 62.0, radius = 50, short = "Dalaran", note = "Ambermill / Dalaran humanoids (L12-16, EK)!" },
                  { zone = "Stonetalon Mountains", x = 64.0, y = 56.0, radius = 55, short = "Venture Co.", note = "Windshear Crag Venture Co. (L15-20, Kalimdor) — Linen + Wool!" },
              },
          },
          options = {
              { name = "Heavy Linen Gloves / Linen Belt (45-60) -> Reinforced Linen Cape (60-70)", crafts = 30, tip = "Stays orange/yellow straight to 70 on WoW Forever! Disenchant green crafts if you have Enchanting.",
                mats = {
                    { itemId = 2996, name = "Bolt of Linen Cloth", perCraft = 2 },
                    { itemId = 2320, name = "Coarse Thread", perCraft = 1, vendorCost = 10 },
                } },
              { name = "Linen Bag (45-60) -> Reinforced Linen Cape (60-70)", crafts = 30, tip = "Linen Bag turns grey at 65 on Forever — switch to Reinforced Linen Cape at 60!",
                mats = {
                    { itemId = 2996, name = "Bolt of Linen Cloth", perCraft = 3 },
                    { itemId = 2320, name = "Coarse Thread", perCraft = 3, vendorCost = 10 },
                } },
          } },

        { kind = "bracket", fromSkill = 70, toSkill = 85, charLvl = { 15, 20 },
          headerNote = "|cSLG_WARN_70-85 (WOOL BOLTS OR EARLY WOOL CRAFTS):|r",
          milestone = "Weave Wool Cloth into Bolts right to 85 (Bolt of Woolen Cloth turns grey at 85 on WoW Forever!), then use them immediately for 85-125!",
          recipes = {
              { kind = "vendor", faction = "Alliance", name = "Pattern: Blue Overalls", skill = 75, itemId = 6274, npc = "Sheri Zipstitch", zone = "Duskwood", x = 75.7, y = 45.5, limited = true },
              { kind = "vendor", faction = "Horde",    name = "Pattern: Blue Overalls", skill = 75, itemId = 6274, npc = "Werg Thickblade", zone = "Tirisfal Glades", x = 83.2, y = 69.7, limited = true },
              { kind = "drop", name = "Pattern: Red Woolen Boots", skill = 75, itemId = 4345, source = "World Drop L15-25", note = "+2 Sta/+2 Spi" },
              { kind = "drop", name = "Pattern: Heavy Woolen Cloak", skill = 80, itemId = 4346, source = "World Drop L15-25" },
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
              { name = "Bolt of Woolen Cloth", crafts = 22, tip = "Turn raw Wool Cloth into Bolts up to 85 (yellow 70, grey at 85 on Forever — save all Bolts for 85-125!).",
                produces = { itemId = 2997, perCraft = 1 },
                mats = { { itemId = 2592, name = "Wool Cloth", perCraft = 3 } } },
              { name = "Woolen Cape (70-80) -> Green Woolen Vest (80-85)", crafts = 18, tip = "Uses Bolts of Woolen Cloth ALREADY in your bags — both stay orange/yellow through 85!",
                mats = {
                    { itemId = 2997, name = "Bolt of Woolen Cloth", perCraft = 2 },
                    { itemId = 2321, name = "Fine Thread", perCraft = 2, vendorCost = 100 },
                } },
          } },

        { kind = "bracket", fromSkill = 85, toSkill = 125, charLvl = { 18, 24 },
          headerNote = "|cSLG_WARN_85-125 (ORANGE WOOL CRAFTS & EARLY SILK BOLTS!):|r",
          milestone = "Pearl-clasped Cloak (yel 95) -> Heavy Woolen Cloak (yel 105) -> EQUIP Double-stitched Woolen Shoulders (yel 110, +4 Sta/+4 SP) & Spidersilk Boots (trainable at trainer!)!",
          recipes = {
              { kind = "vendor", faction = "Alliance", name = "Pattern: Greater Adept's Robe", skill = 90, itemId = 6275, npc = "Micha Yance", zone = "Hillsbrad Foothills", x = 49.0, y = 55.1, limited = true, note = "+4 Int/+4 Spi" },
              { kind = "vendor", faction = "Horde",    name = "Pattern: Greater Adept's Robe", skill = 90, itemId = 6275, npc = "Borya", zone = "Orgrimmar", x = 63.0, y = 51.2, limited = true, note = "+4 Int/+4 Spi" },
              { kind = "vendor", name = "Pattern: Stylish Blue Shirt", skill = 95, itemId = 6390, npc = "Narkk", zone = "Stranglethorn Vale", x = 28.2, y = 74.4, limited = true },
              { kind = "drop", name = "Pattern: Phoenix Gloves / Pants", skill = 100, itemId = 4348, source = "World Drop L18-28", note = "+9 Fire SP" },
          },
          farm = {
              Alliance = {
                  { zone = "Wetlands", x = 47.5, y = 46.5, radius = 55, short = "Dragonmaw Orcs", note = "Dragonmaw Orcs (L22-26 melee) — drops both Wool & early Silk + silver!" },
                  { zone = "Wetlands", x = 61.6, y = 73.0, radius = 55, short = "Mosshide Gnolls", note = "Mosshide Gnolls (L20-22 melee) — fast Wool Cloth + AoE XP!" },
                  { zone = "Duskwood", x = 18.0, y = 42.0, radius = 55, short = "Raven Hill", note = "Raven Hill Undead & Worgen (L24-29) — steady Silk + Wool!" },
                  { zone = "Duskwood", x = 22.0, y = 70.7, radius = 55, short = "Defias/Worgen", note = "Defias Night Runners & Nightbane Worgen (L20-23) — fast Wool!" },
                  { zone = "Thousand Needles", x = 32.0, y = 36.0, radius = 55, short = "Galak Centaur", note = "Galak Centaur & Grimtotem (L25-30, Kalimdor) — steady Silk!" },
              },
              Horde = {
                  { zone = "Hillsbrad Foothills", x = 78.7, y = 43.5, radius = 55, short = "Durnholde", note = "Durnholde Keep Syndicate (L24-28 melee) — drops Wool & Silk!" },
                  { zone = "The Barrens", x = 44.5, y = 80.5, radius = 55, short = "Bristlebacks", note = "Southern Barrens Bristleback Quilboars (L18-22) — fast Wool!" },
                  { zone = "Thousand Needles", x = 32.0, y = 36.0, radius = 55, short = "Galak Centaur", note = "Galak Centaur camps (L25-30, Kalimdor) — fast Silk!" },
                  { zone = "Stonetalon Mountains", x = 64.0, y = 56.0, radius = 55, short = "Venture Co.", note = "Windshear Crag Venture Co. (L19-23, Kalimdor) — Wool + early Silk!" },
              },
          },
          options = {
              { name = "Pearl-clasped Cloak (85-95) -> Heavy Woolen Cloak (95-105) -> Double-stitched Woolen Shoulders (105-125)", crafts = 44, tip = "100% orange/yellow on WoW Forever! Equip 1x Double-stitched Woolen Shoulders (+4 Sta, +4 SP) & Reinforced Woolen Shoulders (120) — Spidersilk Boots are trainable at the trainer too!",
                mats = {
                    { itemId = 2997, name = "Bolt of Woolen Cloth", perCraft = 3 },
                    { itemId = 2321, name = "Fine Thread", perCraft = 2, vendorCost = 100 },
                } },
              { name = "Bolt of Silk Cloth (100-120) -> Reinforced Woolen Shoulders (120-125)", crafts = 30, tip = "Bolt of Silk Cloth turns yellow at 110 and grey at 120 on WoW Forever — weave Silk early if you already have Silk Cloth!",
                produces = { itemId = 4305, perCraft = 1 },
                mats = { { itemId = 4306, name = "Silk Cloth", perCraft = 4 } } },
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

        { kind = "bracket", fromSkill = 125, toSkill = 150, charLvl = { 23, 30 },
          headerNote = "|cSLG_WARN_125-150 (AZURE SILK SET & MAGEWEAVE BOLTS!):|r",
          milestone = "EQUIP trainer-learned Spidersilk Boots (yel 125), Azure Silk Pants (yel 135, +10 Frost SP), Azure Silk Hood (yel 130, +8 Int), & Azure Silk Vest (yel 145, +7 Frost SP)!",
          recipes = {
              { kind = "vendor", faction = "Alliance", name = "Pattern: Enchanter's Cowl", skill = 130, itemId = 14630, npc = "Dalria", zone = "Ashenvale", x = 35.1, y = 52.1, limited = true, note = "+8 Int/+9 Spi" },
              { kind = "vendor", faction = "Horde",    name = "Pattern: Enchanter's Cowl", skill = 130, itemId = 14630, npc = "Millie Gregorian", zone = "Undercity", x = 70.6, y = 30.1, limited = true, note = "+8 Int/+9 Spi" },
              { kind = "vendor", faction = "Alliance", name = "Pattern: Azure Silk Cloak", skill = 140, itemId = 7089, npc = "Neal Allen", zone = "Wetlands", x = 10.7, y = 56.8, limited = true, note = "grab right in Menethil!" },
              { kind = "vendor", faction = "Horde",    name = "Pattern: Azure Silk Cloak", skill = 140, itemId = 7089, npc = "Jun'ha", zone = "Arathi Highlands", x = 72.7, y = 36.5, limited = true },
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
              { name = "Azure Silk Hood / Pants (125-140) -> Azure Silk Vest / Formal White Shirt (140-150)", crafts = 28, tip = "All trainer-learned on WoW Forever! Equip Azure Silk Pants (+10 Frost SP), Hood (+8 Int), & Vest (+7 Frost SP), and weave Silk Cloth into Bolts as needed!",
                mats = {
                    { itemId = 4305, name = "Bolt of Silk Cloth", perCraft = 3 },
                    { itemId = 2321, name = "Fine Thread", perCraft = 2, vendorCost = 100 },
                } },
              { name = "Bolt of Mageweave (135-150)", crafts = 22, tip = "Bolt of Mageweave turns yellow at 145 and grey at 150 on WoW Forever — weave Mageweave Bolts early and save them for 185-215!",
                produces = { itemId = 4339, perCraft = 1 },
                mats = { { itemId = 4338, name = "Mageweave Cloth", perCraft = 5 } } },
          } },

        { kind = "bracket", fromSkill = 150, toSkill = 205, charLvl = { 28, 40 },
          headerNote = "|cSLG_WARN_150-205 (CRIMSON SILK -> BLACK MAGEWEAVE & DREAMWEAVE!):|r",
          milestone = "EQUIP trainer-learned Robe of Power & Dreamweave Gloves/Vest (yel 205, +18 SP each!)!",
          recipes = {
              { kind = "vendor", faction = "Alliance", name = "Pattern: Tuxedo Jacket", skill = 140, itemId = 10326, npc = "Outfitter Eric", zone = "Ironforge", x = 43.2, y = 29.3, limited = true },
              { kind = "vendor", faction = "Horde",    name = "Pattern: Tuxedo Jacket", skill = 140, itemId = 10326, npc = "Millie Gregorian", zone = "Undercity", x = 70.6, y = 30.1, limited = true },
              { kind = "vendor", name = "Pattern: Crimson Silk Shoulders", skill = 155, itemId = 7084, npc = "Narkk", zone = "Stranglethorn Vale", x = 28.2, y = 74.4, limited = true },
              { kind = "vendor", name = "Pattern: Crimson Silk Robe", skill = 170, itemId = 7088, npc = "Narkk", zone = "Stranglethorn Vale", x = 28.2, y = 74.4, limited = true },
              { kind = "drop", name = "Pattern: Red Mageweave Vest", skill = 180, itemId = 10300, source = "World Drop L35-45", note = "great skill-up + DE!" },
          },
          farm = {
              { zone = "Arathi Highlands", x = 26.0, y = 62.0, radius = 55, short = "Stromgarde", note = "Stromgarde Syndicate (L31-36) — dense Silk + early Mageweave (or SM Library/Armory!)!" },
              { zone = "Stranglethorn Vale", x = 35.0, y = 24.0, radius = 55, short = "Kurzen/Trolls", note = "Kurzen Rebels & Bloodscalp Trolls (L30-35) — fast Silk!" },
              { zone = "Badlands", x = 42.0, y = 26.0, radius = 55, short = "Shadowforge", note = "Angor Fortress Shadowforge Dwarves (L38-42, EK) — Silk + Mageweave!" },
              { zone = "Tanaris", x = 62.5, y = 34.5, radius = 60, short = "Wastewanders", note = "Wastewander Bandits (L40-44 melee) — fast Mageweave + gold (or Zul'Farrak AoE!)!" },
              { zone = "Desolace", x = 71.0, y = 75.1, radius = 55, short = "Centaur", note = "Magram / Gelkis Centaur (L32-36, Kalimdor) — Silk + early Mageweave!" },
              { zone = "Feralas", x = 72.0, y = 56.0, radius = 55, short = "Woodpaw Gnolls", note = "Woodpaw Gnolls (L41-45, Kalimdor) — pure melee Mageweave!" },
          },
          options = {
              { name = "Crimson Silk Belt (150-165) -> Crimson Silk Vest (165-180) -> Black Mageweave Vest/Leggings (180-205)", crafts = 60, tip = "100% trainer orange/yellow on WoW Forever! Crimson Silk Belt (yel 160), Vest (yel 170), Black Mageweave Vest/Leggings (yel 185), Black Mageweave Gloves (yel 195), & Dreamweave Gloves/Vest (yel 205)!",
                mats = {
                    { itemId = 4305, name = "Bolt of Silk Cloth", perCraft = 3 },
                    { itemId = 4291, name = "Silken Thread", perCraft = 2, vendorCost = 500 },
                } },
              { name = "Small Silk Pack (150-165) -> Black Silk Pack (165-190) -> Mageweave Bag (190-205)", crafts = 55, tip = "Useful bags that sell back on AH — Small Silk Pack (grey 175) -> Black Silk Pack (grey 200) -> Mageweave Bag (yel 205, grey 235)!",
                mats = {
                    { itemId = 4339, name = "Bolt of Mageweave", perCraft = 4 },
                    { itemId = 4291, name = "Silken Thread", perCraft = 2, vendorCost = 500 },
                } },
          } },

        { kind = "bracket", fromSkill = 205, toSkill = 215, charLvl = { 38, 46 },
          headerNote = "|cSLG_WARN_205-215 (RUNECLOTH BOLTS OR DREAMWEAVE / MAGEWEAVE BAGS!):|r",
          milestone = "Bolt of Runecloth turns grey at 215 on WoW Forever — weave your Runecloth into Bolts right here and save them for 215-300!",
          farm = {
              { zone = "Western Plaguelands", x = 50.5, y = 78.5, radius = 60, short = "Sorrow Hill", note = "Sorrow Hill Undead (L51-55, EK) — fast Runecloth + gold!" },
              { zone = "Felwood", x = 40.0, y = 56.0, radius = 55, short = "Jadefire Satyrs", note = "Jadefire Satyrs (L50-55, Kalimdor) — Runecloth + Felcloth!" },
              { zone = "The Hinterlands", x = 62.0, y = 65.0, radius = 55, short = "Vilebranch Trolls", note = "Vilebranch Trolls (L45-50, EK) — Mageweave + early Runecloth!" },
              { zone = "Tanaris", x = 62.5, y = 34.5, radius = 60, short = "Wastewanders", note = "Wastewander Bandits (L40-44 melee) — fast Mageweave (or Zul'Farrak AoE!)!" },
              { zone = "Feralas", x = 72.0, y = 56.0, radius = 55, short = "Woodpaw Gnolls", note = "Woodpaw Gnolls (L41-45, Kalimdor) — pure melee Mageweave!" },
          },
          options = {
              { name = "Bolt of Runecloth (205-215)", crafts = 18, tip = "Bolt of Runecloth turns yellow at 210 and grey at 215 on WoW Forever — save every Bolt for 215-300!",
                produces = { itemId = 14048, perCraft = 1 },
                mats = { { itemId = 14047, name = "Runecloth", perCraft = 5 } } },
              { name = "Black Mageweave Headband / Dreamweave Gloves & Vest / Mageweave Bag", crafts = 14, tip = "All yellow at 205 (grey 235) — uses Mageweave Bolts ALREADY in your bags!",
                mats = {
                    { itemId = 4339, name = "Bolt of Mageweave", perCraft = 3 },
                    { itemId = 4291, name = "Silken Thread", perCraft = 2, vendorCost = 500 },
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

        { kind = "bracket", fromSkill = 215, toSkill = 265, charLvl = { 44, 54 },
          headerNote = "|cSLG_WARN_215-265 (DREAMWEAVE CIRCLET & RUNECLOTH BELT / BAG / GLOVES!):|r",
          milestone = "EQUIP Dreamweave Circlet (yel 220, +21 SP) & craft Runecloth Bag (14-slot, sk 215) -> Runecloth Gloves (yel 245) -> Runecloth Boots (yel 250)!",
          farm = {
              { zone = "Western Plaguelands", x = 50.5, y = 78.5, radius = 60, short = "Sorrow Hill", note = "Sorrow Hill Undead / Scarlet Crusade (L51-56, EK) — fast Runecloth + gold!" },
              { zone = "Azshara", x = 54.0, y = 28.0, radius = 55, short = "Blood Elves", note = "Legash / Blood Elf camps (L52-55, Kalimdor) — great Runecloth!" },
              { zone = "Winterspring", x = 64.0, y = 40.0, radius = 55, short = "Winterfall", note = "Winterfall Furbolgs (L55-59, Kalimdor) — Runecloth + Firewater!" },
              { zone = "Eastern Plaguelands", x = 75.1, y = 71.5, radius = 55, short = "Tyr's Hand", note = "Tyr's Hand / Corin's Crossing (L55-60, EK)!" },
              { zone = "Felwood", x = 40.0, y = 56.0, radius = 55, short = "Jadefire Satyrs", note = "Jadefire Satyrs (L50-55, Kalimdor) — Runecloth + Felcloth!" },
          },
          recipes = {
              { kind = "vendor", name = "Pattern: Runecloth Bag", skill = 215, itemId = 14468, npc = "Qia", zone = "Winterspring", x = 61.2, y = 37.2, limited = true },
              { kind = "vendor", name = "Pattern: Mooncloth", skill = 230, itemId = 14526, npc = "Qia", zone = "Winterspring", x = 61.2, y = 37.2, note = "4-day gold cooldown!" },
              { kind = "drop", name = "Pattern: Cindercloth Vest / Pants", skill = 215, itemId = 14471, source = "Searing Gorge / BRD Drops", note = "+27 Fire SP" },
          },
          options = {
              { name = "Runecloth Belt (215-235) -> Runecloth Gloves (235-250) -> Runecloth Boots (250-265)", crafts = 55, tip = "All orange/yellow on WoW Forever (Belt yel 225, Gloves yel 245, Boots yel 250)! Disenchant extras for Illusion Dust.",
                mats = {
                    { itemId = 14048, name = "Bolt of Runecloth", perCraft = 3 },
                    { itemId = 14341, name = "Rune Thread", perCraft = 1, vendorCost = 5000 },
                } },
              { name = "Runecloth Bag (215-245, 14-slot) -> Runecloth Boots (245-265)", crafts = 55, tip = "Runecloth Bag (Qia in Everlook, sk 215, grey 260 on Forever) sells back well on AH!",
                mats = {
                    { itemId = 14048, name = "Bolt of Runecloth", perCraft = 5 },
                    { itemId = 8170,  name = "Rugged Leather", perCraft = 2 },
                    { itemId = 14341, name = "Rune Thread", perCraft = 1, vendorCost = 5000 },
                } },
          } },

        { kind = "bracket", fromSkill = 265, toSkill = 300, charLvl = { 54, 60 },
          headerNote = "|cSLG_WARN_265-300 (FINAL PUSH — RUNECLOTH SHOULDERS, MOONCLOTH & PRE-BiS!):|r",
          milestone = "Runecloth Shoulders (yel 275, grey 305), Mooncloth Bag (sk 255, yel 270), Felcloth Gloves (+33 Shadow SP), & Robe of the Archmage!",
          farm = {
              { zone = "Western Plaguelands", x = 50.5, y = 78.5, radius = 60, short = "Sorrow Hill", note = "Sorrow Hill Undead / Scarlet Crusade (L51-56, EK) — fast Runecloth + gold!" },
              { zone = "Eastern Plaguelands", x = 75.1, y = 71.5, radius = 55, short = "Tyr's Hand", note = "Tyr's Hand / Corin's Crossing (L55-60, EK) — rich Runecloth + gold!" },
              { zone = "Winterspring", x = 64.0, y = 40.0, radius = 55, short = "Winterfall", note = "Winterfall Furbolgs (L55-59, Kalimdor) — Runecloth + Firewater!" },
              { zone = "Azshara", x = 54.0, y = 28.0, radius = 55, short = "Blood Elves", note = "Legash / Blood Elf camps (L52-55, Kalimdor) — great Runecloth!" },
              { zone = "Felwood", x = 40.0, y = 56.0, radius = 55, short = "Jadefire Satyrs", note = "Jadefire Satyrs (L50-55, Kalimdor) — Runecloth + Felcloth!" },
          },
          recipes = {
              { kind = "drop", name = "Pattern: Mooncloth Bag", skill = 255, itemId = 14499, source = "World Drop L52-60", note = "16-slot bag!" },
              { kind = "drop", name = "Pattern: Robe of the Archmage", skill = 295, itemId = 14513, source = "Firebrand Pyromancer (LBRS)", note = "Mage pre-BiS!" },
          },
          options = {
              { name = "Runecloth Headband (265-275) -> Runecloth Shoulders (275-295) -> Mooncloth Boots / Felcloth Gloves (295-300)", crafts = 42, tip = "Runecloth Shoulders stay yellow to 275 & green to 305 on WoW Forever — finish 295-300 on orange Mooncloth Boots/Vest or Felcloth Gloves!",
                mats = {
                    { itemId = 14048, name = "Bolt of Runecloth", perCraft = 4 },
                    { itemId = 14341, name = "Rune Thread", perCraft = 1, vendorCost = 5000 },
                } },
              { name = "Mooncloth (265-285) / Mooncloth Bag (265-295) -> Mooncloth Boots (295-300)", crafts = 38, tip = "Mooncloth & Mooncloth Bag stay yellow/green all the way to 300 on Forever!",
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
              { kind = "drop", name = "Formula: Enchant Chest - Minor Intellect", skill = 20, itemId = 6342, source = "World Drop L5-18" },
              { kind = "drop", name = "Formula: Enchant Bracer - Minor Spirit", skill = 60, itemId = 6344, source = "World Drop L10-20" },
          },
          options = {
              { name = "{spell:7418|Enchant Bracer - Minor Health} (1-20) -> {spell:7420|Enchant Chest - Minor Health} (20-75)", crafts = 78, tip = "Bracer - Minor Health turns grey at 25 on Forever — switch to Chest - Minor Health (1x Strange Dust, orange straight to 70, yellow to 75)!",
                mats = { { itemId = 10940, name = "Strange Dust", perCraft = 1 } } },
              { name = "Lesser Magic Wand (10-75) / {spell:7443|Enchant Chest - Minor Mana} (20-75)", crafts = 40, tip = "Lesser Magic Wand stays orange straight to 75 on Forever — great for using Lesser Magic Essences from disenchanting!",
                mats = { { itemId = 10938, name = "Lesser Magic Essence", perCraft = 1 } } },
              { name = "{spell:7420|Enchant Chest - Minor Health} (20-75)", crafts = 78,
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
              { kind = "drop", name = "Formula: Enchant Chest - Lesser Intellect", skill = 80, itemId = 6346, source = "World Drop L12-22" },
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
              { kind = "drop", name = "Formula: Enchant Cloak - Minor Agility", skill = 110, itemId = 11039, source = "World Drop L18-28", note = "1x Lesser Astral!" },
              { kind = "drop", name = "Formula: Enchant Boots - Minor Agility", skill = 125, itemId = 6377, source = "World Drop L18-28" },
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
              { kind = "drop", name = "Formula: Enchant Weapon - Lesser Beastslayer", skill = 175, itemId = 11164, source = "World Drop L25-35" },
          },
          options = {
              { name = "{spell:13501|Enchant Bracer - Lesser Stamina} (130) -> {spell:13640|Enchant Chest - Greater Stamina} (160)", crafts = 35, tip = "100% trainer Soul Dust path (2x Soul Dust -> 3x Soul Dust)!",
                mats = { { itemId = 11083, name = "Soul Dust", perCraft = 2 } } },
              { name = "{spell:7863|Enchant Boots - Minor Stamina} (125) -> {spell:13501|Enchant Bracer - Lesser Stamina} (130)", crafts = 35,
                mats = { { itemId = 10940, name = "Strange Dust", perCraft = 8 } } },
              { name = "{spell:7859|Enchant Bracer - Lesser Spirit} (135-150) -> {spell:13501|Enchant Bracer - Lesser Stamina} (150-165)", crafts = 35, tip = "Chest - Stamina turns grey at 160 — switch to Bracer - Lesser Stamina (2x Soul Dust) once Lesser Spirit turns green!",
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
          milestone = "Enchant Boots - Minor Speed (trainable at trainer on Forever — permanent +8% run speed!) & Bracer - Intellect/Strength!",
          recipes = {
              { kind = "vendor", faction = "Alliance", name = "Formula: Enchant Bracer - Greater Stamina", skill = 245, itemId = 11225, npc = "Mythrin'dir", zone = "Darnassus", x = 60.7, y = 19.3, limited = true },
              { kind = "vendor", faction = "Horde",    name = "Formula: Enchant Bracer - Greater Stamina", skill = 245, itemId = 11225, npc = "Daniel Bartlett", zone = "Undercity", x = 64.2, y = 37.5, limited = true },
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
              { kind = "vendor", name = "Formula: Lesser Mana Oil", skill = 250, itemId = 20754, npc = "Kania", zone = "Silithus", x = 52.0, y = 39.2 },
              { kind = "drop", name = "Formula: Enchant Gloves - Riding Skill", skill = 250, itemId = 11226, source = "World Drop L45-55", note = "+2% mount speed!" },
          },
          options = {
              { name = "Enchant Bracer - Greater Stamina (245-260) -> {spell:20020|Enchant Boots - Greater Stamina} (260-275) -> Enchant Shield - Greater Stamina (265-285)", crafts = 40, tip = "100% Dream Dust path — stays orange/yellow all the way from 250 to 285!",
                mats = { { itemId = 11176, name = "Dream Dust", perCraft = 5 } } },
              { name = "{spell:13858|Enchant Chest - Superior Stamina} (250-265) -> Enchant Shield - Greater Stamina (265-285)", crafts = 40, tip = "Chest - Superior Stamina turns grey at 270 — switch to Shield - Greater Stamina (or Boots - Greater Stamina) at 265!",
                mats = { { itemId = 11137, name = "Vision Dust", perCraft = 6 } } },
              { name = "Lesser Mana Oil (250-265) -> Enchant Shield - Greater Stamina (265-285)", crafts = 40, tip = "Lesser Mana Oil (Kania in Silithus) turns grey at 270 — craft to 265, then finish 265-285 with Shield - Greater Stamina!",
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
              { kind = "vendor", name = "Formula: Runed Arcanite Rod", skill = 290, itemId = 16243, npc = "Lorelae Wintersong", zone = "Moonglade", x = 48.3, y = 40.1, note = "required for 300 enchants!" },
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
              { name = "Elixir of Minor Agility / Swiftness (60-90) -> Elixir of Wisdom (90-110)", crafts = 55, tip = "Elixir of Wisdom unlocks at 90 (stays orange to 120!) — use Minor Agility / Minor Mana / Swiftness Potion from 60 to 90 first!",
                mats = {
                    { itemId = 785,  name = "Mageroyal", perCraft = 1 },
                    { itemId = 2450, name = "Briarthorn", perCraft = 2 },
                    { itemId = 3371, name = "Empty Vial", perCraft = 1, vendorCost = 5 },
                } },
              { name = "Elixir of Minor Agility (60-80) -> Blackmouth Oil (80-100) -> Water Breathing (90-110)", crafts = 55, tip = "Blackmouth Oil unlocks at 80 and turns grey at 110 — save the Oil for Elixir of Water Breathing (90) / Free Action Potion!",
                produces = { itemId = 6370, perCraft = 1 },
                mats = {
                    { itemId = 6358, name = "Oily Blackmouth", perCraft = 2 },
                    { itemId = 3371, name = "Empty Vial", perCraft = 1, vendorCost = 5 },
                } },
              { name = "Elixir of Water Breathing (90-110) / Swim Speed Potion (100-110)", crafts = 35, tip = "Uses Blackmouth Oil ALREADY in your bags once you hit 90!",
                mats = {
                    { itemId = 6370, name = "Blackmouth Oil", perCraft = 2 },
                    { itemId = 3820, name = "Stranglekelp", perCraft = 1 },
                    { itemId = 3371, name = "Empty Vial", perCraft = 1, vendorCost = 5 },
                } },
              { name = "Elixir of Minor Agility (60-95) -> Elixir of Wisdom (95-110)", crafts = 55, tip = "Minor Agility turns green at 95 and grey at 110 — switch to Elixir of Wisdom at 90-95!",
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
          },
          options = {
              { name = "Elixir of Wisdom (110-130) -> Fire Oil (130-150) -> Elixir of Firepower (140-155)", crafts = 50, tip = "Elixir of Wisdom stays orange to 120 & yellow to 135 — then Fire Oil unlocks at 130 (grey at 160)! Save Fire Oil for Elixir of Firepower!",
                produces = { itemId = 6371, perCraft = 1 },
                mats = {
                    { itemId = 6359, name = "Firefin Snapper", perCraft = 2 },
                    { itemId = 3371, name = "Empty Vial", perCraft = 1, vendorCost = 5 },
                } },
              { name = "Elixir of Firepower (140-155) / Free Action Potion (150-155, from Oils in bags)", crafts = 22, tip = "Uses Fire Oil ALREADY in your bags once you hit 140!",
                mats = {
                    { itemId = 6371, name = "Fire Oil", perCraft = 2 },
                    { itemId = 3356, name = "Kingsblood", perCraft = 1 },
                    { itemId = 3372, name = "Leaded Vial", perCraft = 1, vendorCost = 40 },
                } },
              { name = "Elixir of Wisdom (110-120) -> Lesser Mana Potion (120-155)", crafts = 50, tip = "Craft Elixir of Wisdom to 120, then Lesser Mana Potion (orange to 145, yellow to 155)!",
                mats = {
                    { itemId = 785,  name = "Mageroyal", perCraft = 1 },
                    { itemId = 3820, name = "Stranglekelp", perCraft = 1 },
                    { itemId = 3371, name = "Empty Vial", perCraft = 1, vendorCost = 5 },
                } },
              { name = "Elixir of Wisdom (110-130) -> Elixir of Defense (130-155)", crafts = 50, tip = "Elixir of Defense unlocks at 130 and stays orange all the way to 160!",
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

        { kind = "bracket", fromSkill = 155, toSkill = 185, charLvl = { 30, 38 },
          headerNote = "|cSLG_WARN_155-185 (EXPERT PT 1 — MANA POTIONS & FIREPOWER):|r",
          milestone = "Mana Potion (160) & Elixir of Firepower (140-185) — all orange/yellow straight to 185!",
          farm = {
              { zone = "Arathi Highlands", x = 48.0, y = 52.0, radius = 60, short = "Herbs", note = "Kingsblood, Goldthorn & Wild Steelbloom loop!" },
              { zone = "Stranglethorn Vale", x = 36.0, y = 42.0, radius = 60, short = "Herbs", note = "Dense Kingsblood, Goldthorn & Stranglekelp!" },
              { zone = "Swamp of Sorrows", x = 54.0, y = 48.0, radius = 60, short = "Herbs", note = "Kingsblood, Goldthorn & Fadeleaf loop!" },
              { zone = "Feralas", x = 58.0, y = 48.0, radius = 60, short = "Herbs", note = "Goldthorn, Kingsblood & Khadgar's Whisker (Kalimdor)!" },
          },
          recipes = {
              { kind = "vendor", name = "Recipe: Nature Protection Potion", skill = 190, itemId = 6057, npc = "Glyx Brewright", zone = "Stranglethorn Vale", x = 28.0, y = 78.0, limited = true },
              { kind = "vendor", name = "Recipe: Frost Oil", skill = 200, itemId = 14634, npc = "Bro'kin", zone = "Alterac Mountains", x = 38.3, y = 38.8, limited = true },
          },
          options = {
              { name = "Elixir of Defense (155-160) -> Mana Potion (160-185)", crafts = 35, tip = "Mana Potion unlocks at 160 and stays orange all the way to 185!",
                mats = {
                    { itemId = 3820, name = "Stranglekelp", perCraft = 1 },
                    { itemId = 3356, name = "Kingsblood", perCraft = 1 },
                    { itemId = 3372, name = "Leaded Vial", perCraft = 1, vendorCost = 40 },
                } },
              { name = "Elixir of Firepower (155-185, from Fire Oil in bags)", crafts = 35, tip = "Uses Fire Oil ALREADY in your bags — stops cleanly at 185 before turning grey at 190!",
                mats = {
                    { itemId = 6371, name = "Fire Oil", perCraft = 2 },
                    { itemId = 3356, name = "Kingsblood", perCraft = 1 },
                    { itemId = 3372, name = "Leaded Vial", perCraft = 1, vendorCost = 40 },
                } },
          } },

        { kind = "bracket", fromSkill = 185, toSkill = 215, charLvl = { 34, 42 },
          headerNote = "|cSLG_WARN_185-215 (EXPERT PT 2 — AGILITY, GREATER DEFENSE & GREATER MANA):|r",
          milestone = "Elixir of Agility (185), Elixir of Greater Defense (195), & Greater Mana Potion (205)!",
          farm = {
              { zone = "Stranglethorn Vale", x = 36.0, y = 42.0, radius = 60, short = "Herbs", note = "Dense Goldthorn, Kingsblood & Stranglekelp!" },
              { zone = "Arathi Highlands", x = 48.0, y = 52.0, radius = 60, short = "Herbs", note = "Goldthorn, Wild Steelbloom & Khadgar's Whisker!" },
              { zone = "Swamp of Sorrows", x = 54.0, y = 48.0, radius = 60, short = "Herbs", note = "Goldthorn, Khadgar's Whisker & Fadeleaf!" },
              { zone = "Feralas", x = 58.0, y = 48.0, radius = 60, short = "Herbs", note = "Goldthorn & Khadgar's Whisker (Kalimdor)!" },
          },
          recipes = {
              { kind = "drop", name = "Recipe: Invisibility Potion", skill = 235, itemId = 9295, source = "World Drop L35-48" },
          },
          options = {
              { name = "Elixir of Agility (185-215, Stranglekelp + Goldthorn)", crafts = 35, tip = "Orange 185-210 and yellow 210-215 — sells fast to Rogues/Hunters!",
                mats = {
                    { itemId = 3820, name = "Stranglekelp", perCraft = 1 },
                    { itemId = 3821, name = "Goldthorn", perCraft = 1 },
                    { itemId = 3372, name = "Leaded Vial", perCraft = 1, vendorCost = 40 },
                } },
              { name = "Elixir of Agility (185-195) -> Elixir of Greater Defense (195-215)", crafts = 35, tip = "Elixir of Greater Defense unlocks at 195 and stays orange past 215!",
                mats = {
                    { itemId = 3355, name = "Wild Steelbloom", perCraft = 1 },
                    { itemId = 3821, name = "Goldthorn", perCraft = 1 },
                    { itemId = 3372, name = "Leaded Vial", perCraft = 1, vendorCost = 40 },
                } },
              { name = "Mana Potion (185-205) -> Greater Mana Potion / Oil of Immolation (205-215)", crafts = 35, tip = "Mana Potion stays yellow/green to 205, then Greater Mana Potion & Oil of Immolation unlock at 205!",
                mats = {
                    { itemId = 3358, name = "Khadgar's Whisker", perCraft = 1 },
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
              { kind = "vendor", faction = "Alliance", name = "Recipe: Superior Mana Potion", skill = 260, itemId = 13477, npc = "Ulthir", zone = "Darnassus", x = 55.6, y = 24.4, limited = true },
              { kind = "vendor", faction = "Horde",    name = "Recipe: Superior Mana Potion", skill = 260, itemId = 13477, npc = "Algernon", zone = "Undercity", x = 51.8, y = 74.6, limited = true },
          },
          options = {
              { name = "Catseye Elixir (215-230) -> Elixir of Detect Undead (230-265)", crafts = 55, tip = "Catseye Elixir turns grey at 250 — switch to Elixir of Detect Undead (1x Arthas' Tears, trainer at 230) or Greater Intellect at 235!",
                mats = {
                    { itemId = 8836, name = "Arthas' Tears", perCraft = 1 },
                    { itemId = 3372, name = "Leaded Vial", perCraft = 1, vendorCost = 40 },
                } },
              { name = "Elixir of Greater Defense (215-235) -> Elixir of Greater Intellect (235-265)", crafts = 55, tip = "Greater Intellect unlocks at 235 and stays orange to 260 / yellow to 272!",
                mats = {
                    { itemId = 8839, name = "Blindweed", perCraft = 1 },
                    { itemId = 3358, name = "Khadgar's Whisker", perCraft = 1 },
                    { itemId = 8925, name = "Crystal Vial", perCraft = 1, vendorCost = 500 },
                } },
              { name = "Greater Mana Potion (215-240) -> Elixir of Greater Agility (240-265)", crafts = 55, tip = "Greater Agility unlocks at 240 (1x Sungrass + 1x Goldthorn) and stays orange straight to 265!",
                mats = {
                    { itemId = 8838, name = "Sungrass", perCraft = 1 },
                    { itemId = 3821, name = "Goldthorn", perCraft = 1 },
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
              { kind = "vendor", name = "Recipe: Transmute Arcanite", skill = 275, itemId = 12958, npc = "Alchemist Pestlezugg", zone = "Tanaris", x = 50.9, y = 27.0, note = "daily gold cooldown!" },
              { kind = "vendor", name = "Recipe: Major Mana Potion", skill = 295, itemId = 13501, npc = "Magnus Frostwake", zone = "Western Plaguelands", x = 68.1, y = 77.6 },
              { kind = "drop", name = "Recipe: Elixir of the Mongoose", skill = 280, itemId = 13491, source = "Jadefire Satyrs (Felwood)", note = "raid BiS melee!" },
              { kind = "drop", name = "Recipe: Greater Fire Protection Potion", skill = 290, itemId = 13494, source = "Firebrand Pyromancer (LBRS)" },
          },
          options = {
              { name = "Superior Mana Potion (265-285) -> Greater Arcane Elixir / Major Mana Potion (285-300)", crafts = 40, tip = "Superior Mana Potion (recipe from Ulthir in Darnassus / Algernon in Undercity) is orange to 285 & yellow to 297 — finish 285-300 with Greater Arcane Elixir (285) or Major Mana Potion (295)!",
                mats = {
                    { itemId = 8838, name = "Sungrass", perCraft = 2 },
                    { itemId = 8839, name = "Blindweed", perCraft = 2 },
                    { itemId = 8925, name = "Crystal Vial", perCraft = 1, vendorCost = 500 },
                } },
              { name = "Elixir of the Sages (270-300) / Major Mana Potion (295-300)", crafts = 40, tip = "Elixir of the Sages (1x Dreamfoil + 2x Plaguebloom, 270-300) or Major Mana Potion (Magnus Frostwake at 295)!",
                recipeItem = "Recipe: Major Mana Potion", recipeItemId = 13480, recipeCost = 40000,
                vendor = { npc = "Magnus Frostwake", zone = "Western Plaguelands", x = 68.1, y = 77.6, note = "Caer Darrow" },
                mats = {
                    { itemId = 13463, name = "Dreamfoil", perCraft = 3 },
                    { itemId = 13467, name = "Icecap", perCraft = 2 },
                    { itemId = 8925,  name = "Crystal Vial", perCraft = 1, vendorCost = 500 },
                } },
              { name = "Superior Mana Potion (265-280) -> Elixir of the Mongoose (280-300)", crafts = 40, tip = "Elixir of the Mongoose unlocks at 280 and stays orange all the way to 300!",
                mats = {
                    { itemId = 13465, name = "Mountain Silversage", perCraft = 2 },
                    { itemId = 13466, name = "Plaguebloom", perCraft = 2 },
                    { itemId = 8925,  name = "Crystal Vial", perCraft = 1, vendorCost = 500 },
                } },
          } },
    },
})
