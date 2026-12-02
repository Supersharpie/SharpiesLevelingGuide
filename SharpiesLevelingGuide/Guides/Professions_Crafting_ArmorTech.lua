-- ============================================================================
-- Sharpie's Leveling Guide — Guides\Professions_Crafting_ArmorTech.lua
-- WoW Forever 1-300 Live AH-Smart Routes: Leatherworking, Blacksmithing, Engineering.
-- Copyright (c) 2026 SuperSharpie. All Rights Reserved.
-- ============================================================================

local _, SLG = ...

-- ============================================================================
-- 4. Leatherworking (1-300 · Live AH-Smart — Hide vs Leather Auto-Picker!)
-- ============================================================================
SLG.Professions:RegisterDynamicGuide({
    id = "prof_leatherworking",
    name = "Leatherworking (1-300 · Live AH-Smart)",
    profName = "Leatherworking",
    group = "WoW Forever Professions",
    subgroup = "Primary Crafting (1-300)",
    minLevel = 1, maxLevel = 60,
    entries = {
        { kind = "step", faction = "Alliance", step = {
            target = "Simon Tanner",
            notes = { "Talk to |cSLG_NPC_Simon Tanner|r in Stormwind Old Town (or |cSLG_NPC_Fimble Finespindle|r in Ironforge 40.2, 33.7) to learn |cSLG_WARN_Apprentice Leatherworking|r.", "TIP: Check your trainer for WoW Forever's Tanning Rack camp workstation & buffed leveling armor!" },
            waypoints = { { zone = "Stormwind City", x = 71.7, y = 63.0 } },
            actions = { { type = "skill", prof = "Leatherworking", maxRank = 75, text = "Learn Apprentice Leatherworking" } },
        } },
        { kind = "step", faction = "Horde", step = {
            target = "Karolek",
            notes = { "Talk to |cSLG_NPC_Karolek|r in Orgrimmar The Drag (or |cSLG_NPC_Una|r in Thunder Bluff 41.5, 42.6) to learn |cSLG_WARN_Apprentice Leatherworking|r.", "TIP: Check your trainer for WoW Forever's Tanning Rack camp workstation & buffed leveling armor!" },
            waypoints = { { zone = "Orgrimmar", x = 62.8, y = 44.1 } },
            actions = { { type = "skill", prof = "Leatherworking", maxRank = 75, text = "Learn Apprentice Leatherworking" } },
        } },

        { kind = "bracket", fromSkill = 1, toSkill = 55,
          headerNote = "|cSLG_WARN_1-55 (APPRENTICE):|r",
          options = {
              { name = "Light Armor Kit (1x Light Leather)", crafts = 60, tip = "Convert Ruined Leather Scraps to Light Leather first (1-35) if cheaper!",
                mats = { { itemId = 2318, name = "Light Leather", perCraft = 1 } } },
              { name = "Light Leather (from 3x Ruined Leather Scraps)", crafts = 60,
                mats = { { itemId = 2934, name = "Ruined Leather Scraps", perCraft = 3 } } },
          } },

        { kind = "step", faction = "Alliance", step = {
            target = "Simon Tanner",
            notes = { "Train |cSLG_WARN_Journeyman Leatherworking (cap 150)|r with |cSLG_NPC_Simon Tanner|r (Stormwind) or Ironforge trainer." },
            waypoints = { { zone = "Stormwind City", x = 71.7, y = 63.0 } },
            actions = { { type = "skill", prof = "Leatherworking", maxRank = 150, text = "Train Journeyman Leatherworking" } },
        } },
        { kind = "step", faction = "Horde", step = {
            target = "Karolek",
            notes = { "Train |cSLG_WARN_Journeyman Leatherworking (cap 150)|r with |cSLG_NPC_Karolek|r (Orgrimmar) or Thunder Bluff trainer." },
            waypoints = { { zone = "Orgrimmar", x = 62.8, y = 44.1 } },
            actions = { { type = "skill", prof = "Leatherworking", maxRank = 150, text = "Train Journeyman Leatherworking" } },
        } },

        { kind = "bracket", fromSkill = 55, toSkill = 100,
          headerNote = "|cSLG_WARN_55-100 (JOURNEYMAN):|r",
          options = {
              { name = "Cured Light Hide (1x Light Hide + 1x Salt)", crafts = 48,
                mats = {
                    { itemId = 783,  name = "Light Hide", perCraft = 1 },
                    { itemId = 4289, name = "Salt", perCraft = 1, vendorCost = 50 },
                } },
              { name = "Embossed Leather Gloves / Handstitched Belt (4x Light Leather)", crafts = 48,
                mats = {
                    { itemId = 2318, name = "Light Leather", perCraft = 4 },
                    { itemId = 2320, name = "Coarse Thread", perCraft = 2, vendorCost = 10 },
                } },
          } },

        { kind = "bracket", fromSkill = 100, toSkill = 150,
          headerNote = "|cSLG_WARN_100-150 (MEDIUM LEATHER / HIDE):|r",
          options = {
              { name = "Cured Medium Hide (1x Medium Hide + 1x Salt)", crafts = 55,
                mats = {
                    { itemId = 4232, name = "Medium Hide", perCraft = 1 },
                    { itemId = 4289, name = "Salt", perCraft = 1, vendorCost = 50 },
                } },
              { name = "Medium Armor Kit -> Dark Leather Boots (4x Medium Leather)", crafts = 55,
                mats = {
                    { itemId = 2319, name = "Medium Leather", perCraft = 4 },
                    { itemId = 2321, name = "Fine Thread", perCraft = 1, vendorCost = 100 },
                } },
          } },

        { kind = "step", faction = "Alliance", step = {
            target = "Telonis",
            notes = { "|cSLG_WARN_EXPERT LEATHERWORKING (CAP 225):|r Train Expert Leatherworking from |cSLG_NPC_Telonis|r in Darnassus (or Ironforge/Stormwind if available on Forever)." },
            waypoints = { { zone = "Darnassus", x = 64.4, y = 21.5 } },
            actions = { { type = "skill", prof = "Leatherworking", maxRank = 225, text = "Train Expert Leatherworking (cap 225)" } },
        } },
        { kind = "step", faction = "Horde", step = {
            target = "Una",
            notes = { "|cSLG_WARN_EXPERT LEATHERWORKING (CAP 225):|r Train Expert Leatherworking from |cSLG_NPC_Una|r in Thunder Bluff!" },
            waypoints = { { zone = "Thunder Bluff", x = 41.5, y = 42.6 } },
            actions = { { type = "skill", prof = "Leatherworking", maxRank = 225, text = "Train Expert Leatherworking (cap 225)" } },
        } },

        { kind = "bracket", fromSkill = 150, toSkill = 205,
          headerNote = "|cSLG_WARN_150-205 (HEAVY LEATHER / HIDE):|r",
          options = {
              { name = "Heavy Armor Kit -> Barbaric Shoulders / Guardian Gloves", crafts = 60,
                mats = {
                    { itemId = 4234, name = "Heavy Leather", perCraft = 5 },
                    { itemId = 2321, name = "Fine Thread", perCraft = 1, vendorCost = 100 },
                } },
              { name = "Cured Heavy Hide (1x Heavy Hide + 3x Salt)", crafts = 60,
                mats = {
                    { itemId = 4235, name = "Heavy Hide", perCraft = 1 },
                    { itemId = 4289, name = "Salt", perCraft = 3, vendorCost = 50 },
                } },
          } },

        { kind = "step", faction = "Alliance", step = {
            target = "Drakk Stonehand",
            notes = { "|cSLG_WARN_ARTISAN LEATHERWORKING (L35+):|r Travel to Aerie Peak, The Hinterlands and train |cSLG_WARN_Artisan Leatherworking (cap 300)|r from |cSLG_NPC_Drakk Stonehand|r!" },
            waypoints = { { zone = "The Hinterlands", x = 13.4, y = 43.5 } },
            actions = { { type = "skill", prof = "Leatherworking", maxRank = 300, text = "Train Artisan Leatherworking (cap 300)" } },
        } },
        { kind = "step", faction = "Horde", step = {
            target = "Hahrana Ironhide",
            notes = { "|cSLG_WARN_ARTISAN LEATHERWORKING (L35+):|r Travel to Camp Mojache, Feralas and train |cSLG_WARN_Artisan Leatherworking (cap 300)|r from |cSLG_NPC_Hahrana Ironhide|r!" },
            waypoints = { { zone = "Feralas", x = 74.4, y = 43.1 } },
            actions = { { type = "skill", prof = "Leatherworking", maxRank = 300, text = "Train Artisan Leatherworking (cap 300)" } },
        } },

        { kind = "bracket", fromSkill = 205, toSkill = 250,
          headerNote = "|cSLG_WARN_205-250 (THICK HIDE vs THICK LEATHER):|r",
          options = {
              { name = "Cured Thick Hide (1x Thick Hide + 1x Curing Salt)", crafts = 48, tip = "Thick Hide (~6s) is often cheaper than crafting 5x Thick Leather items!",
                mats = {
                    { itemId = 8169, name = "Thick Hide", perCraft = 1 },
                    { itemId = 4290, name = "Curing Salt", perCraft = 1, vendorCost = 250 },
                } },
              { name = "Thick Armor Kit -> Nightscape Headband / Tunic (5x Thick Leather)", crafts = 48,
                mats = {
                    { itemId = 4304, name = "Thick Leather", perCraft = 5 },
                    { itemId = 4291, name = "Silken Thread", perCraft = 2, vendorCost = 500 },
                } },
          } },

        { kind = "bracket", fromSkill = 250, toSkill = 300,
          headerNote = "|cSLG_WARN_250-300 (RUGGED HIDE vs RUGGED LEATHER — HUGE SAVINGS!):|r",
          options = {
              { name = "Cured Rugged Hide -> Wicked Leather Gauntlets / Bracers", crafts = 55, tip = "Rugged Hide (~7s) is ~3x cheaper than Rugged Leather (~19s) — cure hides as far as they stay yellow/green, then finish on Wicked Leather!",
                mats = {
                    { itemId = 8171, name = "Rugged Hide", perCraft = 1 },
                    { itemId = 4290, name = "Curing Salt", perCraft = 1, vendorCost = 250 },
                } },
              { name = "Rugged Armor Kit -> Wicked Leather Bracers (6x Rugged Leather)", crafts = 55,
                mats = {
                    { itemId = 8170,  name = "Rugged Leather", perCraft = 6 },
                    { itemId = 14341, name = "Rune Thread", perCraft = 1, vendorCost = 5000 },
                } },
          } },
    },
})

