-- ============================================================================
-- Sharpie's Leveling Guide — Guides\Professions_Secondary.lua
-- WoW Forever 1-300 Secondary Profession Routes (First Aid, Cooking, Fishing).
-- Price-optimized against live Forever-US reagent costs with live skill tracking.
-- Copyright (c) 2026 SuperSharpie. All Rights Reserved.
-- ============================================================================

local _, SLG = ...

-- ============================================================================
-- 1. First Aid (1-300) — Bandages + Forever Healing Potions + Artisan Triage
-- ============================================================================
SLG:RegisterGuide({
    id = "prof_first_aid",
    name = "First Aid (1-300)",
    pack = "professions",
    profName = "First Aid",
    group = "WoW Forever Professions",
    subgroup = "Secondary Professions (1-300)",
    minLevel = 1, maxLevel = 60,
    steps = {
        { faction = "Alliance", target = "Shaina Fuller",
          notes = { "Talk to |cSLG_NPC_Shaina Fuller|r in Stormwind Cathedral Square (or |cSLG_NPC_Nissa Firestone|r in Ironforge 55.1, 58.3) to learn |cSLG_WARN_Apprentice First Aid|r.", "In WoW Forever, |cSLG_OBJ_Healing Potions|r moved from Alchemy to First Aid — check your trainer for potion recipes alongside bandages!" },
          waypoints = { { zone = "Stormwind City", x = 53.0, y = 44.7 } },
          actions = { { type = "skill", prof = "First Aid", maxRank = 75, text = "Learn Apprentice First Aid" } } },
        { faction = "Horde", target = "Arnok",
          notes = { "Talk to |cSLG_NPC_Arnok|r in Orgrimmar Valley of Spirits (or |cSLG_NPC_Mary Edras|r in Undercity 73.2, 55.1) to learn |cSLG_WARN_Apprentice First Aid|r.", "In WoW Forever, |cSLG_OBJ_Healing Potions|r moved from Alchemy to First Aid — check your trainer for potion recipes alongside bandages!" },
          waypoints = { { zone = "Orgrimmar", x = 34.2, y = 84.6 } },
          actions = { { type = "skill", prof = "First Aid", maxRank = 75, text = "Learn Apprentice First Aid" } } },

        { notes = { "|cSLG_WARN_1-80 SHOPPING LIST:|r Gather or buy ~150 |cSLG_LOOT_Linen Cloth|r (very cheap on AH). Auto-skips once you pass First Aid 80.", "|cSLG_OBJ_SELF-FARM (0g):|r Westfall Defias / Loch Modan Kobolds (Alliance) or Barrens Razormane Quilboars (Horde)." },
          actions = { { type = "collect", itemId = 2589, count = 150, includeBank = true, prof = "First Aid", untilSkill = 80, text = "Linen Cloth" } } },
        { notes = { "Craft |cSLG_OBJ_Linen Bandage|r (1x Linen Cloth) until First Aid 40." },
          actions = { { type = "skill", prof = "First Aid", level = 40, text = "Craft Linen Bandages to 40" } } },

        { faction = "Alliance", target = "Shaina Fuller",
          notes = { "Train |cSLG_WARN_Heavy Linen Bandage|r at 40 and |cSLG_WARN_Journeyman First Aid|r at 50 (with |cSLG_NPC_Shaina Fuller|r or |cSLG_NPC_Nissa Firestone|r)." },
          waypoints = { { zone = "Stormwind City", x = 53.0, y = 44.7 } },
          actions = {
              { type = "skill", prof = "First Aid", level = 50, text = "Craft Heavy Linen Bandages to 50" },
              { type = "skill", prof = "First Aid", maxRank = 150, text = "Train Journeyman First Aid" },
          } },
        { faction = "Horde", target = "Arnok",
          notes = { "Train |cSLG_WARN_Heavy Linen Bandage|r at 40 and |cSLG_WARN_Journeyman First Aid|r at 50 (with |cSLG_NPC_Arnok|r or |cSLG_NPC_Mary Edras|r)." },
          waypoints = { { zone = "Orgrimmar", x = 34.2, y = 84.6 } },
          actions = {
              { type = "skill", prof = "First Aid", level = 50, text = "Craft Heavy Linen Bandages to 50" },
              { type = "skill", prof = "First Aid", maxRank = 150, text = "Train Journeyman First Aid" },
          } },

        { notes = { "Finish crafting |cSLG_OBJ_Heavy Linen Bandage|r (2x Linen Cloth) to First Aid 80." },
          actions = { { type = "skill", prof = "First Aid", level = 80, text = "Craft Heavy Linen Bandages to 80" } } },

        { notes = { "|cSLG_WARN_80-150 SHOPPING LIST:|r Gather or buy ~95 |cSLG_LOOT_Wool Cloth|r.", "|cSLG_OBJ_SELF-FARM (0g):|r Redridge Gnolls / Deadmines tunnel / Wetlands Mosshide Gnolls (Alliance) or Southern Barrens Bristlebacks (Horde)." },
          actions = { { type = "collect", itemId = 2592, count = 95, includeBank = true, prof = "First Aid", untilSkill = 150, text = "Wool Cloth" } } },
        { notes = { "Train |cSLG_WARN_Wool Bandage|r (at 80) and craft it to First Aid 115, then train |cSLG_WARN_Heavy Wool Bandage|r (at 115) and craft to 150.", "|cSLG_WARN_LEGACY BONUS:|r Hitting 150 First Aid unlocks Legacy Points on WoW Forever!" },
          actions = {
              { type = "skill", prof = "First Aid", level = 115, text = "Craft Wool Bandages to 115" },
              { type = "skill", prof = "First Aid", level = 150, text = "Craft Heavy Wool Bandages to 150" },
          } },

        { faction = "Alliance", target = "Deneb Walker",
          notes = { "|cSLG_WARN_EXPERT FIRST AID BOOK:|r Travel to Stromgarde Keep, Arathi Highlands and buy ALL THREE manuals from |cSLG_NPC_Deneb Walker|r:", "1) |cSLG_LOOT_Expert First Aid - Under Wraps|r (read now!)\n2) |cSLG_LOOT_Manual: Heavy Silk Bandage|r (keep for 180)\n3) |cSLG_LOOT_Manual: Mageweave Bandage|r (keep for 210)" },
          waypoints = { { zone = "Arathi Highlands", x = 27.0, y = 58.8 } },
          actions = { { type = "skill", prof = "First Aid", maxRank = 225, text = "Read Expert First Aid - Under Wraps" } } },
        { faction = "Horde", target = "Balai Lok'Wein",
          notes = { "|cSLG_WARN_EXPERT FIRST AID BOOK:|r Travel to Brackenwall Village, Dustwallow Marsh and buy ALL THREE manuals from |cSLG_NPC_Balai Lok'Wein|r:", "1) |cSLG_LOOT_Expert First Aid - Under Wraps|r (read now!)\n2) |cSLG_LOOT_Manual: Heavy Silk Bandage|r (keep for 180)\n3) |cSLG_LOOT_Manual: Mageweave Bandage|r (keep for 210)" },
          waypoints = { { zone = "Dustwallow Marsh", x = 36.5, y = 30.4 } },
          actions = { { type = "skill", prof = "First Aid", maxRank = 225, text = "Read Expert First Aid - Under Wraps" } } },

        { notes = { "|cSLG_WARN_150-210 SHOPPING LIST:|r Gather or buy ~125 |cSLG_LOOT_Silk Cloth|r.", "|cSLG_OBJ_SELF-FARM (0g):|r Wetlands Dragonmaw Orcs / Hillsbrad Durnholde Syndicate (L23-28), or Scarlet Monastery (L32+)." },
          actions = { { type = "collect", itemId = 4306, count = 125, includeBank = true, prof = "First Aid", untilSkill = 210, text = "Silk Cloth" } } },
        { notes = { "Train |cSLG_WARN_Silk Bandage|r at any First Aid trainer and craft to 180. Then read |cSLG_LOOT_Manual: Heavy Silk Bandage|r and craft to 210." },
          actions = {
              { type = "skill", prof = "First Aid", level = 180, text = "Craft Silk Bandages to 180" },
              { type = "skill", prof = "First Aid", level = 210, text = "Craft Heavy Silk Bandages to 210" },
          } },

        { notes = { "|cSLG_WARN_210-260 SHOPPING LIST:|r Gather or buy ~120 |cSLG_LOOT_Mageweave Cloth|r.", "|cSLG_OBJ_SELF-FARM (0g):|r Tanaris Wastewander Bandits (62, 34), Feralas Woodpaw Gnolls, or Zul'Farrak." },
          actions = { { type = "collect", itemId = 4338, count = 120, includeBank = true, prof = "First Aid", untilSkill = 260, text = "Mageweave Cloth" } } },
        { notes = { "Read |cSLG_LOOT_Manual: Mageweave Bandage|r and craft |cSLG_OBJ_Mageweave Bandage|r to First Aid 225 (also requires Character Level 35 for Artisan Triage!)." },
          actions = {
              { type = "skill", prof = "First Aid", level = 225, text = "Craft Mageweave Bandages to 225" },
              { type = "xp", level = 35, text = "Reach Character Level 35 for Artisan Triage" },
          } },

        { faction = "Alliance", target = "Doctor Gustaf VanHowzen",
          notes = { "|cSLG_WARN_ARTISAN FIRST AID (TRIAGE):|r Inside Theramore Keep, talk to |cSLG_NPC_Doctor Gustaf VanHowzen|r to accept & complete |cSLG_OBJ_Triage|r!", "TIP: Bind the Triage Bandage to a key, prioritize |cSLG_MOB_Critically Injured|r patients first, then Badly Injured, then Injured." },
          waypoints = { { zone = "Dustwallow Marsh", x = 67.8, y = 49.0 } },
          actions = {
              { type = "accept", qid = 6624, text = "Accept Triage" },
              { type = "turnin", qid = 6624, text = "Turn in Triage" },
              { type = "skill", prof = "First Aid", maxRank = 300, text = "Unlock Artisan First Aid (cap 300)" },
          } },
        { faction = "Horde", target = "Doctor Gregory Victor",
          notes = { "|cSLG_WARN_ARTISAN FIRST AID (TRIAGE):|r In Hammerfall, Arathi Highlands, talk to |cSLG_NPC_Doctor Gregory Victor|r to accept & complete |cSLG_OBJ_Triage|r!", "TIP: Bind the Triage Bandage to a key, prioritize |cSLG_MOB_Critically Injured|r patients first, then Badly Injured, then Injured." },
          waypoints = { { zone = "Arathi Highlands", x = 73.4, y = 36.9 } },
          actions = {
              { type = "accept", qid = 6622, text = "Accept Triage" },
              { type = "turnin", qid = 6622, text = "Turn in Triage" },
              { type = "skill", prof = "First Aid", maxRank = 300, text = "Unlock Artisan First Aid (cap 300)" },
          } },

        { notes = { "Talk to the Doctor again after Triage to learn |cSLG_WARN_Heavy Mageweave Bandage|r (at 240, or craft Mageweave to 240 first), then craft |cSLG_OBJ_Heavy Mageweave Bandage|r to First Aid 260." },
          actions = { { type = "skill", prof = "First Aid", level = 260, text = "Craft Heavy Mageweave Bandages to 260" } } },

        { notes = { "|cSLG_WARN_260-300 SHOPPING LIST:|r Gather or buy ~160 |cSLG_LOOT_Runecloth|r.", "|cSLG_OBJ_SELF-FARM (0g):|r Western Plaguelands Sorrow Hill (50, 78) / Scarlet Crusade or Azshara Blood Elves (54, 28)." },
          actions = { { type = "collect", itemId = 14047, count = 160, includeBank = true, prof = "First Aid", untilSkill = 300, text = "Runecloth" } } },
        { notes = { "Learn |cSLG_WARN_Runecloth Bandage|r (at 260) and |cSLG_WARN_Heavy Runecloth Bandage|r (at 290) from your Triage Doctor, and craft straight to |cSLG_OBJ_First Aid 300|r!" },
          actions = {
              { type = "skill", prof = "First Aid", level = 290, text = "Craft Runecloth Bandages to 290" },
              { type = "skill", prof = "First Aid", level = 300, text = "Craft Heavy Runecloth Bandages to 300!" },
          } },
    },
})

