-- ============================================================================
-- Sharpie's Leveling Guide — Guides\Professions_Gathering.lua
-- WoW Forever 1-300 Gathering Profession Routes (Herbalism, Mining, Skinning).
-- Multi-waypoint loops + Smelting breakpoints + Forever zones (Mount Hyjal).
-- Copyright (c) 2026 SuperSharpie. All Rights Reserved.
-- ============================================================================

local _, SLG = ...

-- ============================================================================
-- 1. Herbalism (1-300)
-- ============================================================================
SLG:RegisterGuide({
    id = "prof_herbalism",
    name = "Herbalism (1-300)",
    pack = "professions",
    profName = "Herbalism",
    group = "WoW Forever Professions",
    subgroup = "Gathering Professions (1-300)",
    minLevel = 1, maxLevel = 60,
    steps = {
        { faction = "Alliance", target = "Tannysa",
          notes = { "Talk to |cSLG_NPC_Tannysa|r in Stormwind Mage Quarter (or |cSLG_NPC_Reyna Stonebranch|r in Ironforge 55.9, 59.1) to learn |cSLG_WARN_Apprentice Herbalism|r and toggle |cSLG_OBJ_Find Herbs|r on your minimap!" },
          waypoints = { { zone = "Stormwind City", x = 54.3, y = 84.1 } },
          trainGoal = "Learn |cSLG_WARN_Apprentice Herbalism|r and toggle |cSLG_OBJ_Find Herbs|r on your minimap!",
          actions = { { type = "skill", prof = "Herbalism", maxRank = 75, text = "Learn Apprentice Herbalism" } } },
        { faction = "Horde", target = "Jandi",
          notes = { "Talk to |cSLG_NPC_Jandi|r in Orgrimmar The Drag (or |cSLG_NPC_Martha Alliestar|r in Undercity 54.0, 49.5) to learn |cSLG_WARN_Apprentice Herbalism|r and toggle |cSLG_OBJ_Find Herbs|r on your minimap!" },
          waypoints = { { zone = "Orgrimmar", x = 55.6, y = 39.5 } },
          trainGoal = "Learn |cSLG_WARN_Apprentice Herbalism|r and toggle |cSLG_OBJ_Find Herbs|r on your minimap!",
          actions = { { type = "skill", prof = "Herbalism", maxRank = 75, text = "Learn Apprentice Herbalism" } } },

        { faction = "Alliance",
          notes = { "|cSLG_WARN_1-75 LOOP (ELWYNN / DUN MOROGH / ZEPHRAS):|r Loop Elwynn Forest for |cSLG_LOOT_Peacebloom|r, |cSLG_LOOT_Silverleaf|r & |cSLG_LOOT_Earthroot|r (50+)." },
          waypoints = {
              { zone = "Elwynn Forest", x = 44.0, y = 60.0, radius = 55 },
              { zone = "Elwynn Forest", x = 64.0, y = 55.0, radius = 55 },
              { zone = "Elwynn Forest", x = 76.0, y = 65.0, radius = 55 },
              { zone = "Elwynn Forest", x = 54.0, y = 78.0, radius = 55 },
              { zone = "Elwynn Forest", x = 32.0, y = 74.0, radius = 55 },
          },
          actions = { { type = "skill", prof = "Herbalism", level = 70, text = "Gather starter herbs to Herbalism 70" } } },
        { faction = "Horde",
          notes = { "|cSLG_WARN_1-75 LOOP (TIRISFAL / DUROTAR / MULGORE):|r Loop Tirisfal Glades for |cSLG_LOOT_Peacebloom|r, |cSLG_LOOT_Silverleaf|r & |cSLG_LOOT_Earthroot|r (50+)." },
          waypoints = {
              { zone = "Tirisfal Glades", x = 56.0, y = 54.0, radius = 55 },
              { zone = "Tirisfal Glades", x = 72.0, y = 52.0, radius = 55 },
              { zone = "Tirisfal Glades", x = 78.0, y = 34.0, radius = 55 },
              { zone = "Tirisfal Glades", x = 54.0, y = 34.0, radius = 55 },
              { zone = "Tirisfal Glades", x = 38.0, y = 48.0, radius = 55 },
          },
          actions = { { type = "skill", prof = "Herbalism", level = 70, text = "Gather starter herbs to Herbalism 70" } } },

        { faction = "Alliance", target = "Tannysa",
          notes = { "Visit |cSLG_NPC_Tannysa|r (Stormwind) or |cSLG_NPC_Reyna Stonebranch|r (Ironforge) to train |cSLG_WARN_Journeyman Herbalism (cap 150)|r." },
          waypoints = { { zone = "Stormwind City", x = 54.3, y = 84.1 } },
          actions = { { type = "skill", prof = "Herbalism", maxRank = 150, text = "Train Journeyman Herbalism" } } },
        { faction = "Horde", target = "Jandi",
          notes = { "Visit |cSLG_NPC_Jandi|r (Orgrimmar) or |cSLG_NPC_Martha Alliestar|r (Undercity) to train |cSLG_WARN_Journeyman Herbalism (cap 150)|r." },
          waypoints = { { zone = "Orgrimmar", x = 55.6, y = 39.5 } },
          actions = { { type = "skill", prof = "Herbalism", maxRank = 150, text = "Train Journeyman Herbalism" } } },

        { notes = { "|cSLG_WARN_70-150 LOOP (HILLSBRAD / WETLANDS / ASHENVALE):|r Circle Hillsbrad Foothills for |cSLG_LOOT_Mageroyal|r, |cSLG_LOOT_Briarthorn|r, |cSLG_LOOT_Bruiseweed|r & |cSLG_LOOT_Wild Steelbloom|r (115+)." },
          waypoints = {
              { zone = "Hillsbrad Foothills", x = 35.0, y = 38.0, radius = 55 },
              { zone = "Hillsbrad Foothills", x = 54.0, y = 30.0, radius = 55 },
              { zone = "Hillsbrad Foothills", x = 75.0, y = 35.0, radius = 55 },
              { zone = "Hillsbrad Foothills", x = 70.0, y = 55.0, radius = 55 },
              { zone = "Hillsbrad Foothills", x = 40.0, y = 56.0, radius = 55 },
          },
          actions = { { type = "skill", prof = "Herbalism", level = 145, text = "Gather mid-tier herbs to Herbalism 145" } } },

        { faction = "Alliance", target = "Tannysa",
          notes = { "Visit |cSLG_NPC_Tannysa|r (Stormwind) or |cSLG_NPC_Reyna Stonebranch|r (Ironforge) to train |cSLG_WARN_Expert Herbalism (cap 225)|r." },
          waypoints = { { zone = "Stormwind City", x = 54.3, y = 84.1 } },
          actions = { { type = "skill", prof = "Herbalism", maxRank = 225, text = "Train Expert Herbalism" } } },
        { faction = "Horde", target = "Jandi",
          notes = { "Visit |cSLG_NPC_Jandi|r (Orgrimmar) or |cSLG_NPC_Martha Alliestar|r (Undercity) to train |cSLG_WARN_Expert Herbalism (cap 225)|r." },
          waypoints = { { zone = "Orgrimmar", x = 55.6, y = 39.5 } },
          actions = { { type = "skill", prof = "Herbalism", maxRank = 225, text = "Train Expert Herbalism" } } },

        { notes = { "|cSLG_WARN_145-220 LOOP (STRANGLETHORN / SWAMP OF SORROWS):|r Loop northern/central Stranglethorn Vale for |cSLG_LOOT_Kingsblood|r, |cSLG_LOOT_Liferoot|r (rivers), |cSLG_LOOT_Fadeleaf|r, |cSLG_LOOT_Goldthorn|r (~5s!) & |cSLG_LOOT_Khadgar's Whisker|r (~4s!)." },
          waypoints = {
              { zone = "Stranglethorn Vale", x = 42.0, y = 14.0, radius = 55 },
              { zone = "Stranglethorn Vale", x = 48.0, y = 28.0, radius = 55 },
              { zone = "Stranglethorn Vale", x = 35.0, y = 40.0, radius = 55 },
              { zone = "Stranglethorn Vale", x = 28.0, y = 24.0, radius = 55 },
              { zone = "Swamp of Sorrows", x = 46.0, y = 48.0, radius = 60 },
          },
          actions = { { type = "skill", prof = "Herbalism", level = 220, text = "Gather Expert herbs to Herbalism 220" } } },

        { faction = "Alliance", target = "Tannysa",
          notes = { "Visit |cSLG_NPC_Tannysa|r (Stormwind) or |cSLG_NPC_Reyna Stonebranch|r (Ironforge) to train |cSLG_WARN_Artisan Herbalism (cap 300)|r." },
          waypoints = { { zone = "Stormwind City", x = 54.3, y = 84.1 } },
          actions = { { type = "skill", prof = "Herbalism", maxRank = 300, text = "Train Artisan Herbalism" } } },
        { faction = "Horde", target = "Jandi",
          notes = { "Visit |cSLG_NPC_Jandi|r (Orgrimmar) or |cSLG_NPC_Martha Alliestar|r (Undercity) to train |cSLG_WARN_Artisan Herbalism (cap 300)|r." },
          waypoints = { { zone = "Orgrimmar", x = 55.6, y = 39.5 } },
          actions = { { type = "skill", prof = "Herbalism", maxRank = 300, text = "Train Artisan Herbalism" } } },

        { notes = { "|cSLG_WARN_220-270 LOOP (THE HINTERLANDS / FERALAS):|r Loop The Hinterlands for massive |cSLG_LOOT_Sungrass|r (~17s!), |cSLG_LOOT_Purple Lotus|r, |cSLG_LOOT_Goldthorn|r & |cSLG_LOOT_Ghost Mushroom|r." },
          waypoints = {
              { zone = "The Hinterlands", x = 24.0, y = 50.0, radius = 55 },
              { zone = "The Hinterlands", x = 44.0, y = 44.0, radius = 55 },
              { zone = "The Hinterlands", x = 66.0, y = 48.0, radius = 55 },
              { zone = "The Hinterlands", x = 60.0, y = 68.0, radius = 55 },
              { zone = "The Hinterlands", x = 35.0, y = 68.0, radius = 55 },
          },
          actions = { { type = "skill", prof = "Herbalism", level = 270, text = "Gather Sungrass & Purple Lotus to 270" } } },

        { notes = { "|cSLG_WARN_270-300 PROFIT LOOP (PLAGUELANDS / UN'GORO / FELWOOD / HYJAL):|r Farm |cSLG_LOOT_Dreamfoil|r (~19s), |cSLG_LOOT_Golden Sansam|r (~15s), |cSLG_LOOT_Mountain Silversage|r (~15s) & |cSLG_LOOT_Plaguebloom|r (~28s!) straight to |cSLG_OBJ_Herbalism 300|r!" },
          waypoints = {
              { zone = "Eastern Plaguelands", x = 30.0, y = 65.0, radius = 60 },
              { zone = "Eastern Plaguelands", x = 52.0, y = 42.0, radius = 60 },
              { zone = "Eastern Plaguelands", x = 75.0, y = 52.0, radius = 60 },
              { zone = "Un'Goro Crater", x = 50.0, y = 46.0, radius = 60 },
              { zone = "Mount Hyjal", x = 48.0, y = 60.0, radius = 60 },
          },
          actions = { { type = "skill", prof = "Herbalism", level = 300, text = "Gather endgame herbs to Herbalism 300!" } } },
    },
})