-- ============================================================================
-- 5. Blacksmithing (1-300 · Live AH-Smart — Stones vs Bars Auto-Picker!)
-- ============================================================================
SLG.Professions:RegisterDynamicGuide({
    id = "prof_blacksmithing",
    name = "Blacksmithing (1-300 · Live AH-Smart)",
    profName = "Blacksmithing",
    group = "WoW Forever Professions",
    subgroup = "Primary Crafting (1-300)",
    minLevel = 1, maxLevel = 60,
    entries = {
        { kind = "step", faction = "Alliance", step = {
            target = "Therum Deepforge",
            notes = { "Talk to |cSLG_NPC_Therum Deepforge|r in Stormwind Dwarven District (or |cSLG_NPC_Bengus Deepforge|r in Ironforge 52.5, 41.5) to learn |cSLG_WARN_Apprentice Blacksmithing|r and buy a |cSLG_LOOT_Blacksmith Hammer|r!" },
            waypoints = { { zone = "Stormwind City", x = 63.7, y = 37.0 } },
            actions = { { type = "skill", prof = "Blacksmithing", maxRank = 75, text = "Learn Apprentice Blacksmithing" } },
        } },
        { kind = "step", faction = "Horde", step = {
            target = "Saru Steelfury",
            notes = { "Talk to |cSLG_NPC_Saru Steelfury|r in Orgrimmar Valley of Honor (or |cSLG_NPC_James Van Brunt|r in Undercity 61.3, 30.6) to learn |cSLG_WARN_Apprentice Blacksmithing|r and buy a |cSLG_LOOT_Blacksmith Hammer|r!" },
            waypoints = { { zone = "Orgrimmar", x = 82.3, y = 23.0 } },
            actions = { { type = "skill", prof = "Blacksmithing", maxRank = 75, text = "Learn Apprentice Blacksmithing" } },
        } },

        { kind = "bracket", fromSkill = 1, toSkill = 65,
          headerNote = "|cSLG_WARN_1-65 (APPRENTICE — ROUGH STONE IS ~9c!):|r",
          options = {
              { name = "Rough Sharpening Stone (1-30) -> Rough Grinding Stone (30-65)", crafts = 70, tip = "Save Rough Grinding Stones for later! Train Journeyman at 50.",
                mats = { { itemId = 2835, name = "Rough Stone", perCraft = 2 } } },
              { name = "Copper Chain Belt / Rough Copper Vest (4x Copper Bar)", crafts = 70,
                mats = { { itemId = 2840, name = "Copper Bar", perCraft = 4 } } },
          } },

        { kind = "step", faction = "Alliance", step = {
            target = "Therum Deepforge",
            notes = { "Train |cSLG_WARN_Journeyman Blacksmithing (cap 150)|r with |cSLG_NPC_Therum Deepforge|r (Stormwind) or Ironforge trainer." },
            waypoints = { { zone = "Stormwind City", x = 63.7, y = 37.0 } },
            actions = { { type = "skill", prof = "Blacksmithing", maxRank = 150, text = "Train Journeyman Blacksmithing" } },
        } },
        { kind = "step", faction = "Horde", step = {
            target = "Saru Steelfury",
            notes = { "Train |cSLG_WARN_Journeyman Blacksmithing (cap 150)|r with |cSLG_NPC_Saru Steelfury|r (Orgrimmar) or Undercity trainer." },
            waypoints = { { zone = "Orgrimmar", x = 82.3, y = 23.0 } },
            actions = { { type = "skill", prof = "Blacksmithing", maxRank = 150, text = "Train Journeyman Blacksmithing" } },
        } },

        { kind = "bracket", fromSkill = 65, toSkill = 125,
          headerNote = "|cSLG_WARN_65-125 (COARSE STONE vs BRONZE BARS):|r",
          options = {
              { name = "Coarse Grinding Stone (65-90) -> Rough Bronze Leggings (90-125)", crafts = 65, tip = "Save Coarse Grinding Stones for Heavy/Bronze crafts!",
                mats = {
                    { itemId = 2836, name = "Coarse Stone", perCraft = 2 },
                    { itemId = 2841, name = "Bronze Bar", perCraft = 2 },
                } },
              { name = "Runed Copper Belt -> Silvered Bronze Shoulders", crafts = 65,
                mats = { { itemId = 2841, name = "Bronze Bar", perCraft = 5 } } },
          } },

        { kind = "step", faction = "Alliance", step = {
            target = "Bengus Deepforge",
            notes = { "Train |cSLG_WARN_Expert Blacksmithing (cap 225)|r with |cSLG_NPC_Bengus Deepforge|r at the Great Forge in Ironforge (or Stormwind)." },
            waypoints = { { zone = "Ironforge", x = 52.5, y = 41.5 } },
            actions = { { type = "skill", prof = "Blacksmithing", maxRank = 225, text = "Train Expert Blacksmithing (cap 225)" } },
        } },
        { kind = "step", faction = "Horde", step = {
            target = "Saru Steelfury",
            notes = { "Train |cSLG_WARN_Expert Blacksmithing (cap 225)|r with |cSLG_NPC_Saru Steelfury|r in Orgrimmar!" },
            waypoints = { { zone = "Orgrimmar", x = 82.3, y = 23.0 } },
            actions = { { type = "skill", prof = "Blacksmithing", maxRank = 225, text = "Train Expert Blacksmithing (cap 225)" } },
        } },

        { kind = "bracket", fromSkill = 125, toSkill = 200,
          headerNote = "|cSLG_WARN_125-200 (HEAVY STONE & IRON BARS):|r",
          options = {
              { name = "Heavy Grinding Stone (125-150) -> Green Iron Bracers / Golden Scale Bracers (150-200)", crafts = 80,
                mats = {
                    { itemId = 2838, name = "Heavy Stone", perCraft = 2 },
                    { itemId = 3575, name = "Iron Bar", perCraft = 3 },
                } },
              { name = "Iron Buckle -> Steel Plate Helm (Iron/Steel Bars)", crafts = 80,
                mats = { { itemId = 3575, name = "Iron Bar", perCraft = 5 } } },
          } },

        { kind = "step", step = {
            target = "Brikk Keencraft",
            notes = { "|cSLG_WARN_ARTISAN BLACKSMITHING (L35+):|r Travel to Booty Bay, Stranglethorn Vale and train |cSLG_WARN_Artisan Blacksmithing (cap 300)|r from |cSLG_NPC_Brikk Keencraft|r!" },
            waypoints = { { zone = "Stranglethorn Vale", x = 29.0, y = 75.6 } },
            actions = { { type = "skill", prof = "Blacksmithing", maxRank = 300, text = "Train Artisan Blacksmithing (cap 300)" } },
        } },

        { kind = "bracket", fromSkill = 200, toSkill = 250,
          headerNote = "|cSLG_WARN_200-250 (SOLID STONE IS ~1.9s vs MITHRIL ~11.6s!):|r",
          options = {
              { name = "Solid Grinding Stone (200-215) -> Heavy Mithril Gauntlets / Spurs (215-250)", crafts = 55, tip = "Solid Grinding Stone (~7.8s/craft) is ~5x cheaper than pure Mithril early in this bracket!",
                mats = {
                    { itemId = 7912, name = "Solid Stone", perCraft = 4 },
                    { itemId = 3860, name = "Mithril Bar", perCraft = 3 },
                } },
              { name = "Mithril Scale Bracers / Mithril Coif (8x Mithril Bar)", crafts = 55,
                mats = { { itemId = 3860, name = "Mithril Bar", perCraft = 8 } } },
          } },

        { kind = "bracket", fromSkill = 250, toSkill = 300,
          headerNote = "|cSLG_WARN_250-300 (DENSE STONE + THORIUM BRACERS/BELT/BOOTS):|r",
          options = {
              { name = "Dense Sharpening Stone (250-265) -> Imperial Plate Belt/Bracers -> Thorium Boots", crafts = 55, tip = "Use Dense Stone (250-265) before switching to Thorium Bars (265-300)!",
                mats = {
                    { itemId = 12365, name = "Dense Stone", perCraft = 2 },
                    { itemId = 12359, name = "Thorium Bar", perCraft = 6 },
                } },
              { name = "Thorium Bracers -> Thorium Helm -> Radiant Leggings (12x Thorium Bar)", crafts = 55,
                mats = { { itemId = 12359, name = "Thorium Bar", perCraft = 12 } } },
          } },
    },
})