-- ============================================================================
-- 2. Cooking (1-300 · Live AH-Optimized — Auto-Picks Cheapest Fish/Meat/Clams!)
-- ============================================================================
SLG.Professions:RegisterDynamicGuide({
    id = "prof_cooking",
    name = "Cooking (1-300 · Live AH-Smart)",
    profName = "Cooking",
    group = "WoW Forever Professions",
    subgroup = "Secondary Professions (1-300)",
    minLevel = 1, maxLevel = 60,
    entries = {
        { kind = "step", faction = "Alliance",
          locs = {
              { npc = "Stephen Ryback", zone = "Stormwind City", x = 78.2, y = 53.1 },
              { npc = "Daryl Riknussun", zone = "Ironforge", x = 60.1, y = 36.4 },
          },
          step = {
            target = "Stephen Ryback",
            trainGoal = "Learn |cSLG_WARN_Apprentice Cooking|r.",
            notes = { "Talk to |cSLG_NPC_Stephen Ryback|r in Stormwind (or |cSLG_NPC_Daryl Riknussun|r in Ironforge 60.1, 36.4) to learn |cSLG_WARN_Apprentice Cooking|r.", "|cSLG_WARN_LIVE PRICING:|r Automatically compares Fish, Meat & Clam recipes against your live AH prices (TSM/Auctionator) + bags/bank! Run |cSLG_OBJ_/slg prof refresh|r anytime." },
            waypoints = { { zone = "Stormwind City", x = 78.2, y = 53.1 } },
            actions = { { type = "skill", prof = "Cooking", maxRank = 75, text = "Learn Apprentice Cooking" } },
        } },
        { kind = "step", faction = "Horde",
          locs = {
              { npc = "Zamja", zone = "Orgrimmar", x = 57.4, y = 54.0 },
              { npc = "Aska Mistrunner", zone = "Thunder Bluff", x = 50.7, y = 53.1 },
          },
          step = {
            target = "Zamja",
            trainGoal = "Learn |cSLG_WARN_Apprentice Cooking|r.",
            notes = { "Talk to |cSLG_NPC_Zamja|r in Orgrimmar (or |cSLG_NPC_Aska Mistrunner|r in Thunder Bluff 50.7, 53.1) to learn |cSLG_WARN_Apprentice Cooking|r.", "|cSLG_WARN_LIVE PRICING:|r Automatically compares Fish, Meat & Clam recipes against your live AH prices (TSM/Auctionator) + bags/bank! Run |cSLG_OBJ_/slg prof refresh|r anytime." },
            waypoints = { { zone = "Orgrimmar", x = 57.4, y = 54.0 } },
            actions = { { type = "skill", prof = "Cooking", maxRank = 75, text = "Learn Apprentice Cooking" } },
        } },

        { kind = "bracket", fromSkill = 1, toSkill = 50,
          headerNote = "|cSLG_WARN_BRACKET 1-50 (APPRENTICE):|r Cooked Well Fed food grants |cSLG_OBJ_+5% Kill XP|r on WoW Forever!",
          farm = {
              Alliance = {
                  { zone = "Elwynn Forest", x = 46.0, y = 62.0, radius = 55, short = "Crystal Lake/Wolves", note = "Fish Brilliant Smallfish in Crystal Lake or hunt Elwynn Wolves/Boars!" },
                  { zone = "Dun Morogh", x = 52.0, y = 48.0, radius = 55, short = "Boars/Wolves", note = "Kharanos Boars & Wolves + Iceflow Lake fishing!" },
                  { zone = "Darkshore", x = 38.0, y = 44.0, radius = 55, short = "Auberdine Coast", note = "Fish Brilliant Smallfish right off Auberdine docks (Kalimdor)!" },
              },
              Horde = {
                  { zone = "Durotar", x = 54.0, y = 44.0, radius = 55, short = "Boars/Coast", note = "Durotar Boars & Sen'jin coast Smallfish!" },
                  { zone = "Tirisfal Glades", x = 54.0, y = 52.0, radius = 55, short = "Brightwater Lake", note = "Fish Brilliant Smallfish in Brightwater Lake (EK)!" },
                  { zone = "Mulgore", x = 51.4, y = 54.0, radius = 55, short = "Wolves/Lake", note = "Stonebull Lake fishing & Mulgore Wolves!" },
              },
          },
          options = {
              { name = "Brilliant Smallfish", crafts = 55, recipeCost = 40, recipeItem = "Recipe: Brilliant Smallfish",
                vendor = {
                    Alliance = {
                        { npc = "Catherine Leland", zone = "Stormwind City", x = 55.1, y = 69.8 },
                        { npc = "Tansy Puddlefizz", zone = "Ironforge", x = 48.2, y = 6.5 },
                    },
                    Horde = {
                        { npc = "Shankys", zone = "Orgrimmar", x = 70.0, y = 29.8 },
                        { npc = "Lizbeth Cromwell", zone = "Undercity", x = 81.0, y = 30.8 },
                    },
                },
                mats = { { itemId = 6291, name = "Raw Brilliant Smallfish", perCraft = 1 } } },
              { name = "Spiced Wolf Meat", crafts = 55,
                mats = {
                    { itemId = 2672, name = "Stringy Wolf Meat", perCraft = 1 },
                    { itemId = 2678, name = "Mild Spices", perCraft = 1, vendorCost = 10 },
                } },
              { name = "Roasted Boar Meat", crafts = 55,
                mats = { { itemId = 769, name = "Chunk of Boar Meat", perCraft = 1 } } },
          } },

        { kind = "step", faction = "Alliance",
          locs = {
              { npc = "Stephen Ryback", zone = "Stormwind City", x = 78.2, y = 53.1 },
              { npc = "Daryl Riknussun", zone = "Ironforge", x = 60.1, y = 36.4 },
          },
          step = {
            target = "Stephen Ryback",
            trainGoal = "Train |cSLG_WARN_Journeyman Cooking (cap 150)|r.",
            notes = { "Train |cSLG_WARN_Journeyman Cooking (cap 150)|r with |cSLG_NPC_Stephen Ryback|r (Stormwind) or |cSLG_NPC_Daryl Riknussun|r (Ironforge)." },
            waypoints = { { zone = "Stormwind City", x = 78.2, y = 53.1 } },
            actions = { { type = "skill", prof = "Cooking", maxRank = 150, text = "Train Journeyman Cooking" } },
        } },
        { kind = "step", faction = "Horde",
          locs = {
              { npc = "Zamja", zone = "Orgrimmar", x = 57.4, y = 54.0 },
              { npc = "Aska Mistrunner", zone = "Thunder Bluff", x = 50.7, y = 53.1 },
          },
          step = {
            target = "Zamja",
            trainGoal = "Train |cSLG_WARN_Journeyman Cooking (cap 150)|r.",
            notes = { "Train |cSLG_WARN_Journeyman Cooking (cap 150)|r with |cSLG_NPC_Zamja|r (Orgrimmar) or |cSLG_NPC_Aska Mistrunner|r (Thunder Bluff)." },
            waypoints = { { zone = "Orgrimmar", x = 57.4, y = 54.0 } },
            actions = { { type = "skill", prof = "Cooking", maxRank = 150, text = "Train Journeyman Cooking" } },
        } },

        { kind = "bracket", fromSkill = 50, toSkill = 100, charLvl = { 10, 20 },
          headerNote = "|cSLG_WARN_BRACKET 50-100 (JOURNEYMAN):|r",
          farm = {
              Alliance = {
                  { zone = "Loch Modan", x = 40.8, y = 52.5, radius = 55, short = "The Loch", note = "Fish Longjaw Mud Snapper in The Loch & hunt Loch Bears!" },
                  { zone = "Redridge Mountains", x = 27.1, y = 48.6, radius = 55, short = "Lake Everstill", note = "Fish Longjaw Mud Snapper right in Lake Everstill!" },
                  { zone = "Westfall", x = 32.0, y = 44.0, radius = 55, short = "Coast/Coyotes", note = "Westfall Coyotes & coastal Clams/Snapper!" },
                  { zone = "Darkshore", x = 38.0, y = 44.0, radius = 55, short = "Coast/Bears", note = "Darkshore Bears & coastal fishing (Kalimdor)!" },
              },
              Horde = {
                  { zone = "The Barrens", x = 52.0, y = 42.0, radius = 55, short = "Oasis", note = "Fish Longjaw Mud Snapper in Barrens Oases!" },
                  { zone = "Silverpine Forest", x = 44.0, y = 44.0, radius = 55, short = "Bears/Lake", note = "Silverpine Bears & Lordamere Lake fishing (EK)!" },
                  { zone = "Hillsbrad Foothills", x = 48.0, y = 52.0, radius = 55, short = "Bears/River", note = "Hillsbrad Bears & river Snapper (EK)!" },
              },
          },
          recipes = {
              { kind = "drop", name = "Recipe: Savory Deviate Delight", skill = 85, itemId = 6661, source = "The Barrens World Drop / AH Watch", note = "Pirate/Ninja transform!" },
          },
          options = {
              { name = "Longjaw Mud Snapper", crafts = 60, recipeCost = 400, recipeItem = "Recipe: Longjaw Mud Snapper",
                vendor = {
                    Alliance = {
                        { npc = "Catherine Leland", zone = "Stormwind City", x = 55.1, y = 69.8 },
                        { npc = "Tansy Puddlefizz", zone = "Ironforge", x = 48.2, y = 6.5 },
                    },
                    Horde = {
                        { npc = "Shankys", zone = "Orgrimmar", x = 70.0, y = 29.8 },
                        { npc = "Lizbeth Cromwell", zone = "Undercity", x = 81.0, y = 30.8 },
                    },
                },
                mats = { { itemId = 6289, name = "Raw Longjaw Mud Snapper", perCraft = 1 } } },
              { name = "Smoked Bear Meat", crafts = 60,
                mats = { { itemId = 3173, name = "Bear Meat", perCraft = 1 } } },
              { name = "Boiled Clams", crafts = 60,
                mats = {
                    { itemId = 5503, name = "Clam Meat", perCraft = 1 },
                    { itemId = 159,  name = "Refreshing Spring Water", perCraft = 1, vendorCost = 5 },
                } },
              { name = "Coyote Steak", crafts = 60,
                mats = { { itemId = 2673, name = "Coyote Meat", perCraft = 1 } } },
          } },

        { kind = "bracket", fromSkill = 100, toSkill = 150,
          headerNote = "|cSLG_WARN_BRACKET 100-150 (JOURNEYMAN -> EXPERT):|r",
          farm = {
              { zone = "Wetlands", x = 24.0, y = 48.0, radius = 55, short = "River/Coast", note = "Fish Bristle Whisker Catfish along Wetlands rivers (EK)!" },
              { zone = "Hillsbrad Foothills", x = 52.0, y = 54.0, radius = 55, short = "River/Bears", note = "Fish Bristle Whisker Catfish & hunt Hillsbrad Bears (EK)!" },
              { zone = "Ashenvale", x = 47.6, y = 44.6, radius = 55, short = "River/Bears", note = "Fish Catfish in Falfarren River & hunt Ashenvale Bears (Kalimdor)!" },
              { zone = "Duskwood", x = 45.4, y = 59.6, radius = 55, short = "Wolves", note = "Hunt Duskwood Wolves for Lean Wolf Flank (EK)!" },
          },
          options = {
              { name = "Bristle Whisker Catfish", crafts = 60, recipeCost = 1200, recipeItem = "Recipe: Bristle Whisker Catfish",
                vendor = {
                    Alliance = {
                        { npc = "Harold Riggs", zone = "Wetlands", x = 8.1, y = 58.6 },
                        { npc = "Laird", zone = "Darkshore", x = 36.8, y = 44.3 },
                    },
                    Horde = { npc = "Kilxx", zone = "The Barrens", x = 62.8, y = 38.2, note = "Ratchet docks" },
                },
                mats = { { itemId = 6308, name = "Raw Bristle Whisker Catfish", perCraft = 1 } } },
              { name = "Lean Wolf Steak", crafts = 60,
                mats = {
                    { itemId = 1015, name = "Lean Wolf Flank", perCraft = 1 },
                    { itemId = 2678, name = "Mild Spices", perCraft = 1, vendorCost = 10 },
                } },
              { name = "Big Bear Steak", crafts = 60,
                mats = {
                    { itemId = 3730, name = "Big Bear Meat", perCraft = 1 },
                    { itemId = 2692, name = "Hot Spices", perCraft = 1, vendorCost = 40 },
                } },
          } },

        { kind = "step", faction = "Alliance", step = {
            target = "Shandrina",
            notes = { "|cSLG_WARN_EXPERT COOKBOOK (CAP 225):|r Buy & read |cSLG_LOOT_Expert Cookbook|r from |cSLG_NPC_Shandrina|r at Silverwind Refuge, Ashenvale (or buy on AH)." },
            waypoints = { { zone = "Ashenvale", x = 49.5, y = 67.1 } },
            actions = { { type = "skill", prof = "Cooking", maxRank = 225, text = "Read Expert Cookbook (cap 225)" } },
        } },
        { kind = "step", faction = "Horde", step = {
            target = "Wulan",
            notes = { "|cSLG_WARN_EXPERT COOKBOOK (CAP 225):|r Buy & read |cSLG_LOOT_Expert Cookbook|r from |cSLG_NPC_Wulan|r at Shadowprey Village, Desolace (or buy on AH)." },
            waypoints = { { zone = "Desolace", x = 26.2, y = 69.7 } },
            actions = { { type = "skill", prof = "Cooking", maxRank = 225, text = "Read Expert Cookbook (cap 225)" } },
        } },

        { kind = "bracket", fromSkill = 150, toSkill = 175,
          headerNote = "|cSLG_WARN_BRACKET 150-175 (EXPERT):|r",
          options = {
              { name = "Bristle Whisker Catfish", crafts = 32,
                mats = { { itemId = 6308, name = "Raw Bristle Whisker Catfish", perCraft = 1 } } },
              { name = "Curiously Tasty Omelet", crafts = 32,
                mats = {
                    { itemId = 3685, name = "Raptor Egg", perCraft = 1 },
                    { itemId = 2692, name = "Hot Spices", perCraft = 1, vendorCost = 40 },
                } },
              { name = "Carrion Surprise", crafts = 32,
                mats = {
                    { itemId = 12037, name = "Mystery Meat", perCraft = 1 },
                    { itemId = 2692,  name = "Hot Spices", perCraft = 1, vendorCost = 40 },
                } },
          } },

        { kind = "bracket", fromSkill = 175, toSkill = 225, charLvl = { 30, 40 },
          headerNote = "|cSLG_WARN_BRACKET 175-225 (EXPERT -> ARTISAN):|r",
          farm = {
              { zone = "Stranglethorn Vale", x = 34.0, y = 32.0, radius = 55, short = "Raptors/Tigers", note = "Hunt STV Raptors & Tigers or fish Mithril Head Trout (EK)!" },
              { zone = "Arathi Highlands", x = 52.0, y = 52.0, radius = 55, short = "Raptors", note = "Hunt Highland Raptors for Raptor Flesh (EK)!" },
              { zone = "Dustwallow Marsh", x = 48.0, y = 46.0, radius = 55, short = "Spiders/Raptors", note = "Hunt Marsh Spiders & Raptors (Kalimdor)!" },
              { zone = "The Hinterlands", x = 44.6, y = 65.4, radius = 55, short = "Trout/Wolves", note = "Fish Mithril Head Trout in Hinterlands rivers (EK)!" },
          },
          recipes = {
              { kind = "vendor", faction = "Alliance", name = "Recipe: Roast Raptor", skill = 175, itemId = 12228, npc = "Corporal Bluth", zone = "Stranglethorn Vale", x = 38.0, y = 3.0 },
              { kind = "vendor", faction = "Horde",    name = "Recipe: Roast Raptor", skill = 175, itemId = 12228, npc = "Nerrist", zone = "Stranglethorn Vale", x = 32.7, y = 29.2 },
              { kind = "vendor", name = "Recipe: Mithril Head Trout", skill = 175, itemId = 17062, npc = "Kelsey Yance", zone = "Stranglethorn Vale", x = 28.2, y = 74.3 },
          },
          options = {
              { name = "Mithril Head Trout", crafts = 65, recipeCost = 2200, recipeItem = "Recipe: Mithril Head Trout",
                vendor = { npc = "Kelsey Yance", zone = "Stranglethorn Vale", x = 28.2, y = 74.3, note = "Booty Bay neutral vendor" },
                mats = { { itemId = 8365, name = "Raw Mithril Head Trout", perCraft = 1 } } },
              { name = "Roast Raptor", crafts = 65,
                mats = {
                    { itemId = 12184, name = "Raptor Flesh", perCraft = 1 },
                    { itemId = 2692,  name = "Hot Spices", perCraft = 1, vendorCost = 40 },
                } },
              { name = "Spider Sausage", crafts = 65,
                mats = { { itemId = 12205, name = "White Spider Meat", perCraft = 2 } } },
              { name = "Jungle Stew", crafts = 65,
                mats = {
                    { itemId = 12202, name = "Tiger Meat", perCraft = 1 },
                    { itemId = 159,   name = "Refreshing Spring Water", perCraft = 1, vendorCost = 5 },
                } },
          } },

        { kind = "step", step = {
            notes = { "|cSLG_WARN_ARTISAN COOKING QUEST PREP (L35+):|r Gather or buy the 3 ingredients for |cSLG_OBJ_Clamlette Surprise|r before visiting Gadgetzan (|cSLG_LOOT_Alterac Swiss|r is sold by capital Innkeepers!)." },
            actions = {
                { type = "xp", level = 35, text = "Reach Character Level 35 for Artisan Cooking" },
                { type = "collect", itemId = 12207, count = 12, includeBank = true, prof = "Cooking", untilSkill = 226, text = "Giant Egg" },
                { type = "collect", itemId = 7974,  count = 10, includeBank = true, prof = "Cooking", untilSkill = 226, text = "Zesty Clam Meat" },
                { type = "collect", itemId = 8932,  count = 20, includeBank = true, prof = "Cooking", untilSkill = 226, text = "Alterac Swiss" },
            },
        } },
        { kind = "step", step = {
            target = "Dirge Quikcleave",
            notes = { "Inside the Gadgetzan Inn, talk to |cSLG_NPC_Dirge Quikcleave|r to accept & complete |cSLG_OBJ_Clamlette Surprise|r -> unlocks |cSLG_WARN_Artisan Cooking (cap 300)|r!" },
            waypoints = { { zone = "Tanaris", x = 52.6, y = 28.1 } },
            actions = {
                { type = "accept", qid = 6610, text = "Accept Clamlette Surprise" },
                { type = "turnin", qid = 6610, text = "Turn in Clamlette Surprise" },
                { type = "skill", prof = "Cooking", maxRank = 300, text = "Unlock Artisan Cooking (cap 300)" },
            },
        } },

        { kind = "bracket", fromSkill = 225, toSkill = 285, charLvl = { 40, 54 },
          headerNote = "|cSLG_WARN_BRACKET 225-285 (ARTISAN):|r",
          farm = {
              { zone = "Tanaris", x = 64.0, y = 32.0, radius = 55, short = "Coast/Eggs", note = "Fish Spotted Yellowtail at Steamwheedle Port or hunt Rocs for Giant Eggs (Kalimdor)!" },
              { zone = "Feralas", x = 44.0, y = 44.0, radius = 55, short = "Coast/Wolves", note = "Fish Spotted Yellowtail & hunt Feralas Wolves/Hippogryphs (Kalimdor)!" },
              { zone = "The Hinterlands", x = 80.4, y = 58.2, radius = 55, short = "Coast/Wolves", note = "Fish Spotted Yellowtail on Hinterlands coast or hunt Silvermane Wolves (EK)!" },
              { zone = "Felwood", x = 44.0, y = 54.0, radius = 55, short = "Wolves", note = "Hunt Felpaw Wolves for Tender Wolf Meat (Kalimdor)!" },
          },
          recipes = {
              { kind = "vendor", name = "Recipe: Monster Omelet", skill = 225, itemId = 16110, npc = "Himmik", zone = "Winterspring", x = 61.3, y = 39.1, note = "+12 Sta/+12 Spi food!" },
              { kind = "vendor", name = "Recipe: Grilled Squid", skill = 240, itemId = 13942, npc = "Gikkix", zone = "Tanaris", x = 66.6, y = 22.1, note = "+10 Agi raid food!" },
              { kind = "vendor", name = "Recipe: Nightfin Soup", skill = 250, itemId = 13945, npc = "Gikkix", zone = "Tanaris", x = 66.6, y = 22.1, note = "+8 mp5 caster food!" },
          },
          options = {
              { name = "Spotted Yellowtail", crafts = 80, recipeCost = 16000, recipeItem = "Recipe: Spotted Yellowtail",
                vendor = { npc = "Gikkix", zone = "Tanaris", x = 66.6, y = 22.1, note = "Steamwheedle Port (also sells Sunscale & Nightfin!)" },
                mats = { { itemId = 4603, name = "Raw Spotted Yellowtail", perCraft = 1 } } },
              { name = "Tender Wolf Steak", crafts = 80,
                mats = {
                    { itemId = 12208, name = "Tender Wolf Meat", perCraft = 1 },
                    { itemId = 3713,  name = "Soothing Spices", perCraft = 1, vendorCost = 160 },
                } },
              { name = "Monster Omelet", crafts = 80,
                mats = {
                    { itemId = 12207, name = "Giant Egg", perCraft = 1 },
                    { itemId = 3713,  name = "Soothing Spices", perCraft = 1, vendorCost = 160 },
                } },
          } },

        { kind = "bracket", fromSkill = 285, toSkill = 300, charLvl = { 54, 60 },
          headerNote = "|cSLG_WARN_BRACKET 285-300 (FINAL PUSH TO 300!):|r",
          farm = {
              { zone = "Feralas", x = 44.0, y = 44.0, radius = 55, short = "Verdantis River", note = "Fish Nightfin Snapper (night) & Sunscale Salmon (day) in Verdantis River (Kalimdor)!" },
              { zone = "Azshara", x = 55.2, y = 40.1, radius = 55, short = "Bay of Storms", note = "Fish Large Raw Mightfish & Squid along Bay of Storms (Kalimdor)!" },
              { zone = "The Hinterlands", x = 80.4, y = 58.2, radius = 55, short = "Overlook Cliffs", note = "Fish Large Raw Mightfish along Hinterlands coast (EK)!" },
              { zone = "Moonglade", x = 51.7, y = 45.1, radius = 55, short = "Lake Elune'ara", note = "Safe Lake Elune'ara fishing for Nightfin Snapper & Sunscale Salmon!" },
          },
          recipes = {
              { kind = "vendor", name = "Recipe: Smoked Desert Dumplings", skill = 285, itemId = 20452, npc = "Calandrath", zone = "Silithus", x = 51.8, y = 39.1, note = "+20 Str BiS melee food!" },
              { kind = "drop", name = "Recipe: Runn Tum Tuber Surprise", skill = 275, itemId = 18267, source = "Pusillin (Dire Maul East)", note = "+10 Int caster food!" },
          },
          options = {
              { name = "Nightfin Soup", crafts = 25, recipeCost = 20000, recipeItem = "Recipe: Nightfin Soup",
                vendor = {
                    Alliance = {
                        { npc = "Gikkix", zone = "Tanaris", x = 66.6, y = 22.1 },
                        { npc = "Vivianna", zone = "Feralas", x = 31.3, y = 43.5 },
                    },
                    Horde = {
                        { npc = "Gikkix", zone = "Tanaris", x = 66.6, y = 22.1 },
                        { npc = "Sheendra Tallgrass", zone = "Feralas", x = 74.5, y = 42.8 },
                    },
                },
                mats = {
                    { itemId = 13759, name = "Raw Nightfin Snapper", perCraft = 1 },
                    { itemId = 159,   name = "Refreshing Spring Water", perCraft = 1, vendorCost = 5 },
                } },
              { name = "Poached Sunscale Salmon", crafts = 25, recipeCost = 20000, recipeItem = "Recipe: Poached Sunscale Salmon",
                vendor = {
                    Alliance = {
                        { npc = "Gikkix", zone = "Tanaris", x = 66.6, y = 22.1 },
                        { npc = "Vivianna", zone = "Feralas", x = 31.3, y = 43.5 },
                    },
                    Horde = {
                        { npc = "Gikkix", zone = "Tanaris", x = 66.6, y = 22.1 },
                        { npc = "Sheendra Tallgrass", zone = "Feralas", x = 74.5, y = 42.8 },
                    },
                },
                mats = { { itemId = 13760, name = "Raw Sunscale Salmon", perCraft = 1 } } },
              { name = "Mightfish Steak", crafts = 25,
                mats = {
                    { itemId = 13893, name = "Large Raw Mightfish", perCraft = 1 },
                    { itemId = 2692,  name = "Hot Spices", perCraft = 1, vendorCost = 40 },
                    { itemId = 3713,  name = "Soothing Spices", perCraft = 1, vendorCost = 160 },
                } },
          } },
    },
})

