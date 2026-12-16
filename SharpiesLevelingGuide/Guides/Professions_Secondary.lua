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
          shopBuys = {
              { itemId = 16084, name = "Expert First Aid - Under Wraps", cost = 9000, vendorNpc = "Deneb Walker", vendorZone = "Arathi Highlands", fromSkill = 125, untilMaxRank = 225 },
              { itemId = 16112, name = "Manual: Heavy Silk Bandage", cost = 2096, vendorNpc = "Deneb Walker", vendorZone = "Arathi Highlands", fromSkill = 125, untilMaxRank = 225 },
              { itemId = 16113, name = "Manual: Mageweave Bandage", cost = 4764, vendorNpc = "Deneb Walker", vendorZone = "Arathi Highlands", fromSkill = 125, untilMaxRank = 225 },
          },
          actions = { { type = "skill", prof = "First Aid", maxRank = 225, text = "Read Expert First Aid - Under Wraps" } } },
        { faction = "Horde", target = "Balai Lok'Wein",
          notes = { "|cSLG_WARN_EXPERT FIRST AID BOOK:|r Travel to Brackenwall Village, Dustwallow Marsh and buy ALL THREE manuals from |cSLG_NPC_Balai Lok'Wein|r:", "1) |cSLG_LOOT_Expert First Aid - Under Wraps|r (read now!)\n2) |cSLG_LOOT_Manual: Heavy Silk Bandage|r (keep for 180)\n3) |cSLG_LOOT_Manual: Mageweave Bandage|r (keep for 210)" },
          waypoints = { { zone = "Dustwallow Marsh", x = 36.5, y = 30.4 } },
          shopBuys = {
              { itemId = 16084, name = "Expert First Aid - Under Wraps", cost = 9000, vendorNpc = "Balai Lok'Wein", vendorZone = "Dustwallow Marsh", fromSkill = 125, untilMaxRank = 225 },
              { itemId = 16112, name = "Manual: Heavy Silk Bandage", cost = 2096, vendorNpc = "Balai Lok'Wein", vendorZone = "Dustwallow Marsh", fromSkill = 125, untilMaxRank = 225 },
              { itemId = 16113, name = "Manual: Mageweave Bandage", cost = 4764, vendorNpc = "Balai Lok'Wein", vendorZone = "Dustwallow Marsh", fromSkill = 125, untilMaxRank = 225 },
          },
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
              { name = "Brilliant Smallfish", crafts = 51, skillUp = { 45, 85 }, tip = "Orange to 45, yellow to 65, green to 85!", recipeCost = 40, recipeItem = "Recipe: Brilliant Smallfish", recipeSpell = 7751, recipeBuyId = 6325,
                -- Wowhead Forever "Sold by" (2026-12-13): not Tansy Puddlefizz or Shankys on Forever
                vendor = {
                    Alliance = {
                        { npc = "Catherine Leland", zone = "Stormwind City", x = 55.0, y = 69.5, note = "Stormwind canals" },
                        { npc = "Tharynn Bouden", zone = "Elwynn Forest", x = 41.8, y = 67.0 },
                        { npc = "Khara Deepwater", zone = "Loch Modan", x = 40.4, y = 39.4 },
                    },
                    Horde = {
                        { npc = "Lizbeth Cromwell", zone = "Undercity", x = 81.0, y = 30.8 },
                        { npc = "Sewa Mistrunner", zone = "Thunder Bluff", x = 55.6, y = 47.6 },
                        { npc = "Harn Longcast", zone = "Mulgore", x = 47.5, y = 55.0 },
                    },
                },
                mats = { { itemId = 6291, name = "Raw Brilliant Smallfish", perCraft = 1 } } },
              { name = "Spiced Wolf Meat", crafts = 49, skillUp = { 50, 90 }, tip = "Orange all the way to 50, yellow to 70!",
                mats = {
                    { itemId = 2672, name = "Stringy Wolf Meat", perCraft = 1 },
                    { itemId = 2678, name = "Mild Spices", perCraft = 1, vendorCost = 10 },
                } },
              { name = "Roasted Boar Meat", crafts = 51, skillUp = { 45, 85 }, tip = "Orange to 45, yellow to 65, green to 85!",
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
              { name = "Longjaw Mud Snapper", crafts = 52, skillUp = { 90, 130 }, tip = "Orange to 90, yellow to 110, green to 130!", recipeCost = 400, recipeItem = "Recipe: Longjaw Mud Snapper", recipeSpell = 7753, recipeBuyId = 6328,
                -- Wowhead Forever "Sold by" (2026-12-13): not Catherine Leland or Shankys on Forever
                vendor = {
                    Alliance = {
                        { npc = "Tansy Puddlefizz", zone = "Ironforge", x = 47.8, y = 6.5 },
                        { npc = "Tharynn Bouden", zone = "Elwynn Forest", x = 41.8, y = 67.0 },
                        { npc = "Khara Deepwater", zone = "Loch Modan", x = 40.4, y = 39.4 },
                    },
                    Horde = {
                        { npc = "Lizbeth Cromwell", zone = "Undercity", x = 81.0, y = 30.8 },
                        { npc = "Naal Mistrunner", zone = "Thunder Bluff", x = 51.0, y = 52.4 },
                        { npc = "Harn Longcast", zone = "Mulgore", x = 47.5, y = 55.0 },
                    },
                },
                mats = { { itemId = 6289, name = "Raw Longjaw Mud Snapper", perCraft = 1 } } },
              { name = "Smoked Bear Meat (40-100)", crafts = 58, skillUp = { 80, 120 }, tip = "Orange to 80, yellow to 100, green to 120 — good all the way to 100!",
                recipeCost = 250, recipeItem = "Recipe: Smoked Bear Meat", recipeSpell = 8607, recipeBuyId = 6892,
                -- Wowhead Forever "Sold by" (2026-12-13); their coordinates weren't reachable, so the step has no map pin
                vendor = {
                    Alliance = { npc = "Drac Roughcut", zone = "Loch Modan", note = "Thelsamar" },
                    Horde = { npc = "Andrew Hilbert", zone = "Silverpine Forest", note = "The Sepulcher" },
                },
                mats = { { itemId = 3173, name = "Bear Meat", perCraft = 1 } } },
              { name = "Boiled Clams", crafts = 52, skillUp = { 90, 130 }, tip = "Orange to 90, yellow to 110, green to 130!",
                mats = {
                    { itemId = 5503, name = "Clam Meat", perCraft = 1 },
                    { itemId = 159,  name = "Refreshing Spring Water", perCraft = 1, vendorCost = 5 },
                } },
              { name = "Coyote Steak", crafts = 52, skillUp = { 90, 130 }, tip = "Orange to 90, yellow to 110, green to 130!",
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
              { name = "Bristle Whisker Catfish", crafts = 52, skillUp = { 140, 180 }, tip = "Orange to 140, yellow to 160, green to 180!", recipeCost = 1200, recipeItem = "Recipe: Bristle Whisker Catfish", recipeSpell = 7755, recipeBuyId = 6330,
                vendor = {
                    -- Wowhead Forever "Sold by" (2026-12-13): Harold Riggs and Laird don't sell it on Forever
                    Alliance = {
                        { npc = "Catherine Leland", zone = "Stormwind City", x = 55.0, y = 69.5, note = "Stormwind canals" },
                        { npc = "Lindea Rabonne", zone = "Hillsbrad Foothills", x = 50.5, y = 61.0, note = "Southshore" },
                    },
                    Horde = { npc = "Kilxx", zone = "The Barrens", x = 62.8, y = 38.2, note = "Ratchet docks" },
                },
                mats = { { itemId = 6308, name = "Raw Bristle Whisker Catfish", perCraft = 1 } } },
              { name = "Seasoned Wolf Kabob (100-125) -> Lean Wolf Steak (125-150)", crafts = 50, tip = "Both stay orange the whole way (Kabob to 140, Lean Wolf Steak to 165). Recipes: Seasoned Wolf Kabob from Kendor Kabonka in Stormwind or a quest reward; Lean Wolf Steak from Super-Seller 680 in Desolace.",
                mats = {
                    { itemId = 1015, name = "Lean Wolf Flank", perCraft = 1 },
                    { itemId = 2678, name = "Mild Spices", perCraft = 1, vendorCost = 10 },
                } },
              { name = "Bristle Whisker Catfish (100-110) -> Big Bear Steak (110-150)", crafts = 50, tip = "Big Bear Steak unlocks at 110 (orange to 150, yellow to 170)!",
                recipeCost = 1600, recipeItem = "Recipe: Big Bear Steak", recipeSpell = 3397, recipeBuyId = 3734,
                vendor = {
                    Alliance = {
                        { npc = "Ulthaan", zone = "Ashenvale", x = 50.0, y = 66.4, note = "Silverwind Refuge" },
                        { npc = "Super-Seller 680", zone = "Desolace", x = 40.4, y = 79.2 },
                    },
                    Horde = { npc = "Super-Seller 680", zone = "Desolace", x = 40.4, y = 79.2 },
                },
                mats = {
                    { itemId = 3730, name = "Big Bear Meat", perCraft = 1 },
                    { itemId = 2692, name = "Hot Spices", perCraft = 1, vendorCost = 40 },
                } },
          } },

        { kind = "step", faction = "Alliance", step = {
            target = "Shandrina",
            notes = { "|cSLG_WARN_EXPERT COOKBOOK (CAP 225):|r Buy & read |cSLG_LOOT_Expert Cookbook|r from |cSLG_NPC_Shandrina|r at Silverwind Refuge, Ashenvale (or buy on AH)." },
            waypoints = { { zone = "Ashenvale", x = 49.5, y = 67.1 } },
            shopBuys = { { itemId = 16072, name = "Expert Cookbook", cost = 10588, vendorNpc = "Shandrina", vendorZone = "Ashenvale", fromSkill = 125, untilMaxRank = 225 } },
            actions = { { type = "skill", prof = "Cooking", maxRank = 225, text = "Read Expert Cookbook (cap 225)" } },
        } },
        { kind = "step", faction = "Horde", step = {
            target = "Wulan",
            notes = { "|cSLG_WARN_EXPERT COOKBOOK (CAP 225):|r Buy & read |cSLG_LOOT_Expert Cookbook|r from |cSLG_NPC_Wulan|r at Shadowprey Village, Desolace (or buy on AH)." },
            waypoints = { { zone = "Desolace", x = 26.2, y = 69.7 } },
            shopBuys = { { itemId = 16072, name = "Expert Cookbook", cost = 10588, vendorNpc = "Wulan", vendorZone = "Desolace", fromSkill = 125, untilMaxRank = 225 } },
            actions = { { type = "skill", prof = "Cooking", maxRank = 225, text = "Read Expert Cookbook (cap 225)" } },
        } },

        { kind = "bracket", fromSkill = 150, toSkill = 185, charLvl = { 22, 32 },
          headerNote = "|cSLG_WARN_BRACKET 150-185 (EXPERT):|r",
          farm = {
              { zone = "Wetlands", x = 67.0, y = 46.0, radius = 55, short = "Wetlands Raptors", note = "Hunt Highland/Mottled Raptors (L24-28, EK) — fast Raptor Eggs!" },
              { zone = "Hillsbrad Foothills", x = 38.0, y = 32.0, radius = 55, short = "Hillsbrad Lions", note = "Hunt Mountain Lions (L23-28, EK) — fast Lion Meat!" },
              { zone = "Duskwood", x = 30.0, y = 48.0, radius = 55, short = "Duskwood Wolves", note = "Hunt Dire/Ravager Wolves (L20-25, EK) — Lean Wolf Flank!" },
              { zone = "Arathi Highlands", x = 52.0, y = 52.0, radius = 55, short = "Highland Raptors", note = "Hunt Highland Raptors (L30-34, EK) — Raptor Eggs & Flesh!" },
              { zone = "The Barrens", x = 48.0, y = 74.0, radius = 55, short = "Barrens Raptors", note = "Southern Barrens Raptors & Lions (L20-26, Kalimdor)!" },
              { zone = "Ashenvale", x = 54.0, y = 58.0, radius = 55, short = "Ashenvale Wolves", note = "Hunt Ghostpaw/Timber Wolves (L22-27, Kalimdor) — Lean Wolf Flank!" },
          },
          options = {
              -- Recipe vendors and spells from Wowhead Forever (2026-12-13). recipeSpell: the guide skips the buy step once you know it.
              -- skillUp = { yellow, grey } from the client's SkillLineAbility table (green is halfway); crafts are worked out from it.
              { name = "Curiously Tasty Omelet (130-185)", crafts = 39, skillUp = { 170, 210 }, tip = "Orange to 170, yellow to 190, green to 210 — keep cooking it past 175, it still skills up most crafts to 185!",
                recipeCost = 1600, recipeItem = "Recipe: Curiously Tasty Omelet", recipeSpell = 3376, recipeBuyId = 3682,
                vendor = {
                    Alliance = { npc = "Kendor Kabonka", zone = "Stormwind City", x = 77.2, y = 52.4 },
                    Horde = {
                        { npc = "Keena", zone = "Arathi Highlands", x = 74.0, y = 32.4, note = "Hammerfall" },
                        { npc = "Nerrist", zone = "Stranglethorn Vale", x = 32.6, y = 29.2, note = "Grom'gol" },
                    },
                },
                mats = {
                    { itemId = 3685, name = "Raptor Egg", perCraft = 1 },
                    { itemId = 2692, name = "Hot Spices", perCraft = 1, vendorCost = 40 },
                } },
              { name = "Lean Wolf Steak (125-185)", crafts = 42, skillUp = { 165, 205 }, tip = "Orange to 165, yellow to 185, green to 205!",
                recipeCost = 1600, recipeItem = "Recipe: Lean Wolf Steak", recipeSpell = 15853, recipeBuyId = 12227,
                vendor = { npc = "Super-Seller 680", zone = "Desolace", x = 40.4, y = 79.2 },
                mats = {
                    { itemId = 1015, name = "Lean Wolf Flank", perCraft = 1 },
                    { itemId = 2678, name = "Mild Spices", perCraft = 1, vendorCost = 10 },
                } },
              { name = "Hot Lion Chops (125-185)", crafts = 36, skillUp = { 175, 215 }, tip = "Orange to 175, yellow to 195, green to 215!",
                recipeCost = 1800, recipeItem = "Recipe: Hot Lion Chops", recipeSpell = 3398, recipeBuyId = 3735,
                vendor = {
                    Alliance = { npc = "Vendor-Tron 1000", zone = "Desolace", x = 60.2, y = 38.0 },
                    Horde = {
                        { npc = "Zargh", zone = "The Barrens", x = 52.4, y = 29.8, note = "Crossroads" },
                        { npc = "Vendor-Tron 1000", zone = "Desolace", x = 60.2, y = 38.0 },
                    },
                },
                mats = {
                    { itemId = 3731, name = "Lion Meat", perCraft = 1 },
                    { itemId = 2692, name = "Hot Spices", perCraft = 1, vendorCost = 40 },
                } },
          } },

        { kind = "bracket", fromSkill = 185, toSkill = 225, charLvl = { 30, 40 },
          headerNote = "|cSLG_WARN_BRACKET 185-225 (EXPERT -> ARTISAN):|r",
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
              { name = "Mithril Head Trout", crafts = 41, skillUp = { 215, 255 }, tip = "Orange to 215, yellow to 235!", recipeCost = 2200, recipeItem = "Recipe: Mithril Head Trout", recipeSpell = 20916, recipeBuyId = 17062,
                -- Wowhead Forever "Sold by" (2026-12-13): also sold in Menethil, Ironforge, Orgrimmar and Undercity
                vendor = {
                    Alliance = {
                        { npc = "Stuart Fleming", zone = "Wetlands", x = 8.1, y = 58.4, note = "Menethil Harbor" },
                        { npc = "Tansy Puddlefizz", zone = "Ironforge", x = 47.8, y = 6.5 },
                        { npc = "Kelsey Yance", zone = "Stranglethorn Vale", x = 28.2, y = 74.3, note = "Booty Bay" },
                    },
                    Horde = {
                        { npc = "Shankys", zone = "Orgrimmar", x = 69.6, y = 29.5 },
                        { npc = "Lizbeth Cromwell", zone = "Undercity", x = 81.0, y = 30.8 },
                        { npc = "Kelsey Yance", zone = "Stranglethorn Vale", x = 28.2, y = 74.3, note = "Booty Bay" },
                    },
                },
                mats = { { itemId = 8365, name = "Raw Mithril Head Trout", perCraft = 1 } } },
              { name = "Roast Raptor", crafts = 41, skillUp = { 215, 255 }, tip = "Orange to 215, yellow to 235!",
                recipeCost = 4800, recipeItem = "Recipe: Roast Raptor", recipeSpell = 15855, recipeBuyId = 12228,
                vendor = {
                    Alliance = {
                        { npc = "Corporal Bluth", zone = "Stranglethorn Vale", x = 38.0, y = 3.0, note = "Rebel Camp" },
                        { npc = "Hammon Karwn", zone = "Arathi Highlands", x = 46.5, y = 47.4, note = "Refuge Pointe" },
                        { npc = "Vendor-Tron 1000", zone = "Desolace", x = 60.2, y = 38.0 },
                        { npc = "Helenia Olden", zone = "Dustwallow Marsh" },
                    },
                    Horde = {
                        { npc = "Nerrist", zone = "Stranglethorn Vale", x = 32.6, y = 29.2, note = "Grom'gol" },
                        { npc = "Keena", zone = "Arathi Highlands", x = 74.0, y = 32.4, note = "Hammerfall" },
                        { npc = "Vendor-Tron 1000", zone = "Desolace", x = 60.2, y = 38.0 },
                        { npc = "Ogg'marr", zone = "Dustwallow Marsh" },
                    },
                },
                mats = {
                    { itemId = 12184, name = "Raptor Flesh", perCraft = 1 },
                    { itemId = 2692,  name = "Hot Spices", perCraft = 1, vendorCost = 40 },
                } },
              { name = "Roast Raptor (185-200) -> Spider Sausage (200-225)", crafts = 42, tip = "Spider Sausage unlocks at 200 (orange to 240, yellow to 260)!",
                mats = { { itemId = 12205, name = "White Spider Meat", perCraft = 2 } } },
              { name = "Jungle Stew", crafts = 41, skillUp = { 215, 255 }, tip = "Orange to 215, yellow to 235!",
                recipeCost = 2900, recipeItem = "Recipe: Jungle Stew", recipeSpell = 15861, recipeBuyId = 12231,
                vendor = {
                    Alliance = {
                        { npc = "Corporal Bluth", zone = "Stranglethorn Vale", x = 38.0, y = 3.0, note = "Rebel Camp" },
                        { npc = "Vendor-Tron 1000", zone = "Desolace", x = 60.2, y = 38.0 },
                    },
                    Horde = {
                        { npc = "Nerrist", zone = "Stranglethorn Vale", x = 32.6, y = 29.2, note = "Grom'gol" },
                        { npc = "Vendor-Tron 1000", zone = "Desolace", x = 60.2, y = 38.0 },
                    },
                },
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

        { kind = "bracket", fromSkill = 225, toSkill = 275, charLvl = { 40, 52 },
          headerNote = "|cSLG_WARN_BRACKET 225-275 (ARTISAN):|r",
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
              { name = "Spotted Yellowtail", crafts = 52, skillUp = { 265, 305 }, tip = "Orange to 265, yellow to 285, green to 305!", recipeCost = 16000, recipeItem = "Recipe: Spotted Yellowtail", recipeSpell = 18238, recipeBuyId = 13939,
                vendor = { npc = "Gikkix", zone = "Tanaris", x = 66.6, y = 22.1, note = "Steamwheedle Port (also sells Sunscale & Nightfin!)" },
                mats = { { itemId = 4603, name = "Raw Spotted Yellowtail", perCraft = 1 } } },
              { name = "Tender Wolf Steak", crafts = 52, skillUp = { 265, 305 }, tip = "Orange to 265, yellow to 285, green to 305!",
                recipeCost = 12000, recipeItem = "Recipe: Tender Wolf Steak", recipeSpell = 22480, recipeBuyId = 18046,
                vendor = {
                    Alliance = {
                        { npc = "Dirge Quikcleave", zone = "Tanaris", x = 52.6, y = 28.1, note = "Gadgetzan Inn" },
                        { npc = "Innkeeper Fizzgrimble", zone = "Tanaris", x = 52.5, y = 27.9, note = "Gadgetzan Inn" },
                        { npc = "Truk Wildbeard", zone = "The Hinterlands", note = "Aerie Peak" },
                    },
                    Horde = {
                        { npc = "Dirge Quikcleave", zone = "Tanaris", x = 52.6, y = 28.1, note = "Gadgetzan Inn" },
                        { npc = "Innkeeper Fizzgrimble", zone = "Tanaris", x = 52.5, y = 27.9, note = "Gadgetzan Inn" },
                    },
                },
                mats = {
                    { itemId = 12208, name = "Tender Wolf Meat", perCraft = 1 },
                    { itemId = 3713,  name = "Soothing Spices", perCraft = 1, vendorCost = 160 },
                } },
              { name = "Monster Omelet", crafts = 52, skillUp = { 265, 305 }, tip = "Orange to 265, yellow to 285, green to 305!",
                recipeCost = 12000, recipeItem = "Recipe: Monster Omelet", recipeSpell = 15933, recipeBuyId = 16110,
                vendor = {
                    Alliance = {
                        { npc = "Malygen", zone = "Felwood", x = 62.3, y = 25.6, note = "Talonbranch Glade" },
                        { npc = "Himmik", zone = "Winterspring", x = 61.3, y = 39.1, note = "Everlook" },
                    },
                    Horde = {
                        { npc = "Himmik", zone = "Winterspring", x = 61.3, y = 39.1, note = "Everlook" },
                        { npc = "Bale", zone = "Felwood", note = "Bloodvenom Post" },
                    },
                },
                mats = {
                    { itemId = 12207, name = "Giant Egg", perCraft = 1 },
                    { itemId = 3713,  name = "Soothing Spices", perCraft = 1, vendorCost = 160 },
                } },
          } },

        { kind = "bracket", fromSkill = 275, toSkill = 300, charLvl = { 52, 60 },
          headerNote = "|cSLG_WARN_BRACKET 275-300 (FINAL PUSH TO 300!):|r",
          farm = {
              { zone = "Feralas", x = 44.0, y = 44.0, radius = 55, short = "Verdantis River", note = "Fish Nightfin Snapper (night) & Sunscale Salmon (day) in Verdantis River (Kalimdor)!" },
              { zone = "Azshara", x = 55.2, y = 40.1, radius = 55, short = "Bay of Storms", note = "Fish Large Raw Mightfish & Squid along Bay of Storms (Kalimdor)!" },
              { zone = "The Hinterlands", x = 80.4, y = 58.2, radius = 55, short = "Overlook Cliffs", note = "Fish Large Raw Mightfish along Hinterlands coast (EK)!" },
              { zone = "Moonglade", x = 51.7, y = 45.1, radius = 55, short = "Lake Elune'ara", note = "Safe Lake Elune'ara fishing for Nightfin Snapper & Sunscale Salmon!" },
          },
          recipes = {
              { kind = "drop", name = "Recipe: Runn Tum Tuber Surprise", skill = 275, itemId = 18267, source = "Pusillin (Dire Maul East)", note = "+10 Int caster food!" },
          },
          options = {
              { name = "Nightfin Soup (275-300)", crafts = 27, skillUp = { 290, 330 }, tip = "Orange to 290, yellow to 310 — good all the way to 300!", recipeCost = 20000, recipeItem = "Recipe: Nightfin Soup", recipeSpell = 18243, recipeBuyId = 13945,
                -- Wowhead Forever "Sold by" (2026-12-13): only Gikkix sells it on Forever
                vendor = { npc = "Gikkix", zone = "Tanaris", x = 66.6, y = 22.1, note = "Steamwheedle Port" },
                mats = {
                    { itemId = 13759, name = "Raw Nightfin Snapper", perCraft = 1 },
                    { itemId = 159,   name = "Refreshing Spring Water", perCraft = 1, vendorCost = 5 },
                } },
              { name = "Poached Sunscale Salmon (275-300)", crafts = 27, skillUp = { 290, 330 }, tip = "Orange to 290, yellow to 310 — good all the way to 300!", recipeCost = 20000, recipeItem = "Recipe: Poached Sunscale Salmon", recipeSpell = 18244, recipeBuyId = 13946,
                -- Wowhead Forever "Sold by" (2026-12-13): only Gikkix sells it on Forever
                vendor = { npc = "Gikkix", zone = "Tanaris", x = 66.6, y = 22.1, note = "Steamwheedle Port" },
                mats = { { itemId = 13760, name = "Raw Sunscale Salmon", perCraft = 1 } } },
              { name = "Mightfish Steak (275-300, orange all the way!)", crafts = 25, skillUp = { 315, 355 }, tip = "Orange to 315 — one point every craft!",
                recipeCost = 20000, recipeItem = "Recipe: Mightfish Steak", recipeSpell = 18246, recipeBuyId = 13948,
                vendor = {
                    Alliance = { npc = "Vivianna", zone = "Feralas", x = 31.3, y = 43.5, note = "Feathermoon Stronghold" },
                    Horde = { npc = "Sheendra Tallgrass", zone = "Feralas", x = 74.5, y = 42.7, note = "Camp Mojache" },
                },
                mats = {
                    { itemId = 13893, name = "Large Raw Mightfish", perCraft = 1 },
                    { itemId = 2692,  name = "Hot Spices", perCraft = 1, vendorCost = 40 },
                    { itemId = 3713,  name = "Soothing Spices", perCraft = 1, vendorCost = 160 },
                } },
          } },
    },
})