-- ============================================================================
-- 2. Mining (1-300) — Hybrid Smelting + High-Density Ore Circuits
-- ============================================================================
SLG:RegisterGuide({
    id = "prof_mining",
    name = "Mining (1-300 · Smelt + Ore Loops)",
    pack = "professions",
    profName = "Mining",
    group = "WoW Forever Professions",
    subgroup = "Gathering Professions (1-300)",
    minLevel = 1, maxLevel = 60,
    steps = {
        { faction = "Alliance", target = "Gelman Stonehand",
          notes = { "Talk to |cSLG_NPC_Gelman Stonehand|r in Stormwind Dwarven District (or |cSLG_NPC_Geofram Bouldertoe|r in Ironforge 50.0, 26.3) to learn |cSLG_WARN_Apprentice Mining|r, buy a |cSLG_LOOT_Mining Pick|r, and toggle |cSLG_OBJ_Find Minerals|r!" },
          waypoints = { { zone = "Stormwind City", x = 59.2, y = 37.8 } },
          trainGoal = "Learn |cSLG_WARN_Apprentice Mining|r, buy a |cSLG_LOOT_Mining Pick|r, and toggle |cSLG_OBJ_Find Minerals|r!",
          actions = { { type = "skill", prof = "Mining", maxRank = 75, text = "Learn Apprentice Mining" } } },
        { faction = "Horde", target = "Makaru",
          notes = { "Talk to |cSLG_NPC_Makaru|r in Orgrimmar Valley of Honor (or |cSLG_NPC_Brom Killian|r in Undercity 56.0, 37.5) to learn |cSLG_WARN_Apprentice Mining|r, buy a |cSLG_LOOT_Mining Pick|r, and toggle |cSLG_OBJ_Find Minerals|r!" },
          waypoints = { { zone = "Orgrimmar", x = 73.1, y = 26.1 } },
          trainGoal = "Learn |cSLG_WARN_Apprentice Mining|r, buy a |cSLG_LOOT_Mining Pick|r, and toggle |cSLG_OBJ_Find Minerals|r!",
          actions = { { type = "skill", prof = "Mining", maxRank = 75, text = "Learn Apprentice Mining" } } },

        { faction = "Alliance",
          notes = { "|cSLG_WARN_1-65 COPPER LOOP (DUN MOROGH / DARKSHORE / ELWYNN):|r Loop Dun Morogh hills for |cSLG_LOOT_Copper Veins|r — and |cSLG_OBJ_Smelt Copper|r at any forge for fast bonus skill-ups up to 65!" },
          waypoints = {
              { zone = "Dun Morogh", x = 68.0, y = 55.0, radius = 55 },
              { zone = "Dun Morogh", x = 78.0, y = 44.0, radius = 55 },
              { zone = "Dun Morogh", x = 50.0, y = 36.0, radius = 55 },
              { zone = "Dun Morogh", x = 30.0, y = 44.0, radius = 55 },
              { zone = "Dun Morogh", x = 42.0, y = 58.0, radius = 55 },
          },
          actions = { { type = "skill", prof = "Mining", level = 65, text = "Mine & Smelt Copper to Mining 65" } } },
        { faction = "Horde",
          notes = { "|cSLG_WARN_1-65 COPPER LOOP (DUROTAR / MULGORE / TIRISFAL):|r Loop Durotar canyon rims for |cSLG_LOOT_Copper Veins|r — and |cSLG_OBJ_Smelt Copper|r at any forge for fast bonus skill-ups up to 65!" },
          waypoints = {
              { zone = "Durotar", x = 44.0, y = 24.0, radius = 55 },
              { zone = "Durotar", x = 52.0, y = 38.0, radius = 55 },
              { zone = "Durotar", x = 46.0, y = 58.0, radius = 55 },
              { zone = "Durotar", x = 38.0, y = 44.0, radius = 55 },
          },
          actions = { { type = "skill", prof = "Mining", level = 65, text = "Mine & Smelt Copper to Mining 65" } } },

        { faction = "Alliance", target = "Gelman Stonehand",
          notes = { "Train |cSLG_WARN_Journeyman Mining (cap 150)|r + |cSLG_OBJ_Smelt Tin / Bronze / Silver|r with |cSLG_NPC_Gelman Stonehand|r (Stormwind) or |cSLG_NPC_Geofram Bouldertoe|r (Ironforge).", "FAST TIP: Smelting |cSLG_LOOT_Bronze|r (65-75) and |cSLG_LOOT_Silver|r (75-125) skips tons of running!" },
          waypoints = { { zone = "Stormwind City", x = 59.2, y = 37.8 } },
          trainGoal = "Train |cSLG_WARN_Journeyman Mining (cap 150)|r + |cSLG_OBJ_Smelt Tin / Bronze / Silver|r.",
          actions = { { type = "skill", prof = "Mining", maxRank = 150, text = "Train Journeyman Mining" } } },
        { faction = "Horde", target = "Makaru",
          notes = { "Train |cSLG_WARN_Journeyman Mining (cap 150)|r + |cSLG_OBJ_Smelt Tin / Bronze / Silver|r with |cSLG_NPC_Makaru|r (Orgrimmar) or |cSLG_NPC_Brom Killian|r (Undercity).", "FAST TIP: Smelting |cSLG_LOOT_Bronze|r (65-75) and |cSLG_LOOT_Silver|r (75-125) skips tons of running!" },
          waypoints = { { zone = "Orgrimmar", x = 73.1, y = 26.1 } },
          trainGoal = "Train |cSLG_WARN_Journeyman Mining (cap 150)|r + |cSLG_OBJ_Smelt Tin / Bronze / Silver|r.",
          actions = { { type = "skill", prof = "Mining", maxRank = 150, text = "Train Journeyman Mining" } } },

        { notes = { "|cSLG_WARN_65-125 TIN & SILVER LOOP (HILLSBRAD / REDRIDGE / THOUSAND NEEDLES):|r Loop Hillsbrad Foothills cliffs for |cSLG_LOOT_Tin|r & |cSLG_LOOT_Silver Veins|r, smelting Tin/Bronze/Silver as you go." },
          waypoints = {
              { zone = "Hillsbrad Foothills", x = 28.0, y = 30.0, radius = 55 },
              { zone = "Hillsbrad Foothills", x = 52.0, y = 26.0, radius = 55 },
              { zone = "Hillsbrad Foothills", x = 76.0, y = 32.0, radius = 55 },
              { zone = "Redridge Mountains", x = 24.0, y = 24.0, radius = 55 },
              { zone = "Thousand Needles", x = 35.0, y = 35.0, radius = 60 },
          },
          actions = { { type = "skill", prof = "Mining", level = 125, text = "Mine & Smelt Tin/Silver to Mining 125" } } },

        { faction = "Alliance", target = "Gelman Stonehand",
          notes = { "Train |cSLG_WARN_Expert Mining (cap 225)|r + |cSLG_OBJ_Smelt Iron & Gold|r with |cSLG_NPC_Gelman Stonehand|r (Stormwind) or |cSLG_NPC_Geofram Bouldertoe|r (Ironforge)." },
          waypoints = { { zone = "Stormwind City", x = 59.2, y = 37.8 } },
          trainGoal = "Train |cSLG_WARN_Expert Mining (cap 225)|r + |cSLG_OBJ_Smelt Iron & Gold|r.",
          actions = { { type = "skill", prof = "Mining", maxRank = 225, text = "Train Expert Mining" } } },
        { faction = "Horde", target = "Makaru",
          notes = { "Train |cSLG_WARN_Expert Mining (cap 225)|r + |cSLG_OBJ_Smelt Iron & Gold|r with |cSLG_NPC_Makaru|r (Orgrimmar) or |cSLG_NPC_Brom Killian|r (Undercity)." },
          waypoints = { { zone = "Orgrimmar", x = 73.1, y = 26.1 } },
          trainGoal = "Train |cSLG_WARN_Expert Mining (cap 225)|r + |cSLG_OBJ_Smelt Iron & Gold|r.",
          actions = { { type = "skill", prof = "Mining", maxRank = 225, text = "Train Expert Mining" } } },

        { notes = { "|cSLG_WARN_125-175 IRON & GOLD LOOP (ARATHI / BADLANDS / THOUSAND NEEDLES):|r Circle Arathi Highlands ridges for |cSLG_LOOT_Iron|r & |cSLG_LOOT_Gold Deposits|r (Smelt Iron to 150, Gold to 175!)." },
          waypoints = {
              { zone = "Arathi Highlands", x = 26.0, y = 36.0, radius = 55 },
              { zone = "Arathi Highlands", x = 50.0, y = 36.0, radius = 55 },
              { zone = "Arathi Highlands", x = 72.0, y = 48.0, radius = 55 },
              { zone = "Arathi Highlands", x = 56.0, y = 74.0, radius = 55 },
              { zone = "Badlands", x = 36.0, y = 30.0, radius = 55 },
          },
          actions = { { type = "skill", prof = "Mining", level = 175, text = "Mine & Smelt Iron/Gold to Mining 175" } } },

        { notes = { "|cSLG_WARN_175-230 MITHRIL LOOP (BADLANDS / HINTERLANDS / TANARIS):|r Loop the Badlands rim & canyons for dense |cSLG_LOOT_Mithril|r (~10s/ore!) & |cSLG_LOOT_Truesilver|r (Smelt Mithril straight to 225!)." },
          waypoints = {
              { zone = "Badlands", x = 18.0, y = 40.0, radius = 55 },
              { zone = "Badlands", x = 44.0, y = 26.0, radius = 55 },
              { zone = "Badlands", x = 68.0, y = 42.0, radius = 55 },
              { zone = "Badlands", x = 50.0, y = 66.0, radius = 55 },
              { zone = "The Hinterlands", x = 46.0, y = 42.0, radius = 55 },
          },
          actions = { { type = "skill", prof = "Mining", level = 225, text = "Mine & Smelt Mithril to Mining 225" } } },

        { faction = "Alliance", target = "Gelman Stonehand",
          notes = { "Train |cSLG_WARN_Artisan Mining (cap 300)|r + |cSLG_OBJ_Smelt Truesilver & Thorium|r with |cSLG_NPC_Gelman Stonehand|r (Stormwind) or |cSLG_NPC_Geofram Bouldertoe|r (Ironforge)." },
          waypoints = { { zone = "Stormwind City", x = 59.2, y = 37.8 } },
          trainGoal = "Train |cSLG_WARN_Artisan Mining (cap 300)|r + |cSLG_OBJ_Smelt Truesilver & Thorium|r.",
          actions = { { type = "skill", prof = "Mining", maxRank = 300, text = "Train Artisan Mining" } } },
        { faction = "Horde", target = "Makaru",
          notes = { "Train |cSLG_WARN_Artisan Mining (cap 300)|r + |cSLG_OBJ_Smelt Truesilver & Thorium|r with |cSLG_NPC_Makaru|r (Orgrimmar) or |cSLG_NPC_Brom Killian|r (Undercity)." },
          waypoints = { { zone = "Orgrimmar", x = 73.1, y = 26.1 } },
          trainGoal = "Train |cSLG_WARN_Artisan Mining (cap 300)|r + |cSLG_OBJ_Smelt Truesilver & Thorium|r.",
          actions = { { type = "skill", prof = "Mining", maxRank = 300, text = "Train Artisan Mining" } } },

        { notes = { "|cSLG_WARN_225-275 SMALL THORIUM LOOP (UN'GORO CRATER / BURNING STEPPES):|r Hug the outer ridge of Un'Goro Crater (and Fire Plume Ridge) for |cSLG_LOOT_Small Thorium Veins|r (~22s/ore!) — Smelt Thorium to 275!" },
          waypoints = {
              { zone = "Un'Goro Crater", x = 32.0, y = 36.0, radius = 60 },
              { zone = "Un'Goro Crater", x = 56.0, y = 22.0, radius = 60 },
              { zone = "Un'Goro Crater", x = 76.0, y = 46.0, radius = 60 },
              { zone = "Un'Goro Crater", x = 64.0, y = 78.0, radius = 60 },
              { zone = "Un'Goro Crater", x = 34.0, y = 70.0, radius = 60 },
          },
          actions = { { type = "skill", prof = "Mining", level = 275, text = "Mine & Smelt Small Thorium to 275" } } },

        { notes = { "|cSLG_WARN_275-300 RICH THORIUM LOOP (EPL / WINTERSPRING / MOUNT HYJAL):|r Farm |cSLG_LOOT_Rich Thorium Veins|r & WoW Forever high-tier nodes across Eastern Plaguelands, Winterspring, and |cSLG_OBJ_Mount Hyjal|r straight to |cSLG_OBJ_Mining 300|r!" },
          waypoints = {
              { zone = "Eastern Plaguelands", x = 28.0, y = 62.0, radius = 60 },
              { zone = "Eastern Plaguelands", x = 54.0, y = 26.0, radius = 60 },
              { zone = "Eastern Plaguelands", x = 78.0, y = 46.0, radius = 60 },
              { zone = "Winterspring", x = 58.0, y = 48.0, radius = 60 },
              { zone = "Mount Hyjal", x = 46.0, y = 62.0, radius = 60 },
          },
          actions = { { type = "skill", prof = "Mining", level = 300, text = "Mine Rich Thorium to Mining 300!" } } },
    },
})

