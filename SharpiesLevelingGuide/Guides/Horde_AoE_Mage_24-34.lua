-- ============================================================================
-- Sharpie's Leveling Guide — Horde_AoE_Mage_24-34.lua
-- Hillsbrad Fields & Town Hall -> Murloc Coast -> Yeti Cave -> Arathi -> Shimmering Flats
-- Copyright (c) 2026 SuperSharpie. All Rights Reserved.
-- ============================================================================
local _, SLG = ...

SLG:RegisterDeferredPack("Horde", function()

-- ============================================================================
-- Chapter 6: 24-27 Hillsbrad Fields & Tarren Mill AoE
-- ============================================================================
SLG:RegisterGuide({
    name = "24-27 Hillsbrad Fields & Tarren Mill AoE",
    pack = "leveling",
    faction = "Horde",
    classMask = 128,
    group = "Sharpie's Forever AoE Mage",
    subgroup = "24-34 Max-Speed Horde AoE Mage",
    nextGuide = "28-30 Hillsbrad Murloc Coast AoE",
    minLevel = 24, maxLevel = 28,
    steps = {
        { notes = { "Hearth straight back to Tarren Mill (or fly from Undercity to Tarren Mill)!" }, actions = { { type = "hs", dest = "Tarren Mill", text = "Hearth to Tarren Mill" } } },
        { target = "Stanley", notes = { "Head west to the house at 32.6, 35.5 just north of Hillsbrad Fields and feed the Elixir of Pain to |cSLG_NPC_Stanley|r (+2,900 FREE XP!)." }, waypoints = { { zone = "Hillsbrad Foothills", x = 32.6, y = 35.5 } }, actions = { { type = "turnin", qid = 502, text = "Turn in Elixir of Pain" } } },
        { mobMinLvl = 24, mobMaxLvl = 26, notes = { "|cSLG_WARN_AoE CAMP #2 — HILLSBRAD SMITHY & FIELDS (L24-26 PURE MELEE!):|r Pull 3-4 melee Apprentices & Citizens around the smithy (32.0, 45.5), kill |cSLG_MOB_Blacksmith Verringtan|r, loot the Iron shipment! Ice Block at Level 25 makes the bigger pulls safe. Grind straight to Level 25!", "|cSLG_WARN_TALENT (L25):|r |cSLG_NPC_Ice Block 1/1|r!" }, waypoints = { { zone = "Hillsbrad Foothills", x = 32.0, y = 45.5, radius = 40 }, { zone = "Hillsbrad Foothills", x = 34.7, y = 44.6, radius = 45 }, { zone = "Hillsbrad Foothills", x = 44.0, y = 35.0, radius = 45 } }, actions = { { type = "complete", qid = 529, idx = 1, text = "Blacksmith Verringtan slain (1)" }, { type = "complete", qid = 529, idx = 2, text = "Hillsbrad Apprentice Blacksmith slain (4)" }, { type = "complete", qid = 529, idx = 3, text = "Shipment of Iron (1)" }, { type = "xp", level = 25, text = "Grind the smithy and fields to Level 25!" } } },
        { target = "High Executor Darthalia", notes = { "Return to Tarren Mill. Turn in Battle of Hillsbrad Pt 3 (+2,100 XP) and grab Part 4 (Magistrate Burnside & Town Hall) + Dangerous! (+2,300 XP)!" }, waypoints = { { zone = "Hillsbrad Foothills", x = 62.3, y = 20.4 } }, actions = { { type = "turnin", qid = 529, text = "Turn in Battle of Hillsbrad" }, { type = "accept", qid = 532, text = "Accept Battle of Hillsbrad" }, { type = "accept", qid = 567, text = "Accept Dangerous!" } } },
        { mobMinLvl = 23, mobMaxLvl = 26, notes = { "|cSLG_WARN_AoE CAMP #3 — HILLSBRAD TOWN HALL & FIELDS (L23-26 PURE MELEE!):|r Pull 4 melee |cSLG_MOB_Hillsbrad Councilmen|r & |cSLG_MOB_Farmers|r around the town hall (30.2, 42.2) — slay Magistrate Burnside, destroy the Hillsbrad Town Registry, and knock out Clerk Horrace Whitesteed + Citizen Wilkes (567)! Keep AoE-pulling the fields straight to Level 26!", "|cSLG_WARN_TALENTS (L25-26):|r |cSLG_NPC_Ice Block 1/1|r at L25 (HUGE AoE gather tool!) -> |cSLG_NPC_Frost Channeling 3/3|r at L26!" }, waypoints = { { zone = "Hillsbrad Foothills", x = 30.2, y = 42.2, radius = 40 }, { zone = "Hillsbrad Foothills", x = 34.7, y = 44.6, radius = 45 }, { zone = "Hillsbrad Foothills", x = 29.5, y = 42.0, radius = 35 } }, actions = { { type = "complete", qid = 532, idx = 1, text = "Magistrate Burnside slain (1)" }, { type = "complete", qid = 532, idx = 2, text = "Hillsbrad Councilman slain (5)" }, { type = "complete", qid = 532, idx = 3, text = "Hillsbrad Proclamation destroyed (1)" }, { type = "complete", qid = 532, idx = 4, text = "Hillsbrad Town Registry destroyed (1)" }, { type = "complete", qid = 567, idx = 1, text = "Clerk Horrace Whitesteed slain (1)" }, { type = "complete", qid = 567, idx = 2, text = "Citizen Wilkes slain (1)" }, { type = "xp", level = 26, text = "AoE Hillsbrad Fields to Level 26 (Cone of Cold unlocks!)!" } } },
        { target = "High Executor Darthalia", notes = { "Return to Tarren Mill and turn in Battle of Hillsbrad Pt 4 (+2,100 XP) for Part 5 (Foreman Bonds & Miners!)." }, waypoints = { { zone = "Hillsbrad Foothills", x = 62.3, y = 20.4 } }, actions = { { type = "turnin", qid = 532, text = "Turn in Battle of Hillsbrad" }, { type = "accept", qid = 539, text = "Accept Battle of Hillsbrad" } } },
        { notes = { "|cSLG_WARN_LEVEL 26 CONE OF COLD SPIKE!|r Cast |cSLG_WARN_Teleport: Undercity|r to train Cone of Cold & Frostbolt R5!" }, actions = { { type = "cast", spellId = 3563, dest = "Undercity", text = "Cast Teleport: Undercity" } } },
        { target = "Anastasia Hartwell", notes = { "Train |cSLG_WARN_Cone of Cold|r and |cSLG_WARN_Frostbolt (Rank 5)|r with |cSLG_NPC_Anastasia Hartwell|r!" }, waypoints = { { zone = "Undercity", x = 85.1, y = 10.0 } }, actions = { { type = "train", spellId = 120, text = "Train Cone of Cold" }, { type = "train", spellId = 8406, text = "Train Frostbolt (Rank 5)" } } },
        { target = "Michael Garrett", notes = { "Fly from Undercity back to Tarren Mill (keep HS ready!)." }, waypoints = { { zone = "Undercity", x = 63.3, y = 48.6 } }, actions = { { type = "fly", dest = "Tarren Mill", text = "Fly to Tarren Mill" } } },
        { mobMinLvl = 25, mobMaxLvl = 28, notes = { "|cSLG_WARN_AoE CAMP #4 — AZURELODE MINE & SOUTH HILLSBRAD (L25-28):|r Clear 10 melee |cSLG_MOB_Hillsbrad Miners|r + |cSLG_MOB_Foreman Bonds|r (539) and Miner Hackett + Farmer Kalaba (567) at Azurelode Mine (30.4, 55.6), pulling 4-packs with Ice Block -> Nova -> Blizzard -> Cone of Cold straight to |cSLG_OBJ_Level 28|r (unlocks Blizzard R2 AND all 4 Shimmering Flats quests immediately!)!", "|cSLG_WARN_TALENTS (L27-28):|r |cSLG_NPC_Permafrost 3/3|r at L27 -> |cSLG_NPC_Arctic Reach 1/2|r at L28 (+10% Blizzard/Nova/CoC range)!" }, waypoints = { { zone = "Hillsbrad Foothills", x = 30.4, y = 55.6, radius = 40 }, { zone = "Hillsbrad Foothills", x = 35.8, y = 46.2, radius = 40 } }, actions = { { type = "complete", qid = 539, idx = 1, text = "Foreman Bonds slain (1)" }, { type = "complete", qid = 539, idx = 2, text = "Hillsbrad Miner slain (10)" }, { type = "complete", qid = 567, idx = 3, text = "Miner Hackett slain (1)" }, { type = "complete", qid = 567, idx = 4, text = "Farmer Kalaba slain (1)" }, { type = "xp", level = 28, text = "Ding Level 28 (Blizzard Rank 2 + Shimmering Flats quests unlock!)!" } } },
        { target = "High Executor Darthalia", notes = { "Hearth to Tarren Mill and turn in Battle of Hillsbrad Pt 5 (+2,300 XP) & Dangerous! (+2,300 XP) to |cSLG_NPC_High Executor Darthalia|r!" }, waypoints = { { zone = "Hillsbrad Foothills", x = 62.3, y = 20.4 } }, actions = { { type = "turnin", qid = 539, text = "Turn in Battle of Hillsbrad" }, { type = "turnin", qid = 567, text = "Turn in Dangerous!" } } },
        { notes = { "|cSLG_WARN_HUGE L28 POWER SPIKE!|r Cast |cSLG_WARN_Teleport: Orgrimmar|r to train |cSLG_WARN_Blizzard (Rank 2)|r before the Hillsbrad murloc coast!" }, actions = { { type = "cast", spellId = 3567, dest = "Orgrimmar", text = "Cast Teleport: Orgrimmar" } } },
    },
})

-- ============================================================================
-- Chapter 7: 28-30 Hillsbrad Murloc Coast AoE
-- ============================================================================
SLG:RegisterGuide({
    name = "28-30 Hillsbrad Murloc Coast AoE",
    pack = "leveling",
    faction = "Horde",
    classMask = 128,
    group = "Sharpie's Forever AoE Mage",
    subgroup = "24-34 Max-Speed Horde AoE Mage",
    nextGuide = "30-32 Hillsbrad Yeti Cave AoE",
    minLevel = 28, maxLevel = 30,
    steps = {
        { target = "Pephredo", notes = { "|cSLG_WARN_HUGE L28 POWER SPIKE!|r Train |cSLG_WARN_Blizzard (Rank 2)|r, |cSLG_WARN_Arcane Intellect (Rank 3)|r, and |cSLG_WARN_Conjure Mana Agate|r with |cSLG_NPC_Pephredo|r before flying south!" }, waypoints = { { zone = "Orgrimmar", x = 38.4, y = 85.6 } }, actions = { { type = "train", spellId = 6141, text = "Train Blizzard (Rank 2)" }, { type = "train", spellId = 1461, text = "Train Arcane Intellect (Rank 3)" }, { type = "train", spellId = 759, text = "Train Conjure Mana Agate" } } },
        { notes = { "Cast |cSLG_WARN_Teleport: Undercity|r and fly to Tarren Mill for the Hillsbrad murloc coast!" }, actions = { { type = "cast", spellId = 3563, dest = "Undercity", text = "Cast Teleport: Undercity" } } },
        { target = "Michael Garrett", notes = { "Fly from Undercity to Tarren Mill, Hillsbrad Foothills." }, waypoints = { { zone = "Undercity", x = 63.3, y = 48.6 } }, actions = { { type = "fly", dest = "Tarren Mill", text = "Fly to Tarren Mill" } } },
        { mobMinLvl = 28, mobMaxLvl = 30, notes = { "|cSLG_WARN_AoE CAMP #5 — TORN FIN MURLOC COAST (L28-30 MELEE, WATCH HUTS!):|r Run south from Tarren Mill to the western Hillsbrad shore. Pull 4-5 melee |cSLG_MOB_Torn Fin Muckdwellers|r (L28-29) & |cSLG_MOB_Coastrunners|r (L29-30) on the open sand with Ice Block -> Nova -> Blizzard Rank 2 -> Cone of Cold. Kill |cSLG_MOB_Torn Fin Oracles|r (L30-31 healers) first or stay away from the huts, and finish runners before they bring more. Grind to Level 30!", "|cSLG_WARN_TALENT (L29):|r Finish |cSLG_NPC_Arctic Reach 2/2|r!" }, waypoints = { { zone = "Hillsbrad Foothills", x = 31.0, y = 72.9, radius = 45 }, { zone = "Hillsbrad Foothills", x = 26.5, y = 72.9, radius = 45 }, { zone = "Hillsbrad Foothills", x = 23.4, y = 67.2, radius = 45 }, { zone = "Hillsbrad Foothills", x = 31.0, y = 72.9, radius = 45 } }, actions = { { type = "xp", level = 30, text = "AoE the Torn Fin murlocs to Level 30!" } } },
        { notes = { "|cSLG_WARN_LEVEL 30 AoE SPIKE!|r Cast |cSLG_WARN_Teleport: Undercity|r to train Ice Armor, Water R4 & Arcane Explosion R3!" }, actions = { { type = "cast", spellId = 3563, dest = "Undercity", text = "Cast Teleport: Undercity" } } },
        { target = "Anastasia Hartwell", notes = { "Train |cSLG_WARN_Ice Armor|r, |cSLG_WARN_Conjure Water (Rank 4)|r, and |cSLG_WARN_Arcane Explosion (Rank 3)|r with |cSLG_NPC_Anastasia Hartwell|r!" }, waypoints = { { zone = "Undercity", x = 85.1, y = 10.0 } }, actions = { { type = "train", spellId = 7302, text = "Train Ice Armor" }, { type = "train", spellId = 6127, text = "Train Conjure Water (Rank 4)" }, { type = "train", spellId = 8438, text = "Train Arcane Explosion (Rank 3)" } } },
        { notes = { "Hearth straight back to Tarren Mill!" }, actions = { { type = "hs", dest = "Tarren Mill", text = "Hearth to Tarren Mill" } } },
    },
})

-- ============================================================================
-- Chapter 8: 30-32 Hillsbrad Yeti Cave AoE
-- ============================================================================
SLG:RegisterGuide({
    name = "30-32 Hillsbrad Yeti Cave AoE",
    pack = "leveling",
    faction = "Horde",
    classMask = 128,
    group = "Sharpie's Forever AoE Mage",
    subgroup = "24-34 Max-Speed Horde AoE Mage",
    nextGuide = "32-34 Arathi Farms & Shimmering Flats -> Dustwallow Prep",
    minLevel = 30, maxLevel = 32,
    steps = {
        { target = "Tallow", notes = { "In Tarren Mill, talk to |cSLG_NPC_Tallow|r for |cSLG_OBJ_The Hammer May Fall|r." }, waypoints = { { zone = "Hillsbrad Foothills", x = 61.8, y = 19.6 } }, actions = { { type = "accept", qid = 676, text = "Accept The Hammer May Fall" } } },
        { mobMinLvl = 30, mobMaxLvl = 32, notes = { "|cSLG_WARN_AoE CAMP #6 — HILLSBRAD YETI CAVE (L30-32 PURE MELEE, 34 SPAWNS!!):|r Run west to the Yeti Cave (44.7, 30.7) and chain-pull 4-5 |cSLG_MOB_Cave Yetis|r & |cSLG_MOB_Ferocious Yetis|r with Ice Block -> Nova -> Blizzard Rank 2 -> Cone of Cold shatter until Level 31 (you have Ice Armor now, so 5-mob pulls are safer)!", "|cSLG_WARN_TALENT (L30):|r Unlock |cSLG_NPC_Cold Snap 1/1|r (a second Frost Nova or Ice Block when a pull goes wrong)!" }, waypoints = { { zone = "Hillsbrad Foothills", x = 44.7, y = 30.7, radius = 35 }, { zone = "Hillsbrad Foothills", x = 44.0, y = 28.4, radius = 35 }, { zone = "Hillsbrad Foothills", x = 45.9, y = 34.0, radius = 35 } }, actions = { { type = "xp", level = 31, text = "AoE Hillsbrad Yeti Cave to Level 31!" } } },
        { mobMinLvl = 30, mobMaxLvl = 32, notes = { "Finish shredding |cSLG_MOB_Hillsbrad Cave Yetis|r with Ice Armor + Blizzard R2 + Cone of Cold all the way to Level 32!", "|cSLG_WARN_TALENTS (L31-32):|r |cSLG_NPC_Improved Cone of Cold 1/3|r at L31 -> |cSLG_NPC_2/3|r at L32!" }, waypoints = { { zone = "Hillsbrad Foothills", x = 44.7, y = 30.7, radius = 35 }, { zone = "Hillsbrad Foothills", x = 44.0, y = 28.4, radius = 35 } }, actions = { { type = "xp", level = 32, text = "AoE Hillsbrad Yeti Cave to Level 32!" } } },
        { notes = { "Run east through Thoradin's Wall into Arathi Highlands. On the way to Hammerfall, kill 8 |cSLG_MOB_Boulderfist Ogres|r and 10 |cSLG_MOB_Boulderfist Enforcers|r for |cSLG_OBJ_The Hammer May Fall|r. Avoid the Shamans!" }, waypoints = { { zone = "Arathi Highlands", x = 33.6, y = 44.6, radius = 45 }, { zone = "Arathi Highlands", x = 31.9, y = 41.0, radius = 45 } }, actions = { { type = "complete", qid = 676, idx = 1, text = "Boulderfist Ogre slain (8)" }, { type = "complete", qid = 676, idx = 2, text = "Boulderfist Enforcer slain (10)" } } },
        { target = "Urda", notes = { "Run east to Hammerfall and unlock the flight path at |cSLG_NPC_Urda|r!" }, waypoints = { { zone = "Arathi Highlands", x = 73.0, y = 32.7 } }, actions = { { type = "fp", node = "Hammerfall", text = "Get the Hammerfall flight path" } } },
        { target = "Innkeeper Adegwa", notes = { "Bind your Hearthstone in Hammerfall with |cSLG_NPC_Innkeeper Adegwa|r (right beside Arathi AoE farms!)." }, waypoints = { { zone = "Arathi Highlands", x = 73.8, y = 32.5 } }, actions = { { type = "home", location = "Hammerfall", text = "Set Hearthstone to Hammerfall" } } },
    },
})

-- ============================================================================
-- Chapter 9: 32-34 Arathi Farms & Shimmering Flats -> Dustwallow Prep
-- ============================================================================
SLG:RegisterGuide({
    name = "32-34 Arathi Farms & Shimmering Flats -> Dustwallow Prep",
    pack = "leveling",
    faction = "Horde",
    classMask = 128,
    group = "Sharpie's Forever AoE Mage",
    subgroup = "24-34 Max-Speed Horde AoE Mage",
    nextGuide = "34-37 Dustwallow Marsh AoE (Brackenwall & Mirefins)",
    minLevel = 32, maxLevel = 35,
    steps = {
        { target = "Drum Fel", notes = { "In Hammerfall, turn in |cSLG_OBJ_The Hammer May Fall|r to |cSLG_NPC_Drum Fel|r (+2,550 XP), then take |cSLG_OBJ_Call to Arms|r." }, waypoints = { { zone = "Arathi Highlands", x = 74.2, y = 33.9 } }, actions = { { type = "turnin", qid = 676, text = "Turn in The Hammer May Fall" }, { type = "accept", qid = 677, text = "Accept Call to Arms" } } },
        { mobMinLvl = 30, mobMaxLvl = 34, notes = { "|cSLG_WARN_AoE CAMP #7 — GO'SHEK FARM & ARATHI RAPTORS (L30-34 PURE MELEE!!):|r Horde's exclusive Go'Shek Farm (61.5, 55.0) & Highland Raptors (52.0, 62.0) have zero casters! Pull 5 |cSLG_MOB_Highland Striders/Thrashers|r or |cSLG_MOB_Go'Shek Farmhands|r, and sweep the Witherbark Trolls for |cSLG_OBJ_Call to Arms|r to Level 33!", "|cSLG_WARN_TALENT (L33):|r Finish |cSLG_NPC_Improved Cone of Cold 3/3|r MAXED!" }, waypoints = { { zone = "Arathi Highlands", x = 61.5, y = 55.0, radius = 45 }, { zone = "Arathi Highlands", x = 52.0, y = 62.0, radius = 45 }, { zone = "Arathi Highlands", x = 68.0, y = 68.0, radius = 45 } }, actions = { { type = "complete", qid = 677, idx = 1, text = "Witherbark Axe Thrower slain (10)" }, { type = "complete", qid = 677, idx = 2, text = "Witherbark Headhunter slain (10)" }, { type = "complete", qid = 677, idx = 3, text = "Witherbark Witch Doctor slain (8)" }, { type = "xp", level = 33, text = "AoE Arathi Farms & Raptors to Level 33!" } } },
        { target = "Drum Fel", notes = { "Hearth back to Hammerfall and turn in Call to Arms (+2,550 XP)!" }, waypoints = { { zone = "Arathi Highlands", x = 74.2, y = 33.9 } }, actions = { { type = "turnin", qid = 677, text = "Turn in Call to Arms" } } },
        { mobMinLvl = 30, mobMaxLvl = 32, notes = { "|cSLG_WARN_AoE CAMP #8 — DABYRIE'S FARMSTEAD (L30-32 PURE MELEE!):|r Pull 5 pure-melee |cSLG_MOB_Dabyrie Laborers/Militia|r (55.5, 40.5) straight to Level 34. Skip the |cSLG_MOB_Highland Fleshstalkers|r (L36-37): they are still above you at 34!", "|cSLG_WARN_TALENT (L34):|r Put 1/3 into |cSLG_NPC_Shatter|r (more Crit on frozen targets)!" }, waypoints = { { zone = "Arathi Highlands", x = 55.5, y = 40.5, radius = 45 }, { zone = "Arathi Highlands", x = 52.0, y = 62.0, radius = 45 } }, actions = { { type = "xp", level = 34, text = "Ding Level 34 in Arathi Highlands!" } } },
        { notes = { "DING LEVEL 34! Cast |cSLG_WARN_Teleport: Orgrimmar|r to train your L32-34 kit and launch into Dustwallow Mirefin Murlocs!" }, actions = { { type = "cast", spellId = 3567, dest = "Orgrimmar", text = "Cast Teleport: Orgrimmar" } } },
        { target = "Pephredo", notes = { "Train |cSLG_WARN_Cone of Cold (Rank 2)|r, |cSLG_WARN_Mage Armor|r, |cSLG_WARN_Conjure Food (Rank 4)|r, |cSLG_WARN_Flamestrike (Rank 3)|r, and |cSLG_WARN_Frostbolt (Rank 6)|r with |cSLG_NPC_Pephredo|r!", "|cSLG_WARN_TAILORING CHECK (L33):|r Blue |cSLG_LOOT_Robe of Power|r (L33 Chest) unlocks around Tailoring 155-160 on Forever!" }, waypoints = { { zone = "Orgrimmar", x = 38.4, y = 85.6 } }, actions = { { type = "train", spellId = 8492, text = "Train Cone of Cold (Rank 2)" }, { type = "train", spellId = 6117, text = "Train Mage Armor" }, { type = "train", spellId = 6129, text = "Train Conjure Food (Rank 4)" }, { type = "train", spellId = 8422, text = "Train Flamestrike (Rank 3)" }, { type = "train", spellId = 8407, text = "Train Frostbolt (Rank 6)" } } },
        { target = "Doras", notes = { "Fly from Orgrimmar to Crossroads, then run south to Camp Taurajo (gateway to Thousand Needles and Dustwallow Marsh)!" }, waypoints = { { zone = "Orgrimmar", x = 45.1, y = 63.9 } }, actions = { { type = "fly", dest = "Crossroads", text = "Fly to Crossroads" } } },
        { target = "Omusa Thunderhorn", notes = { "Unlock the Camp Taurajo flight path at |cSLG_NPC_Omusa Thunderhorn|r on your way south!" }, waypoints = { { zone = "The Barrens", x = 44.5, y = 59.2 } }, actions = { { type = "fp", node = "Camp Taurajo", text = "Get the Camp Taurajo flight path" } } },
        { target = "Innkeeper Byula", notes = { "Set your Hearthstone at |cSLG_NPC_Innkeeper Byula|r in Camp Taurajo (Brackenwall Village has no innkeeper — Camp Taurajo is a 45-second run west of Dustwallow Marsh!). First, a detour south to Shimmering Flats." }, waypoints = { { zone = "The Barrens", x = 45.6, y = 59.0 } }, actions = { { type = "home", location = "Camp Taurajo", text = "Set Hearthstone to Camp Taurajo" } } },
        { target = "Nyse", notes = { "Run south from Camp Taurajo, take the Great Lift into Thousand Needles -> Freewind Post and unlock the flight path at |cSLG_NPC_Nyse|r!" }, waypoints = { { zone = "Thousand Needles", x = 45.1, y = 49.1 } }, actions = { { type = "fp", node = "Freewind Post", text = "Get the Freewind Post flight path" } } },
        { target = "Fizzle Brassbolts", notes = { "Run east onto the Shimmering Flats Raceway and grab all 4 Raceway quests in one sweep! Talk to |cSLG_NPC_Fizzle Brassbolts|r & |cSLG_NPC_Wizzle Brassbolts|r." }, waypoints = { { zone = "Thousand Needles", x = 78.1, y = 77.1 } }, actions = { { type = "accept", qid = 1104, text = "Accept Salt Flat Venom" }, { type = "accept", qid = 1105, text = "Accept Hardened Shells" } } },
        { target = "Kravel Koalbeard", notes = { "Right beside them, accept Rocket Car Parts from |cSLG_NPC_Kravel Koalbeard|r (+2,500 XP!)." }, waypoints = { { zone = "Thousand Needles", x = 77.8, y = 77.3 } }, actions = { { type = "accept", qid = 1110, text = "Accept Rocket Car Parts" } } },
        { target = "Trackmaster Zherin", notes = { "Walk east to |cSLG_NPC_Trackmaster Zherin|r for A Bump in the Road (+2,650 XP!)." }, waypoints = { { zone = "Thousand Needles", x = 81.6, y = 78.0 } }, actions = { { type = "accept", qid = 1175, text = "Accept A Bump in the Road" } } },
        { mobMinLvl = 30, mobMaxLvl = 32, notes = { "|cSLG_WARN_AoE CAMP #9 — SHIMMERING FLATS (L30-32 PURE MELEE, FLAT OPEN DESERT!!):|r At 34 these are 2-4 levels below you. Zero trees, zero casters — shred 5-packs of |cSLG_MOB_Scorpid Reavers|r, |cSLG_MOB_Sparkleshell Tortoises|r & |cSLG_MOB_Saltstone Basilisks|r (Nova BEFORE Basilisks stun!) with Blizzard + Cone of Cold and click 30 Rocket Car Parts!" }, waypoints = { { zone = "Thousand Needles", x = 71.5, y = 74.7, radius = 50 }, { zone = "Thousand Needles", x = 74.7, y = 56.4, radius = 50 }, { zone = "Thousand Needles", x = 77.8, y = 87.8, radius = 50 } }, actions = { { type = "complete", qid = 1104, idx = 1, text = "Salty Scorpid Venom (6)" }, { type = "complete", qid = 1105, idx = 1, text = "Hardened Tortoise Shell (9)" }, { type = "complete", qid = 1110, idx = 1, text = "Rocket Car Parts (30)" }, { type = "complete", qid = 1175, idx = 1, text = "Saltstone Snapper slain (10)" }, { type = "complete", qid = 1175, idx = 2, text = "Saltstone Gazer slain (10)" }, { type = "complete", qid = 1175, idx = 3, text = "Saltstone Crystalhide slain (6)" } } },
        { target = "Fizzle Brassbolts", notes = { "Turn in Salt Flat Venom (+1,850 XP) and Hardened Shells (+2,450 XP) at the Raceway!" }, waypoints = { { zone = "Thousand Needles", x = 78.1, y = 77.1 } }, actions = { { type = "turnin", qid = 1104, text = "Turn in Salt Flat Venom" }, { type = "turnin", qid = 1105, text = "Turn in Hardened Shells" } } },
        { target = "Kravel Koalbeard", notes = { "Turn in Rocket Car Parts (+2,500 XP) to |cSLG_NPC_Kravel Koalbeard|r!" }, waypoints = { { zone = "Thousand Needles", x = 77.8, y = 77.3 } }, actions = { { type = "turnin", qid = 1110, text = "Turn in Rocket Car Parts" } } },
        { target = "Trackmaster Zherin", notes = { "Turn in A Bump in the Road (+2,650 XP) to |cSLG_NPC_Trackmaster Zherin|r!" }, waypoints = { { zone = "Thousand Needles", x = 81.6, y = 78.0 } }, actions = { { type = "turnin", qid = 1175, text = "Turn in A Bump in the Road" } } },
        { notes = { "Hearth to Camp Taurajo, ready for Dustwallow Marsh. MAX-SPEED HORDE 24-34 COMPLETE!" }, actions = { { type = "hs", dest = "Camp Taurajo", text = "Hearth to Camp Taurajo" } } },
    },
})

-- ============================================================================
-- OPTIONAL CHAPTER: OPT 30-34 Horde Forever BiS Gear (Nether-lace & Helcular)
-- ============================================================================
SLG:RegisterGuide({
    name = "OPT 30-34 Horde BiS Gear (Nether-lace & Hillsbrad)",
    pack = "leveling",
    faction = "Horde",
    classMask = 128,
    group = "Sharpie's Forever AoE Mage",
    subgroup = "Optional Chapters (Horde BiS & Solos)",
    optional = true,
    minLevel = 26, maxLevel = 34,
    steps = {
        { target = "Deino", notes = { "|cSLG_WARN_OPTIONAL MAGE CLASS GEAR — NETHER-LACE ROBE/TUNIC (L26+):|r In Orgrimmar (Valley of Spirits), accept Waters of Xavian from |cSLG_NPC_Deino|r!" }, waypoints = { { zone = "Orgrimmar", x = 38.5, y = 86.1 } }, actions = { { type = "accept", qid = 1944, text = "Accept Waters of Xavian" } } },
        { notes = { "In eastern Ashenvale (Xavian, 76.0, 41.0), fill the phial at the waterfall and slay Laughing Sisters for 12 Hair!" }, waypoints = { { zone = "Ashenvale", x = 76.0, y = 41.0, radius = 35 } }, actions = { { type = "complete", qid = 1944, idx = 1, text = "Xavian Water Sample (1)" } } },
        { target = "Deino", notes = { "Return to |cSLG_NPC_Deino|r in Orgrimmar, then accept Laughing Sisters (1945). You turn that one in at the Crossroads." }, waypoints = { { zone = "Orgrimmar", x = 38.5, y = 86.1 } }, actions = { { type = "turnin", qid = 1944, text = "Turn in Waters of Xavian" }, { type = "accept", qid = 1945, text = "Accept Laughing Sisters" } } },
        { notes = { "Collect 12 Laughing Sister's Hair in eastern Ashenvale (76.0, 41.0)." }, waypoints = { { zone = "Ashenvale", x = 76.0, y = 41.0, radius = 35 } }, actions = { { type = "complete", qid = 1945, idx = 1, text = "Laughing Sister's Hair (12)" } } },
        { target = "Kil'hala", notes = { "At the Crossroads in The Barrens, turn in to |cSLG_NPC_Kil'hala|r for Nether-lace Garment (+10 Int, +10 Spi Robe)!" }, waypoints = { { zone = "The Barrens", x = 52.2, y = 31.7 } }, actions = { { type = "turnin", qid = 1945, text = "Turn in Laughing Sisters" }, { type = "accept", qid = 1946, text = "Accept Nether-lace Garment" }, { type = "turnin", qid = 1946, text = "Turn in Nether-lace Garment" } } },
        { target = "Novice Thaivand", notes = { "|cSLG_WARN_OPTIONAL XP BONUS — HELCULAR'S REVENGE (5,950 XP!):|r In Tarren Mill, talk to |cSLG_NPC_Novice Thaivand|r (63.9, 19.7) — stacks right inside Hillsbrad Yeti Cave!" }, waypoints = { { zone = "Hillsbrad Foothills", x = 63.9, y = 19.7 } }, actions = { { type = "accept", qid = 552, text = "Accept Helcular's Revenge" } } },
        { notes = { "Loot |cSLG_LOOT_Helcular's Rod|r off Hillsbrad Yetis (44.7, 30.7)!" }, waypoints = { { zone = "Hillsbrad Foothills", x = 44.7, y = 30.7, radius = 40 } }, actions = { { type = "complete", qid = 552, idx = 1, text = "Helcular's Rod (1)" } } },
        { target = "Novice Thaivand", notes = { "Turn in to |cSLG_NPC_Novice Thaivand|r and charge the rod at the 3 Flames in Alterac Mountains (553)!" }, waypoints = { { zone = "Hillsbrad Foothills", x = 63.9, y = 19.7 } }, actions = { { type = "turnin", qid = 552, text = "Turn in Helcular's Revenge" }, { type = "accept", qid = 553, text = "Accept Helcular's Revenge" } } },
        { notes = { "Charge Helcular's Rod at the Flame of Azel (43.9, 28.0), Flame of Veraz (43.9, 26.6), and Flame of Uzel (37.5, 66.3 in Yeti Cave), then touch Helcular's Grave north of Southshore (53.6, 52.8 — Blink past guards!)." }, waypoints = { { zone = "Hillsbrad Foothills", x = 43.9, y = 28.0, radius = 25 }, { zone = "Hillsbrad Foothills", x = 53.6, y = 52.8 } }, actions = { { type = "complete", qid = 553, idx = 1, text = "Flame of Azel charged (1)" }, { type = "complete", qid = 553, idx = 2, text = "Flame of Veraz charged (1)" }, { type = "complete", qid = 553, idx = 3, text = "Flame of Uzel charged (1)" }, { type = "turnin", qid = 553, text = "Turn in Helcular's Revenge" } } },
    },
})

end)