-- ============================================================================
-- 3. Fishing (1-300) — Paired with Budget Cooking + Nat Pagle Artisan Quest
-- ============================================================================
SLG:RegisterGuide({
    id = "prof_fishing",
    name = "Fishing (1-300)",
    pack = "professions",
    profName = "Fishing",
    group = "WoW Forever Professions",
    subgroup = "Secondary Professions (1-300)",
    minLevel = 1, maxLevel = 60,
    steps = {
        { faction = "Alliance", target = "Arnold Leland",
          notes = { "Talk to |cSLG_NPC_Arnold Leland|r by the Stormwind Canals (or |cSLG_NPC_Grimnur Stonebrand|r in Ironforge 48.1, 6.9) to learn |cSLG_WARN_Apprentice Fishing|r, and buy a Fishing Pole + Shiny Baubles from |cSLG_NPC_Catherine Leland|r right beside him!" },
          waypoints = { { zone = "Stormwind City", x = 55.0, y = 69.7 } },
          actions = { { type = "skill", prof = "Fishing", maxRank = 75, text = "Learn Apprentice Fishing" } } },
        { faction = "Horde", target = "Lumak",
          notes = { "Talk to |cSLG_NPC_Lumak|r in Orgrimmar Valley of Honor (or |cSLG_NPC_Armand Cromwell|r in Undercity 80.7, 31.3) to learn |cSLG_WARN_Apprentice Fishing|r, and buy a Fishing Pole + Shiny Baubles from |cSLG_NPC_Shankys|r right beside him!" },
          waypoints = { { zone = "Orgrimmar", x = 69.8, y = 29.2 } },
          actions = { { type = "skill", prof = "Fishing", maxRank = 75, text = "Learn Apprentice Fishing" } } },

        { faction = "Alliance", target = "Arnold Leland",
          notes = { "Fish right in the Stormwind Canals (saves all your Brilliant Smallfish & Longjaw Mud Snappers for free Cooking 1-100!). Train |cSLG_WARN_Journeyman Fishing|r at skill 50." },
          waypoints = { { zone = "Stormwind City", x = 55.0, y = 69.7 } },
          actions = {
              { type = "skill", prof = "Fishing", level = 50, text = "Fish to Fishing 50" },
              { type = "skill", prof = "Fishing", maxRank = 150, text = "Train Journeyman Fishing" },
              { type = "skill", prof = "Fishing", level = 75, text = "Fish to Fishing 75" },
          } },
        { faction = "Horde", target = "Lumak",
          notes = { "Fish right in the Orgrimmar Valley of Honor pond (saves Brilliant Smallfish & Longjaw Mud Snappers for free Cooking 1-100!). Train |cSLG_WARN_Journeyman Fishing|r at skill 50." },
          waypoints = { { zone = "Orgrimmar", x = 69.8, y = 29.2 } },
          actions = {
              { type = "skill", prof = "Fishing", level = 50, text = "Fish to Fishing 50" },
              { type = "skill", prof = "Fishing", maxRank = 150, text = "Train Journeyman Fishing" },
              { type = "skill", prof = "Fishing", level = 75, text = "Fish to Fishing 75" },
          } },

        { faction = "Alliance",
          notes = { "Fish the Loch Modan lake shore or Menethil Harbor docks (catches |cSLG_LOOT_Bristle Whisker Catfish|r for Cooking 100-175!) up to Fishing 150." },
          waypoints = { { zone = "Loch Modan", x = 40.5, y = 39.5, radius = 40 }, { zone = "Wetlands", x = 8.1, y = 58.6, radius = 40 } },
          actions = { { type = "skill", prof = "Fishing", level = 150, text = "Fish to Fishing 150" } } },
        { faction = "Horde",
          notes = { "Fish the Ratchet docks (The Barrens) or Hillsbrad Southshore/river (catches |cSLG_LOOT_Bristle Whisker Catfish|r for Cooking 100-175!) up to Fishing 150." },
          waypoints = { { zone = "The Barrens", x = 63.8, y = 38.5, radius = 40 }, { zone = "Hillsbrad Foothills", x = 61.5, y = 26.5, radius = 40 } },
          actions = { { type = "skill", prof = "Fishing", level = 150, text = "Fish to Fishing 150" } } },

        { target = "Old Man Heming",
          notes = { "|cSLG_WARN_EXPERT FISHING BOOK (CAP 225):|r In Booty Bay, buy & read |cSLG_LOOT_Expert Fishing - The Bass and You|r from |cSLG_NPC_Old Man Heming|r (also stock up on Bright Baubles / Nightcrawlers!)." },
          waypoints = { { zone = "Stranglethorn Vale", x = 27.4, y = 77.2 } },
          actions = { { type = "skill", prof = "Fishing", maxRank = 225, text = "Read Expert Fishing - The Bass and You" } } },

        { notes = { "Fish the Booty Bay / Stranglethorn coast or Feralas rivers (catches |cSLG_LOOT_Mithril Head Trout|r for Cooking 175-225!) up to Fishing 225 (and Level 35 for Nat Pagle's Artisan quest!)." },
          waypoints = { { zone = "Stranglethorn Vale", x = 26.5, y = 74.0, radius = 45 }, { zone = "Feralas", x = 48.0, y = 43.0, radius = 45 } },
          actions = {
              { type = "skill", prof = "Fishing", level = 225, text = "Fish to Fishing 225" },
              { type = "xp", level = 35, text = "Reach Character Level 35 for Nat Pagle's Artisan quest" },
          } },

        { target = "Nat Pagle",
          notes = { "|cSLG_WARN_ARTISAN FISHING QUEST:|r Visit |cSLG_NPC_Nat Pagle|r on his small island in Dustwallow Marsh and accept |cSLG_OBJ_Nat Pagle, Angler Extreme|r!" },
          waypoints = { { zone = "Dustwallow Marsh", x = 58.6, y = 60.1 } },
          actions = { { type = "accept", qid = 6607, text = "Accept Nat Pagle, Angler Extreme" } } },

        { notes = { "Catch all 4 special fish (use Nightcrawlers / Aquadynamic Fish Attractor!):", "• |cSLG_OBJ_Feralas Ahi|r — Verdantis River, Feralas (63, 52)\n• |cSLG_OBJ_Sar'theris Striker|r — Sar'theris Strand, Desolace (34, 30)\n• |cSLG_OBJ_Savage Coast Blue Sailfin|r — Savage Coast, STV (28, 30)\n• |cSLG_OBJ_Misty Reed Mahi Mahi|r — Misty Reed Strand, Swamp of Sorrows (94, 52)" },
          waypoints = {
              { zone = "Feralas", x = 63.0, y = 52.0, radius = 50 },
              { zone = "Desolace", x = 34.0, y = 30.0, radius = 50 },
              { zone = "Stranglethorn Vale", x = 28.0, y = 30.0, radius = 50 },
              { zone = "Swamp of Sorrows", x = 94.0, y = 52.0, radius = 50 },
          },
          actions = {
              { type = "complete", qid = 6607, idx = 1, text = "Feralas Ahi (1)" },
              { type = "complete", qid = 6607, idx = 2, text = "Misty Reed Mahi Mahi (1)" },
              { type = "complete", qid = 6607, idx = 3, text = "Sar'theris Striker (1)" },
              { type = "complete", qid = 6607, idx = 4, text = "Savage Coast Blue Sailfin (1)" },
          } },

        { target = "Nat Pagle",
          notes = { "Return to |cSLG_NPC_Nat Pagle|r in Dustwallow Marsh to unlock |cSLG_WARN_Artisan Fishing (cap 300)|r!" },
          waypoints = { { zone = "Dustwallow Marsh", x = 58.6, y = 60.1 } },
          actions = {
              { type = "turnin", qid = 6607, text = "Turn in Nat Pagle, Angler Extreme" },
              { type = "skill", prof = "Fishing", maxRank = 300, text = "Unlock Artisan Fishing (cap 300)" },
          } },

        { notes = { "|cSLG_WARN_225-300 FINAL PUSH:|r Fish Steamwheedle Port (Tanaris) for |cSLG_LOOT_Spotted Yellowtail|r, or Feralas/Azshara/Hinterlands for |cSLG_LOOT_Sunscale Salmon & Nightfin Snapper|r (fuels Cooking 225-300 for free!) straight to |cSLG_OBJ_Fishing 300|r!" },
          waypoints = {
              { zone = "Tanaris", x = 68.0, y = 23.0, radius = 50 },
              { zone = "Azshara", x = 49.0, y = 55.0, radius = 50 },
              { zone = "The Hinterlands", x = 81.0, y = 55.0, radius = 50 },
          },
          actions = { { type = "skill", prof = "Fishing", level = 300, text = "Fish to Fishing 300!" } } },
    },
})