-- ============================================================================
-- 3. Skinning (1-300) — Pure-Beast High-Density Loops
-- ============================================================================
SLG:RegisterGuide({
    id = "prof_skinning",
    name = "Skinning (1-300)",
    pack = "professions",
    profName = "Skinning",
    group = "WoW Forever Professions",
    subgroup = "Gathering Professions (1-300)",
    minLevel = 1, maxLevel = 60,
    steps = {
        { faction = "Alliance", target = "Maris Granger",
          notes = { "Talk to |cSLG_NPC_Maris Granger|r in Stormwind Old Town (or |cSLG_NPC_Balthus Stoneflayer|r in Ironforge 39.9, 32.5) to learn |cSLG_WARN_Apprentice Skinning|r and buy a |cSLG_LOOT_Skinning Knife|r!" },
          waypoints = { { zone = "Stormwind City", x = 72.1, y = 62.2 } },
          trainGoal = "Learn |cSLG_WARN_Apprentice Skinning|r and buy a |cSLG_LOOT_Skinning Knife|r!",
          actions = { { type = "skill", prof = "Skinning", maxRank = 75, text = "Learn Apprentice Skinning" } } },
        { faction = "Horde", target = "Thuwd",
          notes = { "Talk to |cSLG_NPC_Thuwd|r in Orgrimmar The Drag (or |cSLG_NPC_Killian Hagey|r in Undercity 70.2, 59.2) to learn |cSLG_WARN_Apprentice Skinning|r and buy a |cSLG_LOOT_Skinning Knife|r!" },
          waypoints = { { zone = "Orgrimmar", x = 63.4, y = 45.4 } },
          trainGoal = "Learn |cSLG_WARN_Apprentice Skinning|r and buy a |cSLG_LOOT_Skinning Knife|r!",
          actions = { { type = "skill", prof = "Skinning", maxRank = 75, text = "Learn Apprentice Skinning" } } },

        { faction = "Alliance",
          notes = { "|cSLG_WARN_1-75 BEAST LOOP (ELWYNN / DUN MOROGH):|r Kill & skin Wolves, Boars & Bears across Elwynn Forest (L5-10) for |cSLG_LOOT_Light Leather|r." },
          waypoints = {
              { zone = "Elwynn Forest", x = 46.0, y = 64.0, radius = 55 },
              { zone = "Elwynn Forest", x = 64.0, y = 60.0, radius = 55 },
              { zone = "Elwynn Forest", x = 78.0, y = 66.0, radius = 55 },
          },
          actions = { { type = "skill", prof = "Skinning", level = 75, text = "Skin starter beasts to Skinning 75" } } },
        { faction = "Horde",
          notes = { "|cSLG_WARN_1-75 BEAST LOOP (DUROTAR / MULGORE):|r Kill & skin Boars, Scorpids, Plainstriders & Wolves across Durotar/Mulgore (L5-10) for |cSLG_LOOT_Light Leather|r." },
          waypoints = {
              { zone = "Durotar", x = 50.0, y = 44.0, radius = 55 },
              { zone = "Durotar", x = 44.0, y = 30.0, radius = 55 },
              { zone = "Mulgore", x = 48.0, y = 60.0, radius = 55 },
          },
          actions = { { type = "skill", prof = "Skinning", level = 75, text = "Skin starter beasts to Skinning 75" } } },

        { faction = "Alliance", target = "Maris Granger",
          notes = { "Train |cSLG_WARN_Journeyman Skinning (cap 150)|r with |cSLG_NPC_Maris Granger|r (Stormwind) or |cSLG_NPC_Balthus Stoneflayer|r (Ironforge)." },
          waypoints = { { zone = "Stormwind City", x = 72.1, y = 62.2 } },
          actions = { { type = "skill", prof = "Skinning", maxRank = 150, text = "Train Journeyman Skinning" } } },
        { faction = "Horde", target = "Thuwd",
          notes = { "Train |cSLG_WARN_Journeyman Skinning (cap 150)|r with |cSLG_NPC_Thuwd|r (Orgrimmar) or |cSLG_NPC_Killian Hagey|r (Undercity)." },
          waypoints = { { zone = "Orgrimmar", x = 63.4, y = 45.4 } },
          actions = { { type = "skill", prof = "Skinning", maxRank = 150, text = "Train Journeyman Skinning" } } },

        { faction = "Alliance",
          notes = { "|cSLG_WARN_75-150 BEAST LOOP (LOCH MODAN / WETLANDS):|r Skin Boars/Bears/Crocolisks in Loch Modan (75-115), then Raptors & Crocolisks in Wetlands (115-150) for |cSLG_LOOT_Medium Leather|r." },
          waypoints = {
              { zone = "Loch Modan", x = 35.0, y = 36.0, radius = 55 },
              { zone = "Wetlands", x = 30.0, y = 52.0, radius = 55 },
              { zone = "Wetlands", x = 56.0, y = 36.0, radius = 55 },
          },
          actions = { { type = "skill", prof = "Skinning", level = 150, text = "Skin Loch Modan & Wetlands beasts to 150" } } },
        { faction = "Horde",
          notes = { "|cSLG_WARN_75-150 BEAST LOOP (THE BARRENS / HILLSBRAD):|r Skin Raptors, Lions & Zhevras in The Barrens (75-120), then Bears & Lions in Hillsbrad (120-150) for |cSLG_LOOT_Medium Leather|r." },
          waypoints = {
              { zone = "The Barrens", x = 48.0, y = 40.0, radius = 55 },
              { zone = "The Barrens", x = 46.0, y = 66.0, radius = 55 },
              { zone = "Hillsbrad Foothills", x = 52.0, y = 34.0, radius = 55 },
          },
          actions = { { type = "skill", prof = "Skinning", level = 150, text = "Skin Barrens & Hillsbrad beasts to 150" } } },

        { faction = "Alliance", target = "Maris Granger",
          notes = { "Train |cSLG_WARN_Expert Skinning (cap 225)|r with |cSLG_NPC_Maris Granger|r (Stormwind) or |cSLG_NPC_Balthus Stoneflayer|r (Ironforge)." },
          waypoints = { { zone = "Stormwind City", x = 72.1, y = 62.2 } },
          actions = { { type = "skill", prof = "Skinning", maxRank = 225, text = "Train Expert Skinning" } } },
        { faction = "Horde", target = "Thuwd",
          notes = { "Train |cSLG_WARN_Expert Skinning (cap 225)|r with |cSLG_NPC_Thuwd|r (Orgrimmar) or |cSLG_NPC_Killian Hagey|r (Undercity)." },
          waypoints = { { zone = "Orgrimmar", x = 63.4, y = 45.4 } },
          actions = { { type = "skill", prof = "Skinning", maxRank = 225, text = "Train Expert Skinning" } } },

        { notes = { "|cSLG_WARN_150-220 BEAST LOOP (ARATHI / STRANGLETHORN VALE):|r Skin Raptors, Tigers & Panthers in Arathi Highlands and northern Stranglethorn Vale for |cSLG_LOOT_Heavy Leather|r!" },
          waypoints = {
              { zone = "Arathi Highlands", x = 54.0, y = 44.0, radius = 55 },
              { zone = "Stranglethorn Vale", x = 35.0, y = 16.0, radius = 55 },
              { zone = "Stranglethorn Vale", x = 30.0, y = 36.0, radius = 55 },
          },
          actions = { { type = "skill", prof = "Skinning", level = 220, text = "Skin Arathi & STV beasts to 220" } } },

        { faction = "Alliance", target = "Maris Granger",
          notes = { "Train |cSLG_WARN_Artisan Skinning (cap 300)|r with |cSLG_NPC_Maris Granger|r (Stormwind) or |cSLG_NPC_Balthus Stoneflayer|r (Ironforge)." },
          waypoints = { { zone = "Stormwind City", x = 72.1, y = 62.2 } },
          actions = { { type = "skill", prof = "Skinning", maxRank = 300, text = "Train Artisan Skinning" } } },
        { faction = "Horde", target = "Thuwd",
          notes = { "Train |cSLG_WARN_Artisan Skinning (cap 300)|r with |cSLG_NPC_Thuwd|r (Orgrimmar) or |cSLG_NPC_Killian Hagey|r (Undercity)." },
          waypoints = { { zone = "Orgrimmar", x = 63.4, y = 45.4 } },
          actions = { { type = "skill", prof = "Skinning", maxRank = 300, text = "Train Artisan Skinning" } } },

        { notes = { "|cSLG_WARN_220-260 BEAST LOOP (FERALAS / TANARIS / HINTERLANDS):|r Skin Feralas Yetis/Wolves/Bears or Tanaris Scorpids/Hyenas for |cSLG_LOOT_Thick Leather|r!" },
          waypoints = {
              { zone = "Feralas", x = 52.0, y = 52.0, radius = 55 },
              { zone = "The Hinterlands", x = 44.0, y = 56.0, radius = 55 },
              { zone = "Tanaris", x = 50.0, y = 38.0, radius = 55 },
          },
          actions = { { type = "skill", prof = "Skinning", level = 260, text = "Skin Feralas & Hinterlands beasts to 260" } } },

        { notes = { "|cSLG_WARN_260-300 FINAL LOOP (UN'GORO CRATER / WINTERSPRING):|r Skin |cSLG_MOB_Ravasaurus|r, |cSLG_MOB_Pterrordaxes|r, |cSLG_MOB_Gorillas|r (Un'Goro) and |cSLG_MOB_Frostsabers / Ice Thistle Yetis|r (Winterspring) for |cSLG_LOOT_Rugged Leather|r straight to |cSLG_OBJ_Skinning 300|r!" },
          waypoints = {
              { zone = "Un'Goro Crater", x = 64.0, y = 64.0, radius = 60 },
              { zone = "Un'Goro Crater", x = 44.0, y = 32.0, radius = 60 },
              { zone = "Winterspring", x = 52.0, y = 16.0, radius = 60 },
              { zone = "Winterspring", x = 67.0, y = 42.0, radius = 60 },
          },
          actions = { { type = "skill", prof = "Skinning", level = 300, text = "Skin Un'Goro & Winterspring beasts to 300!" } } },
    },
})
