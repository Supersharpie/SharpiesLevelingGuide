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
        { kind = "step", faction = "Alliance",
          locs = {
              { npc = "Simon Tanner", zone = "Stormwind City", x = 71.7, y = 63.0 },
              { npc = "Fimble Finespindle", zone = "Ironforge", x = 40.2, y = 33.7 },
          },
          step = {
            target = "Simon Tanner",
            trainGoal = "Learn |cSLG_WARN_Apprentice Leatherworking|r.",
            notes = { "Talk to |cSLG_NPC_Simon Tanner|r in Stormwind Old Town (or |cSLG_NPC_Fimble Finespindle|r in Ironforge 40.2, 33.7) to learn |cSLG_WARN_Apprentice Leatherworking|r.", "TIP: Check your trainer for WoW Forever's Tanning Rack camp workstation & buffed leveling armor!" },
            waypoints = { { zone = "Stormwind City", x = 71.7, y = 63.0 } },
            actions = { { type = "skill", prof = "Leatherworking", maxRank = 75, text = "Learn Apprentice Leatherworking" } },
        } },
        { kind = "step", faction = "Horde",
          locs = {
              { npc = "Karolek", zone = "Orgrimmar", x = 62.8, y = 44.1 },
              { npc = "Una", zone = "Thunder Bluff", x = 41.5, y = 42.6 },
          },
          step = {
            target = "Karolek",
            trainGoal = "Learn |cSLG_WARN_Apprentice Leatherworking|r.",
            notes = { "Talk to |cSLG_NPC_Karolek|r in Orgrimmar The Drag (or |cSLG_NPC_Una|r in Thunder Bluff 41.5, 42.6) to learn |cSLG_WARN_Apprentice Leatherworking|r.", "TIP: Check your trainer for WoW Forever's Tanning Rack camp workstation & buffed leveling armor!" },
            waypoints = { { zone = "Orgrimmar", x = 62.8, y = 44.1 } },
            actions = { { type = "skill", prof = "Leatherworking", maxRank = 75, text = "Learn Apprentice Leatherworking" } },
        } },

        { kind = "bracket", fromSkill = 1, toSkill = 50, charLvl = { 1, 14 },
          headerNote = "|cSLG_WARN_1-50 (APPRENTICE — SCRAPS, LIGHT LEATHER & ARMOR KITS):|r",
          milestone = "Light Armor Kit (+8 Armor on Chest/Legs/Hands/Feet) & Handstitched Leather gear for L5-15!",
          farm = {
              Alliance = {
                  { zone = "Westfall", x = 49.0, y = 40.0, radius = 60, short = "Coyotes/Boars", note = "Coyotes, Boars & Fleshrippers (L10-15) — nonstop Light Leather!" },
                  { zone = "Loch Modan", x = 52.0, y = 56.0, radius = 60, short = "Bears/Boars", note = "Bears, Boars & Loch Crocolisks (L10-16) — fast Light Leather!" },
                  { zone = "Darkshore", x = 42.0, y = 48.0, radius = 60, short = "Moonstalkers", note = "Moonstalkers & Thistle Bears (L11-16, Kalimdor)!" },
              },
              Horde = {
                  { zone = "The Barrens", x = 52.0, y = 32.0, radius = 60, short = "Beasts", note = "Plainstriders, Lions & Zhevra (L11-16) — fast Light Leather!" },
                  { zone = "Silverpine Forest", x = 48.0, y = 42.0, radius = 60, short = "Worgs/Bears", note = "Worgs & Grizzled Bears (L10-16, EK)!" },
                  { zone = "Mulgore", x = 52.0, y = 56.0, radius = 60, short = "Tallstriders", note = "Tallstriders, Wolves & Cougars (L6-12)!" },
              },
          },
          options = {
              { name = "Light Armor Kit (1x Light Leather)", crafts = 60, tip = "Apply Light Armor Kits directly to your leveling gear! Convert Ruined Scraps first if you have them.",
                mats = { { itemId = 2318, name = "Light Leather", perCraft = 1 } } },
              { name = "Light Leather (1-30, from Ruined Scraps) -> Light Armor Kit (30-50)", crafts = 55, tip = "Light Leather from scraps turns grey at 40 — turn the resulting Light Leather straight into Light Armor Kits (grey at 60)!",
                produces = { itemId = 2318, perCraft = 1 },
                mats = { { itemId = 2934, name = "Ruined Leather Scraps", perCraft = 3 } } },
          } },

        { kind = "step", faction = "Alliance",
          locs = {
              { npc = "Simon Tanner", zone = "Stormwind City", x = 71.7, y = 63.0 },
              { npc = "Fimble Finespindle", zone = "Ironforge", x = 40.2, y = 33.7 },
          },
          step = {
            target = "Simon Tanner",
            trainGoal = "Train |cSLG_WARN_Journeyman Leatherworking (cap 150)|r.",
            notes = { "Train |cSLG_WARN_Journeyman Leatherworking (cap 150)|r with |cSLG_NPC_Simon Tanner|r (Stormwind) or Ironforge trainer." },
            waypoints = { { zone = "Stormwind City", x = 71.7, y = 63.0 } },
            actions = { { type = "skill", prof = "Leatherworking", maxRank = 150, text = "Train Journeyman Leatherworking" } },
        } },
        { kind = "step", faction = "Horde",
          locs = {
              { npc = "Karolek", zone = "Orgrimmar", x = 62.8, y = 44.1 },
              { npc = "Una", zone = "Thunder Bluff", x = 41.5, y = 42.6 },
          },
          step = {
            target = "Karolek",
            trainGoal = "Train |cSLG_WARN_Journeyman Leatherworking (cap 150)|r.",
            notes = { "Train |cSLG_WARN_Journeyman Leatherworking (cap 150)|r with |cSLG_NPC_Karolek|r (Orgrimmar) or Thunder Bluff trainer." },
            waypoints = { { zone = "Orgrimmar", x = 62.8, y = 44.1 } },
            actions = { { type = "skill", prof = "Leatherworking", maxRank = 150, text = "Train Journeyman Leatherworking" } },
        } },

        { kind = "bracket", fromSkill = 50, toSkill = 90, charLvl = { 14, 21 },
          headerNote = "|cSLG_WARN_50-90 (JOURNEYMAN — CURED LIGHT HIDE & EMBOSSED / FINE LEATHER!):|r",
          milestone = "Cured Light Hide (yel 50, grey 70 on Forever) -> Embossed Leather Gloves (yel 70) & Fine Leather Belt (yel 85)!",
          farm = {
              Alliance = {
                  { zone = "Loch Modan", x = 52.0, y = 56.0, radius = 60, short = "Bears/Crocs", note = "Loch Bears, Boars & Crocolisks (L14-18) — Light Leather + Hides!" },
                  { zone = "Redridge Mountains", x = 49.2, y = 40.3, radius = 60, short = "Boars/Condors", note = "Bellygrub Boars, Tarantulas & Condors (L16-20)!" },
                  { zone = "Darkshore", x = 42.0, y = 56.0, radius = 60, short = "Bears/Stalkers", note = "Moonstalker Sirens & Grizzled Thistle Bears (L15-19, Kalimdor)!" },
              },
              Horde = {
                  { zone = "The Barrens", x = 48.0, y = 62.0, radius = 60, short = "Hyenas/Lions", note = "Savannah Lions, Hyenas & Raptors (L15-20) — fast Light/Medium Leather!" },
                  { zone = "Silverpine Forest", x = 48.0, y = 52.0, radius = 60, short = "Worgs/Bears", note = "Worgs & Bears around Sepulcher (L14-19, EK)!" },
                  { zone = "Stonetalon Mountains", x = 53.0, y = 39.7, radius = 60, short = "Pridewings", note = "Pridewings & Bears (L17-22, Kalimdor)!" },
              },
          },
          recipes = {
              { kind = "vendor", faction = "Alliance", name = "Pattern: Black Whelp Cloak", skill = 75, itemId = 7289, npc = "Clyde Ranthal", zone = "Redridge Mountains", x = 88.9, y = 70.6, limited = true },
              { kind = "drop", faction = "Horde", name = "Pattern: Black Whelp Cloak", skill = 75, itemId = 7289, source = "AH (no Horde vendor on Forever)" },
              { kind = "drop", name = "Pattern: Deviate Scale Belt", skill = 90, itemId = 6476, source = "Wailing Caverns Drops", note = "strong L18 leather!" },
          },
          options = {
              { name = "Cured Light Hide (50-65) -> Embossed Leather Boots / Fine Leather Belt (65-90)", crafts = 44, tip = "Cured Light Hide turns grey at 70 on Forever — cure hides to 65, then spend them on Embossed Leather Boots (yel 80) / Fine Leather Belt (yel 85)!",
                produces = { itemId = 4231, perCraft = 1 },
                mats = {
                    { itemId = 783,  name = "Light Hide", perCraft = 1 },
                    { itemId = 4289, name = "Salt", perCraft = 1, vendorCost = 50 },
                } },
              { name = "Embossed Leather Boots / Fine Leather Belt (from Cured Light Hide)", crafts = 32, tip = "Uses Cured Light Hides ALREADY in your bags — craft wearable gear & vendor extras for silver!",
                mats = {
                    { itemId = 4231, name = "Cured Light Hide", perCraft = 1 },
                    { itemId = 2318, name = "Light Leather", perCraft = 2 },
                    { itemId = 2320, name = "Coarse Thread", perCraft = 2, vendorCost = 10 },
                } },
              { name = "Embossed Leather Gloves (50-75) -> Fine Leather Belt (75-90)", crafts = 44, tip = "Embossed Gloves (yel 70) -> Fine Leather Belt (yel 85, grey 115) — stays orange/yellow straight to 90!",
                mats = {
                    { itemId = 2318, name = "Light Leather", perCraft = 4 },
                    { itemId = 2320, name = "Coarse Thread", perCraft = 2, vendorCost = 10 },
                } },
          } },

        { kind = "bracket", fromSkill = 90, toSkill = 135, charLvl = { 20, 28 },
          headerNote = "|cSLG_WARN_90-135 (MEDIUM LEATHER / HIDE & DARK LEATHER!):|r",
          milestone = "Cured Medium Hide / Medium Armor Kit (yel 90, grey 105) -> Dark Leather Boots/Belt & trainer-learned Hillman's Shoulders (yel 130)!",
          farm = {
              Alliance = {
                  { zone = "Wetlands", x = 28.0, y = 46.0, radius = 60, short = "Crocs/Raptors", note = "Wetlands Crocolisks & Raptors (L20-26) — nonstop Medium Leather!" },
                  { zone = "Duskwood", x = 62.0, y = 52.0, radius = 60, short = "Wolves/Spiders", note = "Ravagers, Wolves & Venom Web Spiders (L21-26)!" },
                  { zone = "Ashenvale", x = 50.0, y = 54.0, radius = 60, short = "Bears/Sabers", note = "Ashenvale Bears & Nightsabers (L21-27, Kalimdor)!" },
              },
              Horde = {
                  { zone = "Hillsbrad Foothills", x = 44.8, y = 30.0, radius = 60, short = "Lions/Yetis", note = "Mountain Lions, Bears & Yetis (L22-28, EK) — fast Medium Leather!" },
                  { zone = "The Barrens", x = 46.0, y = 68.0, radius = 60, short = "Thunderhawks", note = "Southern Barrens Thunderhawks & Hyenas (L20-25)!" },
                  { zone = "Stonetalon Mountains", x = 53.0, y = 39.7, radius = 60, short = "Bears/Wyverns", note = "Pridewings & Bears (L20-26, Kalimdor)!" },
              },
          },
          recipes = {
              { kind = "drop", name = "Pattern: Dark Leather Shoulders", skill = 115, itemId = 4296, source = "World Drop L20-30" },
          },
          options = {
              { name = "Cured Medium Hide (90-100) -> Dark Leather Boots (100-115) -> Dark Leather Belt / Hillman's Shoulders (115-135)", crafts = 48, tip = "Cured Medium Hide turns grey at 105 on Forever — spend hides on Dark Leather Belt (yel 125) & trainer-learned Hillman's Shoulders (yel 130)!",
                produces = { itemId = 4233, perCraft = 1 },
                mats = {
                    { itemId = 4232, name = "Medium Hide", perCraft = 1 },
                    { itemId = 4289, name = "Salt", perCraft = 1, vendorCost = 50 },
                } },
              { name = "Dark Leather Belt / Hillman's Shoulders (from Cured Medium Hide)", crafts = 36, tip = "Uses Cured Medium Hides ALREADY in your bags — Hillman's Shoulders & Cloak are trainable at the trainer on Forever!",
                mats = {
                    { itemId = 4233, name = "Cured Medium Hide", perCraft = 1 },
                    { itemId = 2319, name = "Medium Leather", perCraft = 2 },
                    { itemId = 2321, name = "Fine Thread", perCraft = 1, vendorCost = 100 },
                } },
              { name = "Medium Armor Kit (90-100) -> Dark Leather Boots (100-115) -> Dark Leather Belt (115-135)", crafts = 48,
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

        { kind = "bracket", fromSkill = 135, toSkill = 185, charLvl = { 26, 38 },
          headerNote = "|cSLG_WARN_135-200 (HEAVY LEATHER / CURED HEAVY HIDE & BARBARIC / GUARDIAN!):|r",
          milestone = "Cured Heavy Hide (yel 135, grey 145) -> Heavy Armor Kit (yel 145) -> Barbaric Shoulders (yel 170) -> Guardian Gloves (yel 185)!",
          farm = {
              { zone = "Stranglethorn Vale", x = 34.0, y = 18.0, radius = 60, short = "Panthers/Raptors", note = "Northern STV Tigers, Panthers & Raptors (L30-38, EK) — best Heavy Leather!" },
              { zone = "Arathi Highlands", x = 52.3, y = 68.1, radius = 60, short = "Highland Raptors", note = "Highland Raptors (L32-36, EK) — fast Heavy Leather!" },
              { zone = "Desolace", x = 52.0, y = 58.0, radius = 60, short = "Kodos/Hyenas", note = "Kodo Graveyard Kodos & Hyenas (L32-36, Kalimdor)!" },
              { zone = "Thousand Needles", x = 78.0, y = 74.0, radius = 60, short = "Shimmering Flats", note = "Shimmering Flats Basilisks, Scorpids & Turtles (L30-34, Kalimdor)!" },
          },
          recipes = {
              { kind = "vendor", faction = "Alliance", name = "Pattern: Barbaric Bracers", skill = 130, itemId = 18949, npc = "Saenorion", zone = "Darnassus", x = 63.7, y = 22.0, limited = true },
              { kind = "vendor", faction = "Horde",    name = "Pattern: Barbaric Bracers", skill = 130, itemId = 18949, npc = "Joseph Moore", zone = "Undercity", x = 70.5, y = 58.8, limited = true },
              { kind = "vendor", faction = "Alliance", name = "Pattern: Raptor Hide Belt", skill = 140, itemId = 13288, npc = "Androd Fadran", zone = "Arathi Highlands", x = 45.0, y = 46.8, limited = true },
              { kind = "vendor", faction = "Horde",    name = "Pattern: Raptor Hide Harness", skill = 140, itemId = 13287, npc = "Tunkk", zone = "Arathi Highlands", x = 74.8, y = 34.5, limited = true },
              { kind = "drop", name = "Pattern: Dusky Boots", skill = 175, itemId = 7452, source = "World Drop L30-42" },
          },
          options = {
              { name = "Heavy Armor Kit (135-155) -> Barbaric Shoulders (155-175) -> Guardian Gloves (175-185)", crafts = 55,
                mats = {
                    { itemId = 4234, name = "Heavy Leather", perCraft = 5 },
                    { itemId = 2321, name = "Fine Thread", perCraft = 1, vendorCost = 100 },
                } },
              { name = "Cured Heavy Hide (135-145) -> Barbaric Shoulders / Guardian Gloves (145-185)", crafts = 55, tip = "Cured Heavy Hide turns grey at 145 on Forever — cure hides early, then spend them on Barbaric/Guardian gear to 185!",
                produces = { itemId = 4236, perCraft = 1 },
                mats = {
                    { itemId = 4235, name = "Heavy Hide", perCraft = 1 },
                    { itemId = 4289, name = "Salt", perCraft = 3, vendorCost = 50 },
                } },
              { name = "Barbaric Belt / Guardian Armor (from Cured Heavy Hide)", crafts = 42, tip = "Uses Cured Heavy Hides ALREADY in your bags!",
                mats = {
                    { itemId = 4236, name = "Cured Heavy Hide", perCraft = 1 },
                    { itemId = 4234, name = "Heavy Leather", perCraft = 3 },
                    { itemId = 2321, name = "Fine Thread", perCraft = 1, vendorCost = 100 },
                } },
          } },

        { kind = "step", faction = "Alliance", step = {
            target = "Drakk Stonehand",
            notes = { "|cSLG_WARN_ARTISAN LEATHERWORKING (L35+):|r Travel to Aerie Peak, The Hinterlands and train |cSLG_WARN_Artisan Leatherworking (cap 300)|r from |cSLG_NPC_Drakk Stonehand|r!" },
            waypoints = { { zone = "The Hinterlands", x = 13.4, y = 43.5 } },
            trainGoal = "Train |cSLG_WARN_Artisan Leatherworking (cap 300)|r (level 35+).",
            actions = { { type = "skill", prof = "Leatherworking", maxRank = 300, text = "Train Artisan Leatherworking (cap 300)" } },
        } },
        { kind = "step", faction = "Horde", step = {
            target = "Hahrana Ironhide",
            notes = { "|cSLG_WARN_ARTISAN LEATHERWORKING (L35+):|r Travel to Camp Mojache, Feralas and train |cSLG_WARN_Artisan Leatherworking (cap 300)|r from |cSLG_NPC_Hahrana Ironhide|r!" },
            waypoints = { { zone = "Feralas", x = 74.4, y = 43.1 } },
            trainGoal = "Train |cSLG_WARN_Artisan Leatherworking (cap 300)|r (level 35+).",
            actions = { { type = "skill", prof = "Leatherworking", maxRank = 300, text = "Train Artisan Leatherworking (cap 300)" } },
        } },

        { kind = "bracket", fromSkill = 185, toSkill = 235, charLvl = { 36, 48 },
          headerNote = "|cSLG_WARN_200-235 (THICK ARMOR KIT & NIGHTSCAPE SET!):|r",
          milestone = "Thick Armor Kit (yel 195) -> Nightscape Headband/Tunic (yel 200) -> Nightscape Pants/Boots (yel 225-230, trainable!) & Wolfshead Helm (Tribal LW Trainer)!",
          farm = {
              { zone = "Feralas", x = 54.0, y = 54.0, radius = 60, short = "Yetis/Bears", note = "Feralas Yeti Cave & Bears (L42-46, Kalimdor) — nonstop Thick Leather!" },
              { zone = "Tanaris", x = 44.0, y = 42.0, radius = 60, short = "Hyenas/Rocs", note = "Tanaris Hyenas, Rocs & Basilisks (L41-45, Kalimdor)!" },
              { zone = "The Hinterlands", x = 36.8, y = 51.7, radius = 60, short = "Wolves/Owlbeasts", note = "Silvermane Wolves & Owlbeasts (L44-48, EK)!" },
              { zone = "Swamp of Sorrows", x = 64.0, y = 52.0, radius = 60, short = "Crocs/Panthers", note = "Swamp Crocolisks & Shadow Panthers (L38-42, EK)!" },
          },
          options = {
              { name = "Thick Armor Kit (185-205) -> Nightscape Tunic / Headband (205-220) -> Nightscape Pants / Boots (220-235)", crafts = 55, tip = "All trainer-learned on WoW Forever (Nightscape Boots & Wolfshead Helm are trainable!)!",
                mats = {
                    { itemId = 4304, name = "Thick Leather", perCraft = 5 },
                    { itemId = 4291, name = "Silken Thread", perCraft = 2, vendorCost = 500 },
                } },
              { name = "Nightscape Boots / Pants (from Cured Thick Hide in bags)", crafts = 40, tip = "Uses Cured Thick Hides ALREADY in your bags!",
                mats = {
                    { itemId = 8172, name = "Cured Thick Hide", perCraft = 1 },
                    { itemId = 4304, name = "Thick Leather", perCraft = 4 },
                    { itemId = 4291, name = "Silken Thread", perCraft = 2, vendorCost = 500 },
                } },
          } },

        { kind = "bracket", fromSkill = 235, toSkill = 300, charLvl = { 48, 60 },
          headerNote = "|cSLG_WARN_235-300 (RUGGED LEATHER -> WICKED & RUNIC LEATHER TO 300!):|r",
          milestone = "Rugged Armor Kit (yel 225, grey 245) -> Wicked Leather Gauntlets/Bracers (yel 255-260) -> Wicked/Runic Pants & Headband (yel 285-295, grey 305-315)!",
          farm = {
              { zone = "Un'Goro Crater", x = 62.0, y = 42.0, radius = 60, short = "Raptors/Gorillas", note = "Un'Goro Raptors, Gorillas & Devilsaurs (L50-55, Kalimdor) — best Rugged Leather!" },
              { zone = "Winterspring", x = 66.0, y = 44.0, radius = 60, short = "Yetis/Sabers", note = "Ice Thistle Yetis & Frostsabers (L55-59, Kalimdor)!" },
              { zone = "Eastern Plaguelands", x = 48.0, y = 52.0, radius = 60, short = "Plaguehounds", note = "Plaguehounds & Noxious Bats (L54-59, EK)!" },
              { zone = "Felwood", x = 44.0, y = 68.0, radius = 60, short = "Bears/Wolves", note = "Angerclaw Bears & Felpaw Wolves (L48-54, Kalimdor)!" },
          },
          recipes = {
              { kind = "drop", name = "Pattern: Wicked Leather Bracers", skill = 240, itemId = 15728, source = "World drop / AH (no vendor on Forever)" },
              { kind = "drop", name = "Pattern: Devilsaur Gauntlets", skill = 265, itemId = 15758, source = "Un'Goro Oozes (Un'Goro Crater)", note = "melee pre-BiS!" },
          },
          options = {
              { name = "Rugged Armor Kit (235-245) -> Wicked Gauntlets/Bracers (245-275) -> Wicked Pants / Belt (275-300)", crafts = 70, tip = "Wicked Leather Headband turns grey at 295 on Forever — finish 285-300 on Wicked Leather Pants (yel 285, grey 305), Wicked Belt (yel 295), or Runic Headband/Pants!",
                mats = {
                    { itemId = 8170,  name = "Rugged Leather", perCraft = 6 },
                    { itemId = 14341, name = "Rune Thread", perCraft = 1, vendorCost = 5000 },
                } },
              { name = "Runic Leather / Wicked Armor (from Cured Rugged Hide)", crafts = 55, tip = "Uses Cured Rugged Hides ALREADY in your bags — Wicked/Runic Pants & Armor stay orange straight to 300!",
                mats = {
                    { itemId = 15407, name = "Cured Rugged Hide", perCraft = 1 },
                    { itemId = 8170,  name = "Rugged Leather", perCraft = 4 },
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
        { kind = "step", faction = "Alliance",
          locs = {
              { npc = "Therum Deepforge", zone = "Stormwind City", x = 63.7, y = 37.0 },
              { npc = "Bengus Deepforge", zone = "Ironforge", x = 52.5, y = 41.5 },
          },
          step = {
            target = "Therum Deepforge",
            trainGoal = "Learn |cSLG_WARN_Apprentice Blacksmithing|r & buy a |cSLG_LOOT_Blacksmith Hammer|r.",
            notes = { "Talk to |cSLG_NPC_Therum Deepforge|r in Stormwind Dwarven District (or |cSLG_NPC_Bengus Deepforge|r in Ironforge 52.5, 41.5) to learn |cSLG_WARN_Apprentice Blacksmithing|r and buy a |cSLG_LOOT_Blacksmith Hammer|r!" },
            waypoints = { { zone = "Stormwind City", x = 63.7, y = 37.0 } },
            actions = { { type = "skill", prof = "Blacksmithing", maxRank = 75, text = "Learn Apprentice Blacksmithing" } },
        } },
        { kind = "step", faction = "Horde",
          locs = {
              { npc = "Saru Steelfury", zone = "Orgrimmar", x = 82.3, y = 23.0 },
              { npc = "James Van Brunt", zone = "Undercity", x = 61.3, y = 30.6 },
          },
          step = {
            target = "Saru Steelfury",
            trainGoal = "Learn |cSLG_WARN_Apprentice Blacksmithing|r & buy a |cSLG_LOOT_Blacksmith Hammer|r.",
            notes = { "Talk to |cSLG_NPC_Saru Steelfury|r in Orgrimmar Valley of Honor (or |cSLG_NPC_James Van Brunt|r in Undercity 61.3, 30.6) to learn |cSLG_WARN_Apprentice Blacksmithing|r and buy a |cSLG_LOOT_Blacksmith Hammer|r!" },
            waypoints = { { zone = "Orgrimmar", x = 82.3, y = 23.0 } },
            actions = { { type = "skill", prof = "Blacksmithing", maxRank = 75, text = "Learn Apprentice Blacksmithing" } },
        } },

        { kind = "bracket", fromSkill = 1, toSkill = 65, charLvl = { 1, 15 },
          headerNote = "|cSLG_WARN_1-65 (APPRENTICE — STONES OR COPPER GEAR!):|r",
          milestone = "Rough Sharpening/Weightstones (+2 melee weapon dmg) & Copper Chain Belt / Copper Shortsword!",
          farm = {
              Alliance = {
                  { zone = "Dun Morogh", x = 54.0, y = 48.0, radius = 60, short = "Copper Veins", note = "Dense Copper + Rough Stone perimeter loop!" },
                  { zone = "Elwynn Forest", x = 62.0, y = 48.0, radius = 60, short = "Copper Veins", note = "Northern Elwynn ridge Copper + Rough Stone!" },
                  { zone = "Darkshore", x = 44.0, y = 48.0, radius = 60, short = "Copper Veins", note = "Darkshore eastern ridge Copper + Rough Stone (Kalimdor)!" },
              },
              Horde = {
                  { zone = "Durotar", x = 48.0, y = 44.0, radius = 60, short = "Copper Veins", note = "Durotar canyon walls Copper + Rough Stone!" },
                  { zone = "Tirisfal Glades", x = 58.0, y = 44.0, radius = 60, short = "Copper Veins", note = "Tirisfal northern hills Copper + Rough Stone (EK)!" },
                  { zone = "Mulgore", x = 52.0, y = 46.0, radius = 60, short = "Copper Veins", note = "Mulgore perimeter cliffs Copper + Rough Stone!" },
              },
          },
          options = {
              { name = "Rough Sharpening Stone (1-30) -> Rough Grinding Stone (30-65)", crafts = 70, tip = "Save Rough Grinding Stones to craft weapons & armor right away! Train Journeyman at 50.",
                produces = { itemId = 3470, perCraft = 1 },
                mats = { { itemId = 2835, name = "Rough Stone", perCraft = 2 } } },
              { name = "Copper Shortsword / Copper Axe (from Rough Grinding Stone in bags)", crafts = 40, tip = "Uses Rough Grinding Stones ALREADY in your bags — craft gear/weapons & vendor extras!",
                mats = {
                    { itemId = 3470, name = "Rough Grinding Stone", perCraft = 1 },
                    { itemId = 2840, name = "Copper Bar", perCraft = 3 },
                } },
              { name = "Copper Chain Belt / Rough Copper Vest (4x Copper Bar)", crafts = 70,
                mats = { { itemId = 2840, name = "Copper Bar", perCraft = 4 } } },
          } },

        { kind = "step", faction = "Alliance",
          locs = {
              { npc = "Therum Deepforge", zone = "Stormwind City", x = 63.7, y = 37.0 },
              { npc = "Bengus Deepforge", zone = "Ironforge", x = 52.5, y = 41.5 },
          },
          step = {
            target = "Therum Deepforge",
            trainGoal = "Train |cSLG_WARN_Journeyman Blacksmithing (cap 150)|r.",
            notes = { "Train |cSLG_WARN_Journeyman Blacksmithing (cap 150)|r with |cSLG_NPC_Therum Deepforge|r (Stormwind) or Ironforge trainer." },
            waypoints = { { zone = "Stormwind City", x = 63.7, y = 37.0 } },
            actions = { { type = "skill", prof = "Blacksmithing", maxRank = 150, text = "Train Journeyman Blacksmithing" } },
        } },
        { kind = "step", faction = "Horde",
          locs = {
              { npc = "Saru Steelfury", zone = "Orgrimmar", x = 82.3, y = 23.0 },
              { npc = "James Van Brunt", zone = "Undercity", x = 61.3, y = 30.6 },
          },
          step = {
            target = "Saru Steelfury",
            trainGoal = "Train |cSLG_WARN_Journeyman Blacksmithing (cap 150)|r.",
            notes = { "Train |cSLG_WARN_Journeyman Blacksmithing (cap 150)|r with |cSLG_NPC_Saru Steelfury|r (Orgrimmar) or Undercity trainer." },
            waypoints = { { zone = "Orgrimmar", x = 82.3, y = 23.0 } },
            actions = { { type = "skill", prof = "Blacksmithing", maxRank = 150, text = "Train Journeyman Blacksmithing" } },
        } },

        { kind = "bracket", fromSkill = 65, toSkill = 125, charLvl = { 15, 25 },
          headerNote = "|cSLG_WARN_65-125 (COARSE STONE, GRINDING STONES & BRONZE GEAR!):|r",
          milestone = "Coarse Sharpening/Weightstones (+3 dmg), Rough Bronze Leggings (105), & Patterned Bronze Bracers (120, trainer)!",
          farm = {
              Alliance = {
                  { zone = "Redridge Mountains", x = 42.0, y = 32.0, radius = 60, short = "Tin/Copper", note = "Northern Redridge Tin, Copper & Coarse Stone!" },
                  { zone = "Wetlands", x = 44.0, y = 34.0, radius = 60, short = "Tin/Bronze", note = "Wetlands mountain edges Tin, Silver & Coarse Stone!" },
                  { zone = "Loch Modan", x = 64.0, y = 48.0, radius = 60, short = "Tin/Copper", note = "Eastern Loch Modan Tin & Copper veins!" },
                  { zone = "Ashenvale", x = 48.0, y = 44.0, radius = 60, short = "Tin Veins", note = "Ashenvale hills Tin & Coarse Stone (Kalimdor)!" },
              },
              Horde = {
                  { zone = "Hillsbrad Foothills", x = 46.0, y = 32.0, radius = 60, short = "Tin/Silver", note = "Northern Hillsbrad Tin, Silver & Coarse Stone (EK)!" },
                  { zone = "The Barrens", x = 48.0, y = 62.0, radius = 60, short = "Tin/Copper", note = "Southern Barrens ridges Tin, Copper & Coarse Stone!" },
                  { zone = "Stonetalon Mountains", x = 58.0, y = 56.0, radius = 60, short = "Tin Veins", note = "Windshear Crag Tin & Coarse Stone (Kalimdor)!" },
              },
          },
          recipes = {
              { kind = "drop", name = "Plans: Silvered Bronze Shoulders", skill = 100, itemId = 2882, source = "World drop / AH (no vendor on Forever)", note = "optional, the route uses trainer recipes" },
              { kind = "drop", name = "Plans: Runed Copper Breastplate", skill = 55, itemId = 2881, source = "World Drop L12-22" },
          },
          options = {
              { name = "Coarse Grinding Stone (65-70) -> Runed Copper Belt/Bracers (70-100) -> Heavy Grinding Stone (100-115) -> Rough Bronze Leggings (115-125)", crafts = 65, tip = "On Forever, Coarse Grinding Stone turns grey at 75 and Heavy Grinding Stone unlocks early (yel 100, grey 125) — save Grinding Stones for Bronze gear!",
                produces = { itemId = 3478, perCraft = 1 },
                mats = {
                    { itemId = 2836, name = "Coarse Stone", perCraft = 2 },
                    { itemId = 2841, name = "Bronze Bar", perCraft = 2 },
                } },
              { name = "Rough Bronze Leggings / Bronze Mace (from Coarse Grinding Stone in bags)", crafts = 40, tip = "Uses Coarse Grinding Stones ALREADY in your bags — zero extra Coarse Stone needed!",
                mats = {
                    { itemId = 3478, name = "Coarse Grinding Stone", perCraft = 1 },
                    { itemId = 2841, name = "Bronze Bar", perCraft = 4 },
                } },
              { name = "Runed Copper Belt -> Patterned Bronze Bracers (trainer)", crafts = 65,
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

        { kind = "bracket", fromSkill = 125, toSkill = 185, charLvl = { 24, 38 },
          headerNote = "|cSLG_WARN_125-200 (PATTERNED BRONZE, GREEN IRON & SOLID GRINDING STONES!):|r",
          milestone = "Green Iron Helm/Hauberk (trainable on Forever!), Green Iron Bracers (yel 165), Solid Grinding Stone (yel 175), & Golden Scale Bracers (yel 185)!",
          farm = {
              { zone = "Arathi Highlands", x = 48.0, y = 44.0, radius = 60, short = "Iron Veins", note = "Arathi perimeter Iron & Heavy Stone loop (EK)!" },
              { zone = "Thousand Needles", x = 44.0, y = 44.0, radius = 60, short = "Iron Veins", note = "Thousand Needles canyon walls Iron & Heavy Stone (Kalimdor)!" },
              { zone = "Alterac Mountains", x = 48.0, y = 46.0, radius = 60, short = "Iron/Gold", note = "Alterac ridges Iron, Gold & Heavy Stone (EK)!" },
              { zone = "Desolace", x = 52.0, y = 46.0, radius = 60, short = "Iron Veins", note = "Desolace hills Iron & Heavy Stone (Kalimdor)!" },
          },
          recipes = {
              { kind = "vendor", faction = "Alliance", name = "Plans: Solid Iron Maul", skill = 130, itemId = 10858, npc = "Jannos Ironwill", zone = "Arathi Highlands", x = 45.9, y = 47.7, limited = true },
              { kind = "vendor", faction = "Horde",    name = "Plans: Solid Iron Maul", skill = 130, itemId = 10858, npc = "Muuran", zone = "Desolace", x = 55.6, y = 56.5, limited = true },
              { kind = "vendor", name = "Plans: Moonsteel Broadsword", skill = 155, itemId = 12163, npc = "Zarena Cromwind", zone = "Stranglethorn Vale", x = 28.4, y = 75.5, limited = true },
          },
          options = {
              { name = "Patterned Bronze Bracers (125-145, trainer) -> Green Iron Leggings / Bracers (145-175) -> Solid Grinding Stone / Golden Scale Bracers (175-185)", crafts = 65, tip = "Stays orange/yellow on WoW Forever — Green Iron Helm & Hauberk are trainable at the trainer!",
                produces = { itemId = 7966, perCraft = 1 },
                mats = {
                    { itemId = 7912, name = "Solid Stone", perCraft = 2 },
                    { itemId = 3575, name = "Iron Bar", perCraft = 3 },
                } },
              { name = "Green Iron Bracers / Golden Scale Bracers (from Heavy Grinding Stones in bags)", crafts = 50, tip = "Uses Heavy Grinding Stones ALREADY in your bags!",
                mats = {
                    { itemId = 3486, name = "Heavy Grinding Stone", perCraft = 1 },
                    { itemId = 3575, name = "Iron Bar", perCraft = 4 },
                } },
              { name = "Green Iron Leggings / Hauberk (Iron Bars)", crafts = 65,
                mats = { { itemId = 3575, name = "Iron Bar", perCraft = 5 } } },
          } },

        { kind = "step", step = {
            target = "Brikk Keencraft",
            notes = { "|cSLG_WARN_ARTISAN BLACKSMITHING (L35+):|r Travel to Booty Bay, Stranglethorn Vale and train |cSLG_WARN_Artisan Blacksmithing (cap 300)|r from |cSLG_NPC_Brikk Keencraft|r!" },
            waypoints = { { zone = "Stranglethorn Vale", x = 29.0, y = 75.6 } },
            trainGoal = "Train |cSLG_WARN_Artisan Blacksmithing (cap 300)|r (level 35+).",
            actions = { { type = "skill", prof = "Blacksmithing", maxRank = 300, text = "Train Artisan Blacksmithing (cap 300)" } },
        } },

        { kind = "bracket", fromSkill = 185, toSkill = 240, charLvl = { 36, 48 },
          headerNote = "|cSLG_WARN_200-240 (MITHRIL GEAR, SPURS & DENSE GRINDING STONES!):|r",
          milestone = "Mithril Spurs (sk 210, +4% mount speed!), Heavy Mithril Boots (trainable on Forever!), & Dense Grinding/Sharpening Stones (yel 230)!",
          farm = {
              { zone = "Badlands", x = 52.0, y = 44.0, radius = 60, short = "Mithril Loop", note = "Badlands outer ring — fastest Mithril + Solid Stone loop in EK!" },
              { zone = "Tanaris", x = 45.5, y = 42.0, radius = 60, short = "Mithril Loop", note = "Tanaris dunes & cliff walls Mithril + Solid Stone (Kalimdor)!" },
              { zone = "The Hinterlands", x = 54.0, y = 48.0, radius = 60, short = "Mithril/Truesilver", note = "Hinterlands cliffs Mithril, Truesilver & Solid Stone (EK)!" },
              { zone = "Feralas", x = 52.0, y = 46.0, radius = 60, short = "Mithril", note = "Feralas mountains Mithril + Solid Stone (Kalimdor)!" },
          },
          recipes = {
              { kind = "drop", name = "Plans: Mithril Spurs", skill = 210, itemId = 7989, source = "World Drop / AH Watch", note = "+4% mount speed!" },
          },
          options = {
              { name = "Heavy Mithril Gauntlets (185-210) -> Mithril Coif (210-230) -> Heavy Mithril Boots / Helm (230-240)", crafts = 60, tip = "Heavy Mithril Boots are trainable on WoW Forever (yel 230, grey 250)! Dense Sharpening/Grinding Stones also give easy cheap points at 225-235.",
                mats = {
                    { itemId = 3860, name = "Mithril Bar", perCraft = 6 },
                } },
              { name = "Heavy Mithril Gauntlets (185-215) -> Mithril Coif / Boots (215-240, from Solid Grinding Stones)", crafts = 45, tip = "Uses Solid Grinding Stones ALREADY in your bags — zero extra Solid Stone needed!",
                mats = {
                    { itemId = 7966, name = "Solid Grinding Stone", perCraft = 1 },
                    { itemId = 3860, name = "Mithril Bar", perCraft = 4 },
                } },
          } },

        { kind = "bracket", fromSkill = 240, toSkill = 300, charLvl = { 48, 60 },
          headerNote = "|cSLG_WARN_240-300 (THORIUM BRACERS -> IMPERIAL PLATE -> THORIUM / RADIANT TO 300!):|r",
          milestone = "Imperial Plate Belt/Bracers (sk 240), Thorium Boots/Helm (yel 275), & Imperial Plate Boots/Helm (yel 290, grey 310)!",
          farm = {
              { zone = "Un'Goro Crater", x = 52.0, y = 50.0, radius = 60, short = "Thorium Loop", note = "Un'Goro crater wall Thorium + Dense Stone loop (Kalimdor)!" },
              { zone = "Eastern Plaguelands", x = 54.0, y = 50.0, radius = 60, short = "Rich Thorium", note = "EPL Rich Thorium + Dense Stone loop (EK)!" },
              { zone = "Winterspring", x = 54.0, y = 48.0, radius = 60, short = "Rich Thorium", note = "Winterspring mountain Rich Thorium loop (Kalimdor)!" },
              { zone = "Burning Steppes", x = 51.2, y = 42.9, radius = 60, short = "Thorium", note = "Burning Steppes northern ridge Thorium + Dense Stone (EK)!" },
          },
          recipes = {
              { kind = "drop", name = "Plans: Imperial Plate Belt", skill = 240, itemId = 12688, source = "Quest reward: Gadgetzan Thorium quests (Derotain Mudsipper, Tanaris 51.4, 28.7)" },
              { kind = "drop", name = "Plans: Lionheart Helm", skill = 300, itemId = 12717, source = "World Drop L55-60", note = "Warrior BiS!" },
              { kind = "drop", name = "Plans: Arcanite Reaper", skill = 300, itemId = 12838, source = "Bannok Grimaxe (LBRS)" },
          },
          options = {
              { name = "Thorium Bracers (240-260) -> Imperial Plate Belt/Bracers (260-275) -> Thorium Boots (275-290) -> Imperial Plate Boots (290-300)", crafts = 65, tip = "All orange/yellow on WoW Forever (Imperial Plate Boots/Helm yel 290, grey 310)!",
                mats = { { itemId = 12359, name = "Thorium Bar", perCraft = 8 } } },
              { name = "Radiant Belt (245-265) -> Radiant Breastplate (265-280) -> Radiant Boots / Leggings (280-300)", crafts = 65,
                mats = { { itemId = 12359, name = "Thorium Bar", perCraft = 10 } } },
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
        { kind = "step", faction = "Alliance",
          locs = {
              { npc = "Lilliam Sparkspindle", zone = "Stormwind City", x = 62.1, y = 30.3 },
              { npc = "Springspindle Fizzlegear", zone = "Ironforge", x = 68.5, y = 43.5 },
          },
          step = {
            target = "Lilliam Sparkspindle",
            trainGoal = "Learn |cSLG_WARN_Apprentice Engineering|r & buy a |cSLG_LOOT_Blacksmith Hammer|r.",
            notes = { "Talk to |cSLG_NPC_Lilliam Sparkspindle|r in Stormwind Dwarven District (or |cSLG_NPC_Springspindle Fizzlegear|r in Ironforge 68.5, 43.5) to learn |cSLG_WARN_Apprentice Engineering|r and buy a |cSLG_LOOT_Blacksmith Hammer|r + |cSLG_LOOT_Arclight Spanner|r mats!" },
            waypoints = { { zone = "Stormwind City", x = 62.1, y = 30.3 } },
            actions = { { type = "skill", prof = "Engineering", maxRank = 75, text = "Learn Apprentice Engineering" } },
        } },
        { kind = "step", faction = "Horde",
          locs = {
              { npc = "Roxxik", zone = "Orgrimmar", x = 76.2, y = 25.2 },
              { npc = "Graham Van Talen", zone = "Undercity", x = 75.3, y = 73.1 },
          },
          step = {
            target = "Roxxik",
            trainGoal = "Learn |cSLG_WARN_Apprentice Engineering|r & buy a |cSLG_LOOT_Blacksmith Hammer|r.",
            notes = { "Talk to |cSLG_NPC_Roxxik|r in Orgrimmar Valley of Honor (or |cSLG_NPC_Graham Van Talen|r in Undercity 75.3, 73.1) to learn |cSLG_WARN_Apprentice Engineering|r and buy a |cSLG_LOOT_Blacksmith Hammer|r!" },
            waypoints = { { zone = "Orgrimmar", x = 76.2, y = 25.2 } },
            actions = { { type = "skill", prof = "Engineering", maxRank = 75, text = "Learn Apprentice Engineering" } },
        } },

        { kind = "bracket", fromSkill = 1, toSkill = 75, charLvl = { 1, 16 },
          headerNote = "|cSLG_WARN_1-75 (POWDER, BOLTS, OR BOMBS FROM PARTS IN BAGS!):|r",
          milestone = "Arclight Spanner (50, required tool!), Rough Copper Bombs (30, AoE stun!), & Rough Boomstick (50)!",
          farm = {
              Alliance = {
                  { zone = "Dun Morogh", x = 54.0, y = 48.0, radius = 60, short = "Copper/Stone", note = "Dun Morogh perimeter Copper + Rough Stone!" },
                  { zone = "Elwynn Forest", x = 62.0, y = 48.0, radius = 60, short = "Copper/Stone", note = "Northern Elwynn ridge Copper + Rough Stone!" },
                  { zone = "Darkshore", x = 44.0, y = 48.0, radius = 60, short = "Copper/Stone", note = "Darkshore hills Copper + Rough Stone (Kalimdor)!" },
              },
              Horde = {
                  { zone = "Durotar", x = 48.0, y = 44.0, radius = 60, short = "Copper/Stone", note = "Durotar canyon walls Copper + Rough Stone!" },
                  { zone = "Tirisfal Glades", x = 58.0, y = 44.0, radius = 60, short = "Copper/Stone", note = "Tirisfal hills Copper + Rough Stone (EK)!" },
                  { zone = "Mulgore", x = 52.0, y = 46.0, radius = 60, short = "Copper/Stone", note = "Mulgore cliffs Copper + Rough Stone!" },
              },
          },
          recipes = {
              { kind = "drop", name = "Schematic: Mechanical Squirrel", skill = 75, itemId = 4408, source = "World Drop L10-25", note = "classic pet!" },
          },
          options = {
              { name = "Rough Blasting Powder (1-40) -> Handful of Copper Bolts (40-50) -> Arclight Spanner -> Copper Tube (50-75)", crafts = 80, tip = "Save all Blasting Powder, Bolts & Copper Tubes — they craft directly into bombs & goggles! Train Journeyman at 50.",
                produces = { itemId = 4357, perCraft = 1 },
                mats = {
                    { itemId = 2835, name = "Rough Stone", perCraft = 1 },
                    { itemId = 2840, name = "Copper Bar", perCraft = 1 },
                } },
              { name = "Rough Dynamite / Rough Copper Bomb (from Powder & Bolts in bags)", crafts = 50, tip = "Uses Rough Blasting Powder & Copper Bolts ALREADY in your bags — zero extra stone/ore needed!",
                mats = {
                    { itemId = 4357, name = "Rough Blasting Powder", perCraft = 2 },
                    { itemId = 4359, name = "Handful of Copper Bolts", perCraft = 1 },
                    { itemId = 2589, name = "Linen Cloth", perCraft = 1 },
                } },
          } },

        { kind = "step", faction = "Alliance",
          locs = {
              { npc = "Lilliam Sparkspindle", zone = "Stormwind City", x = 62.1, y = 30.3 },
              { npc = "Springspindle Fizzlegear", zone = "Ironforge", x = 68.5, y = 43.5 },
          },
          step = {
            target = "Lilliam Sparkspindle",
            trainGoal = "Train |cSLG_WARN_Journeyman Engineering (cap 150)|r.",
            notes = { "Train |cSLG_WARN_Journeyman Engineering (cap 150)|r with |cSLG_NPC_Lilliam Sparkspindle|r (Stormwind) or |cSLG_NPC_Springspindle Fizzlegear|r (Ironforge)." },
            waypoints = { { zone = "Stormwind City", x = 62.1, y = 30.3 } },
            actions = { { type = "skill", prof = "Engineering", maxRank = 150, text = "Train Journeyman Engineering" } },
        } },
        { kind = "step", faction = "Horde",
          locs = {
              { npc = "Roxxik", zone = "Orgrimmar", x = 76.2, y = 25.2 },
              { npc = "Graham Van Talen", zone = "Undercity", x = 75.3, y = 73.1 },
          },
          step = {
            target = "Roxxik",
            trainGoal = "Train |cSLG_WARN_Journeyman Engineering (cap 150)|r.",
            notes = { "Train |cSLG_WARN_Journeyman Engineering (cap 150)|r with |cSLG_NPC_Roxxik|r (Orgrimmar) or |cSLG_NPC_Graham Van Talen|r (Undercity)." },
            waypoints = { { zone = "Orgrimmar", x = 76.2, y = 25.2 } },
            actions = { { type = "skill", prof = "Engineering", maxRank = 150, text = "Train Journeyman Engineering" } },
        } },

        { kind = "bracket", fromSkill = 75, toSkill = 150, charLvl = { 16, 28 },
          headerNote = "|cSLG_WARN_75-150 (COARSE/HEAVY POWDER, TUBES OR BOMBS/GOGGLES!):|r",
          milestone = "Flying Tiger Goggles (100, L15: +4 Sta, +4 Spi — fills empty Head!), Target Dummy (85), & Small Bronze Bombs (120)!",
          farm = {
              Alliance = {
                  { zone = "Redridge Mountains", x = 42.0, y = 32.0, radius = 60, short = "Tin/Coarse", note = "Northern Redridge Tin, Copper & Coarse Stone!" },
                  { zone = "Wetlands", x = 44.0, y = 34.0, radius = 60, short = "Tin/Silver", note = "Wetlands hills Tin, Silver & Coarse Stone!" },
                  { zone = "Ashenvale", x = 48.0, y = 44.0, radius = 60, short = "Tin/Coarse", note = "Ashenvale hills Tin & Coarse Stone (Kalimdor)!" },
              },
              Horde = {
                  { zone = "Hillsbrad Foothills", x = 46.0, y = 32.0, radius = 60, short = "Tin/Silver", note = "Northern Hillsbrad Tin, Silver & Coarse Stone (EK)!" },
                  { zone = "The Barrens", x = 48.0, y = 62.0, radius = 60, short = "Tin/Copper", note = "Southern Barrens Tin, Copper & Coarse Stone!" },
                  { zone = "Stonetalon Mountains", x = 58.0, y = 56.0, radius = 60, short = "Tin/Coarse", note = "Windshear Crag Tin & Coarse Stone (Kalimdor)!" },
              },
          },
          recipes = {
              { kind = "drop", name = "Schematic: Bright-Eye Goggles", skill = 175, itemId = 10601, source = "World drop / AH (no vendor on Forever)" },
              { kind = "vendor", faction = "Alliance", name = "Schematic: Gnomish Universal Remote", skill = 125, itemId = 7560, npc = "Gearcutter Cogspinner", zone = "Ironforge", x = 68.0, y = 43.5, limited = true },
              { kind = "vendor", faction = "Horde",    name = "Schematic: Gnomish Universal Remote", skill = 125, itemId = 7560, npc = "Jinky Twizzlefixxit", zone = "Thousand Needles", x = 77.6, y = 77.8, limited = true },
              { kind = "drop", name = "Schematic: Shadow Goggles", skill = 120, itemId = 4410, source = "World Drop L18-28", note = "+9 Shadow SP!" },
              { kind = "drop", name = "Schematic: Goblin Jumper Cables", skill = 165, itemId = 7561, source = "World Drop / AH Watch", note = "out-of-combat ress!" },
          },
          options = {
              { name = "Coarse Blasting Powder (75-90) -> Silver Contact (90-105) -> Bronze Tube (105-125) -> Heavy Powder / Gizmo (125-150)", crafts = 80, tip = "Bronze Tube turns grey at 135 — switch to Heavy Blasting Powder (125) & Whirring Bronze Gizmo (125-150) at 125!",
                produces = { itemId = 4364, perCraft = 1 },
                mats = {
                    { itemId = 2836, name = "Coarse Stone", perCraft = 1 },
                    { itemId = 2841, name = "Bronze Bar", perCraft = 2 },
                } },
              { name = "Coarse Dynamite (75-90) -> Small Bronze Bomb (120-145) -> Bronze Framework (145-150)", crafts = 55, tip = "Coarse Dynamite turns grey at 95 — bridge 90-120 with Silver Contact / Bronze Tube, then use Powder on Small Bronze Bombs!",
                mats = {
                    { itemId = 4364, name = "Coarse Blasting Powder", perCraft = 3 },
                    { itemId = 2589, name = "Linen Cloth", perCraft = 1 },
                } },
              { name = "Heavy Blasting Powder + Whirring Bronze Gizmo", crafts = 80,
                produces = { itemId = 4377, perCraft = 1 },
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

        { kind = "bracket", fromSkill = 150, toSkill = 205, charLvl = { 28, 40 },
          headerNote = "|cSLG_WARN_150-205 (SOLID POWDER, IRON GRENADES & STRUTS!):|r",
          milestone = "Iron Grenade (175, 3s AoE stun!), Shadow Goggles / Green Tinted Goggles (150), & Advanced Target Dummy (185)!",
          farm = {
              { zone = "Arathi Highlands", x = 48.0, y = 44.0, radius = 60, short = "Iron/Heavy", note = "Arathi perimeter Iron & Heavy Stone loop (EK)!" },
              { zone = "Badlands", x = 52.0, y = 44.0, radius = 60, short = "Iron/Mithril", note = "Badlands outer ring Iron, Mithril & Solid Stone (EK)!" },
              { zone = "Thousand Needles", x = 44.0, y = 44.0, radius = 60, short = "Iron/Heavy", note = "Thousand Needles canyons Iron & Heavy Stone (Kalimdor)!" },
              { zone = "Desolace", x = 52.0, y = 46.0, radius = 60, short = "Iron/Heavy", note = "Desolace hills Iron & Heavy Stone (Kalimdor)!" },
          },
          recipes = {
              { kind = "vendor", name = "Schematic: Deadly Scope", skill = 210, itemId = 10602, npc = "Knaz Blunderflame", zone = "Stranglethorn Vale", x = 51.0, y = 35.5, limited = true, note = "also Yuka Screwspigot, Burning Steppes 66, 22" },
              { kind = "drop", name = "Schematic: Parachute Cloak", skill = 225, itemId = 10606, source = "World Drop / AH Watch", note = "fall-damage lifesaver!" },
              { kind = "drop", name = "Schematic: Catseye Ultra Goggles", skill = 220, itemId = 10603, source = "World Drop L35-48" },
          },
          options = {
              { name = "Gold Power Core (150-160) -> Iron Strut (160-175) -> Solid Blasting Powder (175-195) -> Mithril Tube (195-205)", crafts = 60, tip = "Craft Gold Power Core / Iron Strut from 150-175, then Solid Blasting Powder (175-195, grey at 195) -> Mithril Tube (195-205)!",
                produces = { itemId = 10505, perCraft = 1 },
                mats = {
                    { itemId = 7912, name = "Solid Stone", perCraft = 2 },
                    { itemId = 3575, name = "Iron Bar", perCraft = 1 },
                } },
              { name = "Bronze Framework (150-175) -> Iron Grenade (175-205, from Heavy Powder in bags)", crafts = 55, tip = "Iron Grenade unlocks at 175 — uses Heavy Blasting Powder ALREADY in your bags!",
                mats = {
                    { itemId = 3575, name = "Iron Bar", perCraft = 1 },
                    { itemId = 4377, name = "Heavy Blasting Powder", perCraft = 1 },
                    { itemId = 4306, name = "Silk Cloth", perCraft = 1 },
                } },
              { name = "Iron Strut (160-175) -> Solid Dynamite (175-195) -> Mithril Tube (195-205)", crafts = 50, tip = "Solid Dynamite turns grey at 195 — finish 195-205 with Mithril Tube!",
                mats = {
                    { itemId = 10505, name = "Solid Blasting Powder", perCraft = 1 },
                    { itemId = 4306,  name = "Silk Cloth", perCraft = 1 },
                } },
          } },

        { kind = "step", step = {
            target = "Buzzek Bracketswing",
            notes = { "|cSLG_WARN_ARTISAN ENGINEERING (L35+):|r Travel to Gadgetzan, Tanaris and train |cSLG_WARN_Artisan Engineering (cap 300)|r from |cSLG_NPC_Buzzek Bracketswing|r! (Also check |cSLG_NPC_Oglethorpe Obnoticus|r in Booty Bay for specialization quests.)" },
            waypoints = { { zone = "Tanaris", x = 52.3, y = 27.7 } },
            trainGoal = "Train |cSLG_WARN_Artisan Engineering (cap 300)|r (level 35+).",
            actions = { { type = "skill", prof = "Engineering", maxRank = 300, text = "Train Artisan Engineering (cap 300)" } },
        } },

        { kind = "bracket", fromSkill = 205, toSkill = 260, charLvl = { 38, 50 },
          headerNote = "|cSLG_WARN_205-260 (TRIGGERS, CASINGS & HI-EXPLOSIVE BOMBS!):|r",
          milestone = "Green Lens (245, L45 BiS helm with +SP/+Frost/+Shadow!), Goblin Sapper Charge (205), & Mithril Frag Bombs!",
          farm = {
              { zone = "Badlands", x = 52.0, y = 44.0, radius = 60, short = "Mithril/Solid", note = "Badlands outer ring — fastest Mithril + Solid Stone in EK!" },
              { zone = "Tanaris", x = 45.5, y = 42.0, radius = 60, short = "Mithril/Solid", note = "Tanaris dunes Mithril + Solid Stone (Kalimdor)!" },
              { zone = "The Hinterlands", x = 54.0, y = 48.0, radius = 60, short = "Mithril", note = "Hinterlands cliffs Mithril + Solid Stone (EK)!" },
              { zone = "Feralas", x = 52.0, y = 46.0, radius = 60, short = "Mithril", note = "Feralas hills Mithril + Solid Stone (Kalimdor)!" },
          },
          recipes = {
              { kind = "vendor", name = "Schematic: Mithril Mechanical Dragonling", skill = 250, itemId = 10609, npc = "Ruppo Zipcoil", zone = "The Hinterlands", x = 34.2, y = 37.8, limited = true },
              { kind = "drop", name = "Schematic: Sniper Scope", skill = 240, itemId = 10608, source = "World Drop L42-55", note = "+7 ranged dmg!" },
          },
          options = {
              { name = "Unstable Trigger -> Mithril Casing -> Hi-Explosive Bomb -> Dense Blasting Powder (250-260)", crafts = 60, tip = "Every Mithril Casing + Unstable Trigger chains into Hi-Explosive Bombs!",
                produces = { itemId = 10561, perCraft = 1 },
                mats = {
                    { itemId = 3860,  name = "Mithril Bar", perCraft = 2 },
                    { itemId = 10505, name = "Solid Blasting Powder", perCraft = 1 },
                    { itemId = 4338,  name = "Mageweave Cloth", perCraft = 1 },
                } },
              { name = "Hi-Explosive Bomb (from Mithril Casing + Unstable Trigger in bags)", crafts = 40, tip = "Uses Mithril Casings & Unstable Triggers ALREADY in your bags!",
                mats = {
                    { itemId = 10561, name = "Mithril Casing", perCraft = 2 },
                    { itemId = 10560, name = "Unstable Trigger", perCraft = 1 },
                    { itemId = 10505, name = "Solid Blasting Powder", perCraft = 2 },
                } },
              { name = "Mithril Frag Bomb (215-240) -> Hi-Explosive Bomb (235-250) -> Dense Powder (250-260)", crafts = 60, tip = "Mithril Frag Bomb turns grey at 245 — finish with Hi-Explosive Bomb & Dense Blasting Powder!",
                mats = {
                    { itemId = 3860, name = "Mithril Bar", perCraft = 3 },
                    { itemId = 7912, name = "Solid Stone", perCraft = 2 },
                } },
          } },

        { kind = "bracket", fromSkill = 260, toSkill = 300, charLvl = { 50, 60 },
          headerNote = "|cSLG_WARN_260-300 (THORIUM WIDGETS -> THORIUM GRENADES / TUBES!):|r",
          milestone = "Thorium Grenade (260, raid/PvP stun!), Masterwork Target Dummy (275), & Arcanite Dragonling / Sniper Scope (300)!",
          farm = {
              { zone = "Un'Goro Crater", x = 52.0, y = 50.0, radius = 60, short = "Thorium/Dense", note = "Un'Goro crater wall Thorium + Dense Stone loop (Kalimdor)!" },
              { zone = "Eastern Plaguelands", x = 54.0, y = 50.0, radius = 60, short = "Rich Thorium", note = "EPL Rich Thorium + Dense Stone loop (EK)!" },
              { zone = "Winterspring", x = 54.0, y = 48.0, radius = 60, short = "Rich Thorium", note = "Winterspring mountain Rich Thorium loop (Kalimdor)!" },
              { zone = "Burning Steppes", x = 51.2, y = 42.9, radius = 60, short = "Thorium", note = "Burning Steppes Thorium + Dense Stone (EK)!" },
          },
          recipes = {
              { kind = "vendor", faction = "Alliance", name = "Schematic: Thorium Widget", skill = 260, itemId = 16042, npc = "Gearcutter Cogspinner", zone = "Ironforge", x = 68.0, y = 43.5, limited = true },
              { kind = "vendor", faction = "Horde",    name = "Schematic: Thorium Widget", skill = 260, itemId = 16042, npc = "Sovik", zone = "Orgrimmar", x = 75.4, y = 25.0, limited = true },
              { kind = "vendor", name = "Schematic: Gyrofreeze Ice Reflector", skill = 260, itemId = 18652, npc = "Xizzer Fizzbolt", zone = "Winterspring", x = 60.8, y = 38.6, limited = true, note = "PvP trinket!" },
              { kind = "drop", name = "Schematic: Arcanite Dragonling", skill = 300, itemId = 16054, source = "Cobalt Mageweaver (Winterspring)" },
          },
          options = {
              { name = "Thorium Widget (260-285) -> Thorium Tube / Thorium Shells (285-300)", crafts = 45, tip = "Thorium Widgets (3x Thorium + 1x Runecloth) are one of the cleanest, cheapest 260-285 paths — save Widgets for Thorium Grenades!",
                produces = { itemId = 15994, perCraft = 1 },
                mats = {
                    { itemId = 12359, name = "Thorium Bar", perCraft = 3 },
                    { itemId = 14047, name = "Runecloth", perCraft = 1 },
                } },
              { name = "Thorium Grenade (from Thorium Widgets in bags)", crafts = 35, tip = "Uses Thorium Widgets & Dense Blasting Powder ALREADY in your bags!",
                mats = {
                    { itemId = 15994, name = "Thorium Widget", perCraft = 1 },
                    { itemId = 12359, name = "Thorium Bar", perCraft = 3 },
                    { itemId = 15992, name = "Dense Blasting Powder", perCraft = 3 },
                    { itemId = 14047, name = "Runecloth", perCraft = 3 },
                } },
              { name = "Dense Dynamite (260-265) -> Thorium Widget (265-285) -> Thorium Shells (285-300)", crafts = 45, tip = "Dense Dynamite turns grey at 270 — craft to 265, then switch to Thorium Widget & Thorium Shells/Tube to 300!",
                produces = { itemId = 15992, perCraft = 1 },
                mats = {
                    { itemId = 12365, name = "Dense Stone", perCraft = 4 },
                    { itemId = 14047, name = "Runecloth", perCraft = 3 },
                } },
          } },
    },
})