-- ============================================================================
-- 3. Fishing (1-300) — Live AH Gold-Making + Cooking Synergy + Pole Upgrades
-- ============================================================================
local FISH_TRAINERS = {
    Alliance = {
        { npc = "Arnold Leland",      zone = "Stormwind City", x = 55.0, y = 69.7 },
        { npc = "Grimnur Stonebrand", zone = "Ironforge",      x = 48.1, y = 6.9 },
        { npc = "Astaia",             zone = "Darnassus",      x = 47.9, y = 56.7 },
    },
    Horde = {
        { npc = "Lumak",              zone = "Orgrimmar",      x = 69.8, y = 29.2 },
        { npc = "Armand Cromwell",    zone = "Undercity",      x = 80.7, y = 31.3 },
        { npc = "Kah Mistrunner",     zone = "Thunder Bluff",  x = 56.1, y = 46.4 },
    },
}

SLG.Professions:RegisterDynamicGuide({
    id = "prof_fishing",
    name = "Fishing (1-300 · Gold + Cooking)",
    profName = "Fishing",
    noModeToggle = true,
    group = "WoW Forever Professions",
    subgroup = "Secondary Professions (1-300)",
    minLevel = 1, maxLevel = 60,
    entries = {
        { kind = "step", locs = FISH_TRAINERS, step = {
            trainGoal = "Learn |cSLG_WARN_Apprentice Fishing (cap 75)|r, and buy a Fishing Pole + Shiny Baubles (+25) from the Fishing Supplies vendor right beside them (grab a |cSLG_LOOT_Strong Fishing Pole (+5)|r once you hit skill 10!).",
            notes = { "Learn Apprentice Fishing from your nearest capital trainer." },
            actions = { { type = "skill", prof = "Fishing", maxRank = 75, text = "Learn Apprentice Fishing" } },
            shopBuys = {
                { itemId = 6365, name = "Strong Fishing Pole", count = 1, cost = 811, vendorNpc = "Fishing supplier", vendorZone = "next to the trainer", fromSkill = 10, label = "+5 pole, from skill 10" },
                { itemId = 6529, name = "Shiny Bauble", count = 5, cost = 45, vendorNpc = "Fishing supplier", vendorZone = "next to the trainer", untilSkill = 150, label = "+25 lure, Barrens oases and coast" },
            },
        } },

        { kind = "fish_bracket", fromSkill = 1, toSkill = 50,
          header = "1-50 (EARLY GOLD + FREE COOKING 1-100):",
          catches = {
              { itemId = 6522, name = "Deviate Fish" },
              { itemId = 6358, name = "Oily Blackmouth" },
              { itemId = 6291, name = "Brilliant Smallfish" },
          },
          cookingNote = "Keep |cSLG_LOOT_Brilliant Smallfish|r & |cSLG_LOOT_Longjaw Mud Snapper|r to level Cooking 1-100 for 0g. Sell |cSLG_LOOT_Deviate Fish|r & |cSLG_LOOT_Oily Blackmouth|r on the AH!",
          gearTip = "You can fish anywhere on this list from skill 1. Starter-zone waters (Elwynn, Dun Morogh, Teldrassil, Durotar, Mulgore, Tirisfal) stop losing fish at 25; capital, Barrens and coast waters at 75 — use |cSLG_LOOT_Shiny Baubles (+25)|r there to lose fewer!",
          spots = {
              Alliance = {
                  { zone = "Stormwind City", x = 55.0, y = 69.7, safe = true, tag = "COOK", minSkill = 1, short = "Canals", note = "Starter water (a few fish get away until 75) — fast Brilliant Smallfish & Mud Snappers for free Cooking 1-100!" },
                  { zone = "Ironforge",      x = 48.1, y = 6.9,  safe = true, tag = "COOK", minSkill = 1, short = "Forlorn Cavern", note = "Safe indoor pool right beside Grimnur Stonebrand — Smallfish & Mud Snappers!" },
                  { zone = "Darnassus",      x = 47.9, y = 56.7, safe = true, tag = "COOK", minSkill = 1, short = "Craftsmen Pool", note = "Safe pool right beside Astaia — Smallfish & Mud Snappers for free Cooking!" },
                  { zone = "Westfall",       x = 34.9, y = 18.5, tag = "GOLD", minSkill = 1, short = "NW Coast · Oily", note = "Fish Oily Blackmouth pools & Floating Wreckage (use Shiny Baubles!) — strong early AH gold!" },
                  { zone = "Darkshore",      x = 36.2, y = 44.5, tag = "GOLD", minSkill = 1, short = "Auberdine Coast", note = "Oily Blackmouth schools & Wreckage right outside Auberdine (use Shiny Baubles)!" },
                  { zone = "The Barrens",    x = 52.5, y = 41.5, tag = "GOLD", minSkill = 1,  short = "Deviate Oases", note = "Deviate Fish sell HUGE on the AH (Savory Deviate Delight) — works even at low Fishing!" },
              },
              Horde = {
                  { zone = "The Barrens",       x = 52.5, y = 41.5, tag = "GOLD", minSkill = 1,  short = "Deviate Oases", note = "Forgotten Pools / Lushwater Oasis: Deviate Fish sell HUGE on the AH right from skill 1!" },
                  { zone = "Orgrimmar",         x = 69.8, y = 29.2, safe = true, tag = "COOK", minSkill = 1, short = "Valley of Honor", note = "Starter pond beside Lumak (a few fish get away until 75) — Smallfish & Mud Snappers for free Cooking 1-100!" },
                  { zone = "Undercity",         x = 80.7, y = 31.3, safe = true, tag = "COOK", minSkill = 1, short = "Canals", note = "Safe water beside Armand Cromwell — fast Smallfish & Mud Snappers!" },
                  { zone = "Thunder Bluff",     x = 56.1, y = 46.4, safe = true, tag = "COOK", minSkill = 1, short = "Pools of Vision", note = "Safe pond beside Kah Mistrunner — fast Smallfish & Mud Snappers!" },
                  { zone = "Silverpine Forest", x = 36.8, y = 44.0, tag = "GOLD", minSkill = 1, short = "West Coast · Oily", note = "Oily Blackmouth schools & Floating Wreckage trunks along the coast (use Shiny Baubles)!" },
              },
          } },

        { kind = "step", locs = FISH_TRAINERS, step = {
            trainGoal = "Train |cSLG_WARN_Journeyman Fishing (cap 150)|r and restock |cSLG_LOOT_Shiny Baubles / Nightcrawlers|r!",
            notes = { "Train Journeyman Fishing from your nearest capital trainer." },
            actions = { { type = "skill", prof = "Fishing", maxRank = 150, text = "Train Journeyman Fishing" } },
            shopBuys = {
                { itemId = 6530, name = "Nightcrawlers", count = 10, cost = 90, vendorNpc = "Fishing supplier", vendorZone = "next to the trainer", fromSkill = 75, untilSkill = 225, label = "+50 lure, coastal pools" },
            },
        } },

        { kind = "fish_bracket", fromSkill = 50, toSkill = 125,
          header = "50-125 (DEVIATE FISH, OILY BLACKMOUTH & COOKING 50-175):",
          catches = {
              { itemId = 6522, name = "Deviate Fish" },
              { itemId = 6358, name = "Oily Blackmouth" },
              { itemId = 6308, name = "Catfish" },
          },
          cookingNote = "Keep |cSLG_LOOT_Longjaw Mud Snapper|r & |cSLG_LOOT_Bristle Whisker Catfish|r for free Cooking 50-175. List |cSLG_LOOT_Deviate Fish|r, |cSLG_LOOT_Oily Blackmouth|r & Wreckage loot on the AH for easy skill/gear silver!",
          gearTip = "Equip |cSLG_LOOT_Strong Fishing Pole (+5)|r + |cSLG_LOOT_Nightcrawlers (+50)|r so coastal Oily Blackmouth & Floating Wreckage pools never slip away!",
          spots = {
              Alliance = {
                  { zone = "Westfall",           x = 34.9, y = 18.5, tag = "GOLD", minSkill = 1, short = "Coast · Oily/Trunks", note = "Run the Westfall beach for Oily Blackmouth schools (Free Action Potion gold) + Floating Wreckage trunks!" },
                  { zone = "Darkshore",          x = 36.2, y = 44.5, tag = "GOLD", minSkill = 1, short = "Coast · Oily/Trunks", note = "Auberdine north/south coast: dense Oily Blackmouth schools + Floating Wreckage trunks!" },
                  { zone = "The Barrens",        x = 52.5, y = 41.5, tag = "GOLD", minSkill = 1, short = "Deviate Oases", note = "Forgotten Pools & Lushwater Oasis — nonstop Deviate Fish (huge AH seller at every level)!" },
                  { zone = "Loch Modan",         x = 40.8, y = 52.5, tag = "COOK", minSkill = 1, short = "The Loch Shore", note = "Fast Longjaw Mud Snapper & Bristle Whisker Catfish to power Cooking 50-175!" },
                  { zone = "Redridge Mountains", x = 27.1, y = 48.6, tag = "COOK", minSkill = 55, short = "Lake Everstill", note = "Right by Lakeshire bridge — safe Mud Snapper & Bristle Whisker Catfish!" },
              },
              Horde = {
                  { zone = "The Barrens",       x = 52.5, y = 41.5, tag = "GOLD", minSkill = 1, short = "Deviate Oases", note = "Forgotten Pools (52,41) & Lushwater Oasis (46,39): Deviate Fish fund all your L10-30 skills & gear!" },
                  { zone = "Silverpine Forest", x = 36.8, y = 44.0, tag = "GOLD", minSkill = 1, short = "Coast · Oily/Trunks", note = "West coast Oily Blackmouth pools + Floating Wreckage (cloth, leather, potions, greens)!" },
                  { zone = "The Barrens",       x = 63.8, y = 38.5, safe = true, tag = "G+C", minSkill = 1, short = "Ratchet Docks", note = "Safe docks: Oily Blackmouth pools + Bristle Whisker Catfish (Cooking 100-175)!" },
                  { zone = "Hillsbrad Foothills", x = 61.5, y = 26.5, tag = "COOK", minSkill = 55, short = "Tarren Mill River", note = "Easy Bristle Whisker Catfish right by Tarren Mill for Cooking 100-175!" },
              },
          } },

        { kind = "fish_bracket", fromSkill = 125, toSkill = 150,
          header = "125-150 (FIREFIN SNAPPER, WRECKAGE TRUNKS & CATFISH):",
          catches = {
              { itemId = 6359, name = "Firefin Snapper" },
              { itemId = 6358, name = "Oily Blackmouth" },
              { itemId = 8365, name = "Mithril Head Trout" },
          },
          cookingNote = "Save |cSLG_LOOT_Bristle Whisker Catfish|r & |cSLG_LOOT_Mithril Head Trout|r for Cooking 100-225. Sell |cSLG_LOOT_Firefin Snapper|r (Elixir of Firepower) & |cSLG_LOOT_Oily Blackmouth|r!",
          gearTip = "Keep |cSLG_LOOT_Nightcrawlers (+50)|r active on coastal pools — Floating Wreckage Iron Bound Trunks drop bolts of Silk/Wool, potions & BoE greens! Bring |cSLG_WARN_90s|r for the Expert Fishing book in Booty Bay next.",
          spots = {
              Alliance = {
                  { zone = "Wetlands",            x = 8.1,  y = 58.6, safe = true, tag = "G+C", minSkill = 55, short = "Menethil Docks", note = "Safe docks: Oily Blackmouth, Firefin Snapper pools, Floating Wreckage & Bristle Whisker Catfish!" },
                  { zone = "Hillsbrad Foothills", x = 50.4, y = 66.3, tag = "GOLD", minSkill = 55, short = "Southshore Coast", note = "Dense Firefin Snapper, Oily Blackmouth & Floating Wreckage right outside Southshore!" },
                  { zone = "Ashenvale",           x = 15.2, y = 20.4, tag = "GOLD", minSkill = 55, short = "Zoram Strand", note = "Kalimdor coast: Oily Blackmouth, Firefin Snapper & Floating Wreckage trunks!" },
                  { zone = "Ashenvale",           x = 47.6, y = 44.6, tag = "COOK", minSkill = 55, short = "Falfarren River", note = "Nonstop Bristle Whisker Catfish & Mithril Head Trout for Cooking 100-225!" },
              },
              Horde = {
                  { zone = "Hillsbrad Foothills", x = 50.4, y = 66.3, tag = "GOLD", minSkill = 55, short = "Hillsbrad Coast", note = "Coast east/west of Southshore: Firefin Snapper, Oily Blackmouth & Wreckage trunks!" },
                  { zone = "Ashenvale",           x = 15.2, y = 20.4, tag = "GOLD", minSkill = 55, short = "Zoram Strand", note = "Right beside Zoram'gar Outpost: Oily Blackmouth, Firefin Snapper & Wreckage!" },
                  { zone = "The Barrens",         x = 63.8, y = 38.5, safe = true, tag = "G+C", minSkill = 1, short = "Ratchet Coast", note = "Safe Ratchet shore: Oily Blackmouth, Firefin Snapper & Catfish!" },
                  { zone = "Hillsbrad Foothills", x = 61.5, y = 26.5, tag = "COOK", minSkill = 55, short = "Tarren Mill River", note = "Safe river near Tarren Mill: Bristle Whisker Catfish & Mithril Head Trout!" },
              },
          },
          actions = { { type = "skill", prof = "Fishing", level = 150, text = "Fish to Fishing 150 (ready for Expert book!)" } } },

        { kind = "step", step = {
            target = "Old Man Heming",
            notes = { "|cSLG_WARN_EXPERT FISHING BOOK (CAP 225 — COSTS 90s):|r In Booty Bay, buy & read |cSLG_LOOT_Expert Fishing - The Bass and You|r (|cSLG_WARN_90s|r, requires Level 20 & Fishing 125) from |cSLG_NPC_Old Man Heming|r — also stock up on |cSLG_LOOT_Bright Baubles (+75)|r / |cSLG_LOOT_Nightcrawlers (+50)|r!" },
            waypoints = { { zone = "Stranglethorn Vale", x = 27.4, y = 77.2 } },
            shopBuys = {
                { itemId = 16083, name = "Expert Fishing - The Bass and You", cost = 9000, vendorNpc = "Old Man Heming", vendorZone = "Stranglethorn Vale", fromSkill = 125, untilMaxRank = 225 },
                { itemId = 6532, name = "Bright Baubles", count = 10, cost = 225, vendorNpc = "Old Man Heming", vendorZone = "Stranglethorn Vale", fromSkill = 200, untilSkill = 300, label = "+75 lure, 225-300" },
            },
            actions = { { type = "skill", prof = "Fishing", maxRank = 225, text = "Buy (90s) & read Expert Fishing - The Bass and You" } },
        } },

        { kind = "fish_bracket", fromSkill = 150, toSkill = 225,
          header = "150-225 (MOUNT-GOLD BRACKET — FIREFIN, EELS, TRUNKS & POLE UPGRADE!):",
          catches = {
              { itemId = 13422, name = "Stonescale Eel" },
              { itemId = 6359,  name = "Firefin Snapper" },
              { itemId = 8365,  name = "Mithril Head Trout" },
          },
          cookingNote = "Keep |cSLG_LOOT_Mithril Head Trout|r & |cSLG_LOOT_Spotted Yellowtail|r for Cooking 175-275. Sell |cSLG_LOOT_Firefin Snapper|r, |cSLG_LOOT_Stonescale Eel|r & Mithril Bound Trunks!",
          gearTip = "In Desolace (Shadowprey), loot underwater |cSLG_OBJ_Shellfish Traps|r for |cSLG_LOOT_Big Iron Fishing Pole (+20 Fishing)|r! (Horde L44+: grab |cSLG_LOOT_Nat Pagle's Extreme Angler FC-5000 (+25)|r from |cSLG_NPC_Katoom the Angler|r in Hinterlands 80.3, 81.5!)",
          spots = {
              Alliance = {
                  { zone = "Stranglethorn Vale", x = 26.5, y = 74.0, safe = true, tag = "GOLD", minSkill = 130, short = "Booty Bay Coast", note = "Firefin Snapper, Oily Blackmouth, Stonescale Eel (south!) & Floating Wreckage right next to Booty Bay AH!" },
                  { zone = "Desolace",           x = 34.0, y = 30.0, tag = "GOLD", minSkill = 130, short = "Sar'theris · +20 Pole", note = "Firefin Snapper, Wreckage trunks & Shellfish Traps (chance at Big Iron Fishing Pole +20)!" },
                  { zone = "Dustwallow Marsh",   x = 68.0, y = 51.0, safe = true, tag = "G+C", minSkill = 130, short = "Theramore Docks", note = "Safe docks: Firefin Snapper, Mithril Head Trout & Spotted Yellowtail!" },
                  { zone = "Swamp of Sorrows",   x = 94.0, y = 52.0, tag = "G+C", minSkill = 130, short = "Misty Reed Strand", note = "Firefin Snapper, Stonescale Eel (with lure) & Spotted Yellowtail!" },
              },
              Horde = {
                  { zone = "Stranglethorn Vale", x = 26.5, y = 74.0, safe = true, tag = "GOLD", minSkill = 130, short = "Booty Bay Coast", note = "Firefin Snapper, Oily Blackmouth, Stonescale Eel & Floating Wreckage right by Booty Bay!" },
                  { zone = "Desolace",           x = 25.0, y = 71.0, safe = true, tag = "GOLD", minSkill = 130, short = "Shadowprey · +20 Pole", note = "Safe docks + underwater Shellfish Traps (Big Iron Fishing Pole +20!) + Firefin & Wreckage!" },
                  { zone = "Stranglethorn Vale", x = 28.0, y = 30.0, tag = "G+C", minSkill = 130, short = "Savage Coast", note = "Near Grom'gol: Firefin Snapper, Oily Blackmouth, Wreckage & Mithril Head Trout!" },
                  { zone = "Swamp of Sorrows",   x = 94.0, y = 52.0, tag = "G+C", minSkill = 130, short = "Misty Reed Strand", note = "Near Stonard: Firefin Snapper, Stonescale Eel & Spotted Yellowtail!" },
              },
          },
          actions = {
              { type = "skill", prof = "Fishing", level = 225, text = "Fish to Fishing 225" },
              { type = "xp", level = 35, text = "Reach Character Level 35 for Nat Pagle's Artisan quest" },
          } },

        { kind = "step", step = {
            target = "Nat Pagle",
            notes = { "|cSLG_WARN_ARTISAN FISHING QUEST:|r Visit |cSLG_NPC_Nat Pagle|r on his small island in Dustwallow Marsh and accept |cSLG_OBJ_Nat Pagle, Angler Extreme|r!" },
            waypoints = { { zone = "Dustwallow Marsh", x = 58.6, y = 60.1 } },
            actions = { { type = "accept", qid = 6607, text = "Accept Nat Pagle, Angler Extreme" } },
        } },

        { kind = "step", step = {
            notes = { "Catch all 4 special fish (use |cSLG_LOOT_Bright Baubles (+75)|r / |cSLG_LOOT_Aquadynamic Fish Attractor (+100)|r!):", "• |cSLG_OBJ_Feralas Ahi|r — Verdantis River, Feralas (63.0, 52.0)\n• |cSLG_OBJ_Sar'theris Striker|r — Sar'theris Strand, Desolace (34.0, 30.0)\n• |cSLG_OBJ_Savage Coast Blue Sailfin|r — Savage Coast, STV (28.0, 30.0)\n• |cSLG_OBJ_Misty Reed Mahi Mahi|r — Misty Reed Strand, Swamp of Sorrows (94.0, 52.0)" },
            waypoints = {
                { zone = "Feralas",            x = 63.0, y = 52.0, radius = 50 },
                { zone = "Desolace",           x = 34.0, y = 30.0, radius = 50 },
                { zone = "Stranglethorn Vale", x = 28.0, y = 30.0, radius = 50 },
                { zone = "Swamp of Sorrows",   x = 94.0, y = 52.0, radius = 50 },
            },
            actions = {
                { type = "complete", qid = 6607, idx = 1, text = "Feralas Ahi (1)" },
                { type = "complete", qid = 6607, idx = 2, text = "Misty Reed Mahi Mahi (1)" },
                { type = "complete", qid = 6607, idx = 3, text = "Sar'theris Striker (1)" },
                { type = "complete", qid = 6607, idx = 4, text = "Savage Coast Blue Sailfin (1)" },
            },
        } },

        { kind = "step", step = {
            target = "Nat Pagle",
            notes = { "Return to |cSLG_NPC_Nat Pagle|r in Dustwallow Marsh to unlock |cSLG_WARN_Artisan Fishing (cap 300)|r!" },
            waypoints = { { zone = "Dustwallow Marsh", x = 58.6, y = 60.1 } },
            actions = {
                { type = "turnin", qid = 6607, text = "Turn in Nat Pagle, Angler Extreme" },
                { type = "skill", prof = "Fishing", maxRank = 300, text = "Unlock Artisan Fishing (cap 300)" },
            },
        } },

        { kind = "fish_bracket", fromSkill = 225, toSkill = 260,
          header = "225-260 (NIGHTFIN SNAPPER, STONESCALE EELS & MITHRIL TRUNKS):",
          catches = {
              { itemId = 13422, name = "Stonescale Eel" },
              { itemId = 13759, name = "Nightfin Snapper" },
              { itemId = 13893, name = "Large Mightfish" },
          },
          cookingNote = "Keep |cSLG_LOOT_Spotted Yellowtail|r (Cooking 225-275) & |cSLG_LOOT_Sunscale Salmon|r (250-300). Sell |cSLG_LOOT_Stonescale Eel|r (Flask of the Titans!) & |cSLG_LOOT_Nightfin Snapper|r (MP5 raid food)!",
          gearTip = "Use |cSLG_LOOT_Bright Baubles (+75)|r to hit 300+ effective skill — zero misses in Tanaris, Feralas & Hinterlands! |cSLG_WARN_Nightfin Snapper|r peaks midnight-6am; |cSLG_WARN_Stonescale Eel|r peaks night/dawn.",
          spots = {
              { zone = "Tanaris",         x = 68.0, y = 23.0, tag = "GOLD", minSkill = 205, short = "Steamwheedle Coast", note = "Stonescale Eel, Firefin Snapper, Spotted Yellowtail & Floating Wreckage (Mithril Bound Trunks -> Runecloth, Rugged Leather, Major Potions)!" },
              { zone = "Feralas",         x = 45.0, y = 43.0, tag = "G+C",  minSkill = 205, short = "Forgotten Coast", note = "Stonescale Eel, Firefin Snapper, Mithril Bound Trunks & Nightfin Snapper (inland Verdantis River 63,52)!" },
              { zone = "Feralas",         x = 63.0, y = 52.0, tag = "G+C",  minSkill = 205, short = "Verdantis River", note = "Prime Nightfin Snapper (night MP5 raid gold!) & Sunscale Salmon (daytime Cooking 250-300)!" },
              { zone = "The Hinterlands", x = 80.4, y = 58.2, tag = "G+C",  minSkill = 205, short = "Overlook Coast", note = "EK coast: Stonescale Eel, Large Raw Mightfish, Spotted Yellowtail & Mithril Trunks!" },
          } },

        { kind = "fish_bracket", fromSkill = 260, toSkill = 300,
          header = "260-300 (ENDGAME RAID GOLD — EELS, WINTER SQUID, NIGHTFIN & ESSENCE OF WATER!):",
          catches = {
              { itemId = 7080,  name = "Essence of Water" },
              { itemId = 13422, name = "Stonescale Eel" },
              { itemId = 13755, name = "Winter Squid" },
              { itemId = 13893, name = "Large Mightfish" },
          },
          cookingNote = "Use |cSLG_LOOT_Sunscale Salmon|r, |cSLG_LOOT_Nightfin Snapper|r & |cSLG_LOOT_Large Raw Mightfish|r (+10 Sta) to finish Cooking 250-300 for free — sell the surplus + |cSLG_LOOT_Winter Squid|r & |cSLG_LOOT_Essence of Water|r for big epic-mount gold!",
          gearTip = "Azshara, Tanaris, Feralas, The Hinterlands and Moonglade need skill 205; fish stop getting away at 300 — always keep |cSLG_LOOT_Bright Baubles (+75)|r or |cSLG_LOOT_Aquadynamic Fish Attractor (+100)|r + your best pole equipped!",
          spots = {
              { zone = "Azshara",         x = 55.2, y = 40.1, tag = "GOLD", minSkill = 205, short = "Bay of Storms", note = "Best endgame gold loop: Stonescale Eel, Winter Squid (autumn/winter), Large Mightfish, Mithril Trunks & Elemental Water pools (Essence of Water)!" },
              { zone = "Moonglade",       x = 51.7, y = 45.1, safe = true, tag = "G+C", minSkill = 205, short = "Lake Elune'ara", note = "100% safe zero-mob lake: farm Nightfin Snapper (night MP5 gold!) & Sunscale Salmon (Cooking 250-300)!" },
              { zone = "Tanaris",         x = 64.0, y = 48.0, tag = "GOLD", minSkill = 205, short = "Lost Rigger Coast", note = "Stonescale Eel schools, Winter Squid & Mithril Bound Trunks along the southern cliffs!" },
              { zone = "The Hinterlands", x = 80.4, y = 58.2, tag = "G+C",  minSkill = 205, short = "Overlook Coast", note = "EK endgame coast: Stonescale Eel, Large Raw Mightfish, Winter Squid & Spotted Yellowtail!" },
          } },
    },
})
