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
        { kind = "step", faction = "Alliance", step = {
            target = "Georgio Bolero",
            notes = { "Talk to |cSLG_NPC_Georgio Bolero|r in Stormwind Mage Quarter (or |cSLG_NPC_Jormund Stonebrow|r in Ironforge 43.1, 29.4) to learn |cSLG_WARN_Apprentice Tailoring|r.", "TIP: Save every Bolt you craft — they feed the next bracket! If paired with Enchanting, disenchant green Tailoring armor for free Dust & Essences." },
            waypoints = { { zone = "Stormwind City", x = 53.1, y = 81.3 } },
            actions = { { type = "skill", prof = "Tailoring", maxRank = 75, text = "Learn Apprentice Tailoring" } },
        } },
        { kind = "step", faction = "Horde", step = {
            target = "Magar",
            notes = { "Talk to |cSLG_NPC_Magar|r in Orgrimmar The Drag (or |cSLG_NPC_Josef Gregorian|r in Undercity 70.8, 30.7) to learn |cSLG_WARN_Apprentice Tailoring|r.", "TIP: Save every Bolt you craft — they feed the next bracket! If paired with Enchanting, disenchant green Tailoring armor for free Dust & Essences." },
            waypoints = { { zone = "Orgrimmar", x = 63.6, y = 49.9 } },
            actions = { { type = "skill", prof = "Tailoring", maxRank = 75, text = "Learn Apprentice Tailoring" } },
        } },

        { kind = "bracket", fromSkill = 1, toSkill = 45,
          headerNote = "|cSLG_WARN_1-45 (BOLTS — SAVE ALL BOLTS!):|r",
          options = {
              { name = "Bolt of Linen Cloth", crafts = 55, tip = "Save all Bolts of Linen Cloth for 45-75!",
                mats = { { itemId = 2589, name = "Linen Cloth", perCraft = 2 } } },
          } },

        { kind = "step", faction = "Alliance", step = {
            target = "Georgio Bolero",
            notes = { "Train |cSLG_WARN_Journeyman Tailoring (cap 150)|r at 50 + Heavy Linen Gloves / Linen Belt with |cSLG_NPC_Georgio Bolero|r (or Ironforge trainer)." },
            waypoints = { { zone = "Stormwind City", x = 53.1, y = 81.3 } },
            actions = { { type = "skill", prof = "Tailoring", maxRank = 150, text = "Train Journeyman Tailoring" } },
        } },
        { kind = "step", faction = "Horde", step = {
            target = "Magar",
            notes = { "Train |cSLG_WARN_Journeyman Tailoring (cap 150)|r at 50 + Heavy Linen Gloves / Linen Belt with |cSLG_NPC_Magar|r (or Undercity trainer)." },
            waypoints = { { zone = "Orgrimmar", x = 63.6, y = 49.9 } },
            actions = { { type = "skill", prof = "Tailoring", maxRank = 150, text = "Train Journeyman Tailoring" } },
        } },

        { kind = "bracket", fromSkill = 45, toSkill = 75,
          headerNote = "|cSLG_WARN_45-75 (LINEN CRAFTS):|r",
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

        { kind = "bracket", fromSkill = 75, toSkill = 105,
          headerNote = "|cSLG_WARN_75-105 (WOOL BOLTS — SAVE ALL BOLTS!):|r",
          options = {
              { name = "Bolt of Woolen Cloth", crafts = 45, tip = "Save all Bolts of Woolen Cloth for 105-125!",
                mats = { { itemId = 2592, name = "Wool Cloth", perCraft = 3 } } },
          } },

        { kind = "bracket", fromSkill = 105, toSkill = 125,
          headerNote = "|cSLG_WARN_105-125 (WOOL CRAFTS):|r",
          options = {
              { name = "Gray Woolen Shirt / Double-stitched Woolen Shoulders", crafts = 24, tip = "Disenchant shoulders for Strange Dust & Lesser Magic Essence!",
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

        { kind = "step", faction = "Alliance", step = {
            target = "Georgio Bolero",
            notes = { "Train |cSLG_WARN_Expert Tailoring (cap 225)|r + |cSLG_OBJ_Bolt of Silk Cloth|r with |cSLG_NPC_Georgio Bolero|r (Stormwind) or |cSLG_NPC_Jormund Stonebrow|r (Ironforge)." },
            waypoints = { { zone = "Stormwind City", x = 53.1, y = 81.3 } },
            actions = { { type = "skill", prof = "Tailoring", maxRank = 225, text = "Train Expert Tailoring" } },
        } },
        { kind = "step", faction = "Horde", step = {
            target = "Josef Gregorian",
            notes = { "Train |cSLG_WARN_Expert Tailoring (cap 225)|r + |cSLG_OBJ_Bolt of Silk Cloth|r with |cSLG_NPC_Josef Gregorian|r (Undercity) or |cSLG_NPC_Magar|r (Orgrimmar)." },
            waypoints = { { zone = "Undercity", x = 70.8, y = 30.7 } },
            actions = { { type = "skill", prof = "Tailoring", maxRank = 225, text = "Train Expert Tailoring" } },
        } },

        { kind = "bracket", fromSkill = 125, toSkill = 145,
          headerNote = "|cSLG_WARN_125-145 (SILK BOLTS — SAVE ALL BOLTS!):|r",
          options = {
              { name = "Bolt of Silk Cloth", crafts = 35, tip = "Save every Bolt of Silk Cloth for 145-185!",
                mats = { { itemId = 4306, name = "Silk Cloth", perCraft = 4 } } },
          } },

        { kind = "bracket", fromSkill = 145, toSkill = 185,
          headerNote = "|cSLG_WARN_145-185 (SILK CRAFTS — UNLOCKS LEGACY POINTS AT 150!):|r",
          options = {
              { name = "Azure Silk Hood -> Silk Headband -> Formal White Shirt", crafts = 45, tip = "Azure Silk Hood (145-160), Silk Headband (160-175), Formal White Shirt (175-185) — great Disenchant fodder for Soul Dust!",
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

        { kind = "bracket", fromSkill = 185, toSkill = 205,
          headerNote = "|cSLG_WARN_185-205 (MAGEWEAVE BOLTS — SAVE ALL BOLTS!):|r",
          options = {
              { name = "Bolt of Mageweave", crafts = 30, tip = "Save all Bolts of Mageweave for 205-250!",
                mats = { { itemId = 4338, name = "Mageweave Cloth", perCraft = 5 } } },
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

        { kind = "bracket", fromSkill = 205, toSkill = 250,
          headerNote = "|cSLG_WARN_205-250 (MAGEWEAVE CRAFTS):|r",
          options = {
              { name = "Crimson Silk Vest -> Black Mageweave Leggings -> Gloves/Headband", crafts = 52, tip = "Black Mageweave Leggings (215-230) & Headband/Shoulders (230-250) disenchant into Vision Dust & Mystic Essences!",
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

        { kind = "bracket", fromSkill = 250, toSkill = 265,
          headerNote = "|cSLG_WARN_250-265 (RUNECLOTH BOLTS — SAVE ALL BOLTS!):|r",
          options = {
              { name = "Bolt of Runecloth", crafts = 30, tip = "Save every Bolt of Runecloth for 265-300!",
                mats = { { itemId = 14047, name = "Runecloth", perCraft = 5 } } },
          } },

        { kind = "bracket", fromSkill = 265, toSkill = 300,
          headerNote = "|cSLG_WARN_265-300 (FINAL PUSH — PATTERN: RUNECLOTH BAG/GLOVES AT QIA IN EVERLOOK!):|r",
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
        { kind = "step", faction = "Alliance", step = {
            target = "Lucan Cordell",
            notes = { "Talk to |cSLG_NPC_Lucan Cordell|r in Stormwind Mage Quarter (or |cSLG_NPC_Gimble Thistlefuzz|r in Ironforge 59.8, 45.5) to learn |cSLG_WARN_Apprentice Enchanting|r.", "Buy a |cSLG_LOOT_Copper Rod|r right next to the trainer and craft |cSLG_OBJ_Runed Copper Rod|r first!" },
            waypoints = { { zone = "Stormwind City", x = 52.9, y = 74.5 } },
            actions = { { type = "skill", prof = "Enchanting", maxRank = 75, text = "Learn Apprentice Enchanting" } },
        } },
        { kind = "step", faction = "Horde", step = {
            target = "Godan",
            notes = { "Talk to |cSLG_NPC_Godan|r in Orgrimmar The Drag (or |cSLG_NPC_Lavinia Crowe|r in Undercity 62.5, 61.8) to learn |cSLG_WARN_Apprentice Enchanting|r.", "Buy a |cSLG_LOOT_Copper Rod|r right next to the trainer and craft |cSLG_OBJ_Runed Copper Rod|r first!" },
            waypoints = { { zone = "Orgrimmar", x = 53.9, y = 38.7 } },
            actions = { { type = "skill", prof = "Enchanting", maxRank = 75, text = "Learn Apprentice Enchanting" } },
        } },

        { kind = "bracket", fromSkill = 1, toSkill = 75,
          headerNote = "|cSLG_WARN_1-75 (APPRENTICE — DISENCHANT GREENS TO 50 FOR FREE!):|r",
          options = {
              { name = "Enchant Bracer - Minor Health", crafts = 78, tip = "Re-enchant the same white bracer over and over! Train Journeyman at 50.",
                mats = { { itemId = 10940, name = "Strange Dust", perCraft = 1 } } },
              { name = "Enchant Chest - Minor Health", crafts = 78,
                mats = { { itemId = 10940, name = "Strange Dust", perCraft = 1 } } },
          } },

        { kind = "step", faction = "Alliance", step = {
            target = "Lucan Cordell",
            notes = { "Train |cSLG_WARN_Journeyman Enchanting (cap 150)|r + |cSLG_OBJ_Runed Silver Rod|r (at 100) with |cSLG_NPC_Lucan Cordell|r (Stormwind) or Ironforge trainer." },
            waypoints = { { zone = "Stormwind City", x = 52.9, y = 74.5 } },
            actions = { { type = "skill", prof = "Enchanting", maxRank = 150, text = "Train Journeyman Enchanting" } },
        } },
        { kind = "step", faction = "Horde", step = {
            target = "Godan",
            notes = { "Train |cSLG_WARN_Journeyman Enchanting (cap 150)|r + |cSLG_OBJ_Runed Silver Rod|r (at 100) with |cSLG_NPC_Godan|r (Orgrimmar) or Undercity trainer." },
            waypoints = { { zone = "Orgrimmar", x = 53.9, y = 38.7 } },
            actions = { { type = "skill", prof = "Enchanting", maxRank = 150, text = "Train Journeyman Enchanting" } },
        } },

        { kind = "bracket", fromSkill = 75, toSkill = 135,
          headerNote = "|cSLG_WARN_75-135 (JOURNEYMAN — CRAFT RUNED SILVER ROD AT 100!):|r",
          options = {
              { name = "Enchant Bracer - Minor Stamina (75-110) -> Minor Agility / Lesser Stamina", crafts = 65, tip = "Dust-heavy path avoids expensive Essences!",
                mats = { { itemId = 10940, name = "Strange Dust", perCraft = 3 } } },
              { name = "Enchant Bracer - Minor Spirit -> Minor Strength", crafts = 65,
                mats = {
                    { itemId = 10938, name = "Lesser Magic Essence", perCraft = 2 },
                    { itemId = 10940, name = "Strange Dust", perCraft = 2 },
                } },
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

        { kind = "bracket", fromSkill = 135, toSkill = 165,
          headerNote = "|cSLG_WARN_135-165 (CRAFT RUNED GOLDEN ROD AT 150!):|r",
          options = {
              { name = "Enchant Bracer - Lesser Stamina (2x Soul Dust)", crafts = 35,
                mats = { { itemId = 11083, name = "Soul Dust", perCraft = 2 } } },
              { name = "Enchant Bracer - Lesser Strength (2x Soul Dust)", crafts = 35,
                mats = { { itemId = 11083, name = "Soul Dust", perCraft = 2 } } },
              { name = "Enchant Shield - Minor Stamina", crafts = 35,
                mats = {
                    { itemId = 10998, name = "Lesser Astral Essence", perCraft = 1 },
                    { itemId = 10940, name = "Strange Dust", perCraft = 2 },
                } },
          } },

        { kind = "bracket", fromSkill = 165, toSkill = 200,
          headerNote = "|cSLG_WARN_165-200 (EXPERT -> ARTISAN PREP):|r",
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

        { kind = "bracket", fromSkill = 200, toSkill = 250,
          headerNote = "|cSLG_WARN_200-250 (VISION DUST BRACKET):|r",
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

        { kind = "bracket", fromSkill = 250, toSkill = 285,
          headerNote = "|cSLG_WARN_250-285 (DREAM DUST BRACKET):|r",
          options = {
              { name = "Enchant Bracer - Greater Intellect / Shield - Greater Stamina", crafts = 40, tip = "Dream Dust (~27s) beats Greater Nether Essence (~1g 28s) by ~5x!",
                mats = { { itemId = 11176, name = "Dream Dust", perCraft = 5 } } },
              { name = "Enchant Chest - Superior Health (6x Vision Dust)", crafts = 40,
                mats = { { itemId = 11137, name = "Vision Dust", perCraft = 6 } } },
              { name = "Lesser Mana Oil (3x Dream Dust + 2x Purple Lotus)", crafts = 40, tip = "Formula sold by Kania in Silithus — actually useful & sells on AH!",
                mats = {
                    { itemId = 11176, name = "Dream Dust", perCraft = 3 },
                    { itemId = 8831,  name = "Purple Lotus", perCraft = 2 },
                    { itemId = 8925,  name = "Crystal Vial", perCraft = 1, vendorCost = 500 },
                } },
          } },

        { kind = "bracket", fromSkill = 285, toSkill = 300,
          headerNote = "|cSLG_WARN_285-300 (FINAL PUSH — CRAFT RUNED ARCANITE ROD AT 290!):|r",
          options = {
              { name = "Enchant Cloak - Superior Defense (8x Illusion Dust)", crafts = 18, tip = "Formula sold by Lorelae Wintersong in Moonglade! Illusion Dust (~38s) is ~9x cheaper than Greater Eternal Essence (~3g 31s)!",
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
        { kind = "step", faction = "Alliance", step = {
            target = "Lilyssia Nightbreeze",
            notes = { "Talk to |cSLG_NPC_Lilyssia Nightbreeze|r in Stormwind Mage Quarter (or |cSLG_NPC_Tally Berryfizz|r in Ironforge 66.6, 55.7) to learn |cSLG_WARN_Apprentice Alchemy|r.", "|cSLG_WARN_WOW FOREVER NOTE:|r Healing Potions moved to First Aid — this route uses Forever's cheapest Elixirs, Oils & Mana Potions instead!" },
            waypoints = { { zone = "Stormwind City", x = 55.7, y = 86.1 } },
            actions = { { type = "skill", prof = "Alchemy", maxRank = 75, text = "Learn Apprentice Alchemy" } },
        } },
        { kind = "step", faction = "Horde", step = {
            target = "Yelmak",
            notes = { "Talk to |cSLG_NPC_Yelmak|r in Orgrimmar The Drag (or |cSLG_NPC_Doctor Herbert Halsey|r in Undercity 47.8, 73.3) to learn |cSLG_WARN_Apprentice Alchemy|r.", "|cSLG_WARN_WOW FOREVER NOTE:|r Healing Potions moved to First Aid — this route uses Forever's cheapest Elixirs, Oils & Mana Potions instead!" },
            waypoints = { { zone = "Orgrimmar", x = 56.8, y = 33.0 } },
            actions = { { type = "skill", prof = "Alchemy", maxRank = 75, text = "Learn Apprentice Alchemy" } },
        } },

        { kind = "bracket", fromSkill = 1, toSkill = 60,
          headerNote = "|cSLG_WARN_1-60 (APPRENTICE — NO HEALING POTIONS ON FOREVER!):|r",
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

        { kind = "step", faction = "Alliance", step = {
            target = "Lilyssia Nightbreeze",
            notes = { "Train |cSLG_WARN_Journeyman Alchemy (cap 150)|r with |cSLG_NPC_Lilyssia Nightbreeze|r (Stormwind) or |cSLG_NPC_Tally Berryfizz|r (Ironforge)." },
            waypoints = { { zone = "Stormwind City", x = 55.7, y = 86.1 } },
            actions = { { type = "skill", prof = "Alchemy", maxRank = 150, text = "Train Journeyman Alchemy" } },
        } },
        { kind = "step", faction = "Horde", step = {
            target = "Yelmak",
            notes = { "Train |cSLG_WARN_Journeyman Alchemy (cap 150)|r with |cSLG_NPC_Yelmak|r (Orgrimmar) or |cSLG_NPC_Doctor Herbert Halsey|r (Undercity)." },
            waypoints = { { zone = "Orgrimmar", x = 56.8, y = 33.0 } },
            actions = { { type = "skill", prof = "Alchemy", maxRank = 150, text = "Train Journeyman Alchemy" } },
        } },

        { kind = "bracket", fromSkill = 60, toSkill = 110,
          headerNote = "|cSLG_WARN_60-110 (JOURNEYMAN):|r",
          options = {
              { name = "Elixir of Wisdom (Mageroyal + Briarthorn)", crafts = 55, tip = "Great leveling elixir (+Int) and avoids overpriced Swiftthistle!",
                mats = {
                    { itemId = 785,  name = "Mageroyal", perCraft = 1 },
                    { itemId = 2450, name = "Briarthorn", perCraft = 2 },
                    { itemId = 3371, name = "Empty Vial", perCraft = 1, vendorCost = 5 },
                } },
              { name = "Blackmouth Oil (2x Oily Blackmouth)", crafts = 55, tip = "Save Blackmouth Oil for Free Action / Water Breathing!",
                mats = {
                    { itemId = 6358, name = "Oily Blackmouth", perCraft = 2 },
                    { itemId = 3371, name = "Empty Vial", perCraft = 1, vendorCost = 5 },
                } },
              { name = "Elixir of Minor Agility (Silverleaf + Swiftthistle)", crafts = 55,
                mats = {
                    { itemId = 765,  name = "Silverleaf", perCraft = 1 },
                    { itemId = 2452, name = "Swiftthistle", perCraft = 1 },
                    { itemId = 3371, name = "Empty Vial", perCraft = 1, vendorCost = 5 },
                } },
          } },

        { kind = "bracket", fromSkill = 110, toSkill = 155,
          headerNote = "|cSLG_WARN_110-155 (JOURNEYMAN -> EXPERT):|r",
          options = {
              { name = "Fire Oil (2x Firefin Snapper)", crafts = 50, tip = "Firefin Snapper is dirt cheap (~50c) — huge Forever-US budget steal!",
                mats = {
                    { itemId = 6359, name = "Firefin Snapper", perCraft = 2 },
                    { itemId = 3371, name = "Empty Vial", perCraft = 1, vendorCost = 5 },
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

        { kind = "step", faction = "Alliance", step = {
            target = "Lilyssia Nightbreeze",
            notes = { "Train |cSLG_WARN_Expert Alchemy (cap 225)|r with |cSLG_NPC_Lilyssia Nightbreeze|r (Stormwind) or |cSLG_NPC_Tally Berryfizz|r (Ironforge)." },
            waypoints = { { zone = "Stormwind City", x = 55.7, y = 86.1 } },
            actions = { { type = "skill", prof = "Alchemy", maxRank = 225, text = "Train Expert Alchemy (cap 225)" } },
        } },
        { kind = "step", faction = "Horde", step = {
            target = "Doctor Herbert Halsey",
            notes = { "Train |cSLG_WARN_Expert Alchemy (cap 225)|r with |cSLG_NPC_Doctor Herbert Halsey|r (Undercity) or |cSLG_NPC_Yelmak|r (Orgrimmar)." },
            waypoints = { { zone = "Undercity", x = 47.8, y = 73.3 } },
            actions = { { type = "skill", prof = "Alchemy", maxRank = 225, text = "Train Expert Alchemy (cap 225)" } },
        } },

        { kind = "bracket", fromSkill = 155, toSkill = 215,
          headerNote = "|cSLG_WARN_155-215 (EXPERT):|r",
          options = {
              { name = "Mana Potion (Stranglekelp + Kingsblood)", crafts = 65, tip = "Kingsblood (~1.3s) is super cheap and Mana Potions sell fast!",
                mats = {
                    { itemId = 3820, name = "Stranglekelp", perCraft = 1 },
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

        { kind = "bracket", fromSkill = 215, toSkill = 265,
          headerNote = "|cSLG_WARN_215-265 (ARTISAN):|r",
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

        { kind = "bracket", fromSkill = 265, toSkill = 300,
          headerNote = "|cSLG_WARN_265-300 (FINAL PUSH — RAID CONSUMABLES THAT SELL!):|r",
          options = {
              { name = "Elixir of the Sages / Greater Agility (Sungrass + Goldthorn / Silversage)", crafts = 40, tip = "Golden Sansam & Mountain Silversage (~14.6s) beat Plaguebloom (~28s) by 2x!",
                mats = {
                    { itemId = 13464, name = "Golden Sansam", perCraft = 1 },
                    { itemId = 13465, name = "Mountain Silversage", perCraft = 1 },
                    { itemId = 8925,  name = "Crystal Vial", perCraft = 1, vendorCost = 500 },
                } },
              { name = "Major Mana Potion (3x Dreamfoil + 2x Icecap)", crafts = 40, tip = "Recipe sold by Magnus Frostwake (Scholomance/WPL) — sells back near cost!",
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