-- ============================================================================
-- 6. Engineering (1-300 · Live AH-Smart — Zero-Waste Component Chaining!)
-- ============================================================================
SLG.Professions:RegisterDynamicGuide({
    id = "prof_engineering",
    name = "Engineering (1-300 · Live AH-Smart)",
    profName = "Engineering",
    group = "WoW Forever Professions",
    subgroup = "Primary Crafting (1-300)",
    minLevel = 1, maxLevel = 60,
    entries = {
        { kind = "step", faction = "Alliance", step = {
            target = "Lilliam Sparkspindle",
            notes = { "Talk to |cSLG_NPC_Lilliam Sparkspindle|r in Stormwind Dwarven District (or |cSLG_NPC_Springspindle Fizzlegear|r in Ironforge 68.5, 43.5) to learn |cSLG_WARN_Apprentice Engineering|r and buy a |cSLG_LOOT_Blacksmith Hammer|r + |cSLG_LOOT_Arclight Spanner|r mats!" },
            waypoints = { { zone = "Stormwind City", x = 62.1, y = 30.3 } },
            actions = { { type = "skill", prof = "Engineering", maxRank = 75, text = "Learn Apprentice Engineering" } },
        } },
        { kind = "step", faction = "Horde", step = {
            target = "Roxxik",
            notes = { "Talk to |cSLG_NPC_Roxxik|r in Orgrimmar Valley of Honor (or |cSLG_NPC_Graham Van Talen|r in Undercity 75.3, 73.1) to learn |cSLG_WARN_Apprentice Engineering|r and buy a |cSLG_LOOT_Blacksmith Hammer|r!" },
            waypoints = { { zone = "Orgrimmar", x = 76.2, y = 25.2 } },
            actions = { { type = "skill", prof = "Engineering", maxRank = 75, text = "Learn Apprentice Engineering" } },
        } },

        { kind = "bracket", fromSkill = 1, toSkill = 75,
          headerNote = "|cSLG_WARN_1-75 (CHAIN POWDERS + COPPER BOLTS — SAVE ALL PARTS!):|r",
          options = {
              { name = "Rough Blasting Powder (1-40) -> Handful of Copper Bolts (40-50) -> Arclight Spanner -> Copper Tube (50-75)", crafts = 80, tip = "Save all Blasting Powder, Bolts & Copper Tubes! Train Journeyman at 50.",
                mats = {
                    { itemId = 2835, name = "Rough Stone", perCraft = 1 },
                    { itemId = 2840, name = "Copper Bar", perCraft = 1 },
                } },
          } },

        { kind = "step", faction = "Alliance", step = {
            target = "Lilliam Sparkspindle",
            notes = { "Train |cSLG_WARN_Journeyman Engineering (cap 150)|r with |cSLG_NPC_Lilliam Sparkspindle|r (Stormwind) or |cSLG_NPC_Springspindle Fizzlegear|r (Ironforge)." },
            waypoints = { { zone = "Stormwind City", x = 62.1, y = 30.3 } },
            actions = { { type = "skill", prof = "Engineering", maxRank = 150, text = "Train Journeyman Engineering" } },
        } },
        { kind = "step", faction = "Horde", step = {
            target = "Roxxik",
            notes = { "Train |cSLG_WARN_Journeyman Engineering (cap 150)|r with |cSLG_NPC_Roxxik|r (Orgrimmar) or |cSLG_NPC_Graham Van Talen|r (Undercity)." },
            waypoints = { { zone = "Orgrimmar", x = 76.2, y = 25.2 } },
            actions = { { type = "skill", prof = "Engineering", maxRank = 150, text = "Train Journeyman Engineering" } },
        } },

        { kind = "bracket", fromSkill = 75, toSkill = 150,
          headerNote = "|cSLG_WARN_75-150 (COARSE POWDER + SILVER CONTACTS + BRONZE TUBES):|r",
          options = {
              { name = "Coarse Blasting Powder (75-90) -> Silver Contact (90-105) -> Bronze Tube / Explosive Sheep (105-150)", crafts = 80, tip = "Every component chains directly into the next bracket!",
                mats = {
                    { itemId = 2836, name = "Coarse Stone", perCraft = 1 },
                    { itemId = 2841, name = "Bronze Bar", perCraft = 2 },
                } },
              { name = "Heavy Blasting Powder + Whirring Bronze Gizmo", crafts = 80,
                mats = {
                    { itemId = 2838, name = "Heavy Stone", perCraft = 1 },
                    { itemId = 2841, name = "Bronze Bar", perCraft = 2 },
                    { itemId = 2592, name = "Wool Cloth", perCraft = 1 },
                } },
          } },

        { kind = "step", faction = "Alliance", step = {
            target = "Springspindle Fizzlegear",
            notes = { "Train |cSLG_WARN_Expert Engineering (cap 225)|r with |cSLG_NPC_Springspindle Fizzlegear|r in Ironforge Tinker Town!" },
            waypoints = { { zone = "Ironforge", x = 68.5, y = 43.5 } },
            actions = { { type = "skill", prof = "Engineering", maxRank = 225, text = "Train Expert Engineering (cap 225)" } },
        } },
        { kind = "step", faction = "Horde", step = {
            target = "Roxxik",
            notes = { "Train |cSLG_WARN_Expert Engineering (cap 225)|r with |cSLG_NPC_Roxxik|r in Orgrimmar!" },
            waypoints = { { zone = "Orgrimmar", x = 76.2, y = 25.2 } },
            actions = { { type = "skill", prof = "Engineering", maxRank = 225, text = "Train Expert Engineering (cap 225)" } },
        } },

        { kind = "bracket", fromSkill = 150, toSkill = 205,
          headerNote = "|cSLG_WARN_150-205 (SOLID POWDER + IRON STRUTS + GYROCHRONATOM):|r",
          options = {
              { name = "Solid Blasting Powder (175-195) -> Gold Power Core / Iron Strut -> Mithril Tube", crafts = 60, tip = "Solid Stone (~1.9s) is super cheap — craft Solid Blasting Powder as soon as you hit 175 and save it!",
                mats = {
                    { itemId = 7912, name = "Solid Stone", perCraft = 2 },
                    { itemId = 3575, name = "Iron Bar", perCraft = 1 },
                } },
              { name = "Iron Grenade (Iron Bar + Heavy Blasting Powder + Silk)", crafts = 60, tip = "Actually useful PvP/leveling stun bombs!",
                mats = {
                    { itemId = 3575, name = "Iron Bar", perCraft = 1 },
                    { itemId = 4377, name = "Heavy Blasting Powder", perCraft = 1 },
                    { itemId = 4306, name = "Silk Cloth", perCraft = 1 },
                } },
          } },

        { kind = "step", step = {
            target = "Buzzek Bracketswing",
            notes = { "|cSLG_WARN_ARTISAN ENGINEERING (L35+):|r Travel to Gadgetzan, Tanaris and train |cSLG_WARN_Artisan Engineering (cap 300)|r from |cSLG_NPC_Buzzek Bracketswing|r! (Also check |cSLG_NPC_Oglethorpe Obnoticus|r in Booty Bay for specialization quests.)" },
            waypoints = { { zone = "Tanaris", x = 52.3, y = 27.7 } },
            actions = { { type = "skill", prof = "Engineering", maxRank = 300, text = "Train Artisan Engineering (cap 300)" } },
        } },

        { kind = "bracket", fromSkill = 205, toSkill = 260,
          headerNote = "|cSLG_WARN_205-260 (UNSTABLE TRIGGER + MITHRIL CASING + HI-EXPLOSIVE BOMB):|r",
          options = {
              { name = "Unstable Trigger -> Mithril Casing -> Hi-Explosive Bomb -> Dense Blasting Powder (250-260)", crafts = 60, tip = "Every Mithril Casing + Unstable Trigger chains into Hi-Explosive Bombs!",
                mats = {
                    { itemId = 3860,  name = "Mithril Bar", perCraft = 2 },
                    { itemId = 10505, name = "Solid Blasting Powder", perCraft = 1 },
                    { itemId = 4338,  name = "Mageweave Cloth", perCraft = 1 },
                } },
              { name = "Mithril Frag Bomb (Mithril Casing + Solid Powder)", crafts = 60,
                mats = {
                    { itemId = 3860, name = "Mithril Bar", perCraft = 3 },
                    { itemId = 7912, name = "Solid Stone", perCraft = 2 },
                } },
          } },

        { kind = "bracket", fromSkill = 260, toSkill = 300,
          headerNote = "|cSLG_WARN_260-300 (THORIUM WIDGETS -> THORIUM SHELLS / TUBES):|r",
          options = {
              { name = "Thorium Widget (260-285) -> Thorium Tube / Thorium Shells (285-300)", crafts = 45, tip = "Thorium Widgets (3x Thorium + 1x Runecloth) are one of the cleanest, cheapest 260-285 paths — then finish on Thorium Shells or Thorium Tubes!",
                mats = {
                    { itemId = 12359, name = "Thorium Bar", perCraft = 3 },
                    { itemId = 14047, name = "Runecloth", perCraft = 1 },
                } },
              { name = "Dense Dynamite (2x Dense Blasting Powder + 3x Runecloth)", crafts = 45, tip = "Great AoE/raid bombs if Dense Stone is cheap!",
                mats = {
                    { itemId = 12365, name = "Dense Stone", perCraft = 4 },
                    { itemId = 14047, name = "Runecloth", perCraft = 3 },
                } },
          } },
    },
})
