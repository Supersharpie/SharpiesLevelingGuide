-- ============================================================================
-- Sharpie's Leveling Guide — Completionist_Horde_Dungeons.lua
-- WoW Forever Completionist Pack (Horde) — Level-Tiered Spatial TSP Loops
-- Copyright (c) 2026 SuperSharpie. All Rights Reserved.
-- ============================================================================

local _, SLG = ...
SLG:RegisterDeferredPack("Horde", function()

SLG:RegisterCompletionistZone({
  id = "comp_h_z_ragefire_chasm", name = "Ragefire Chasm", faction = "Horde",
  subgroup = "Classic Dungeons", category = "dungeon", zone = "Ragefire Chasm",
  minLevel = 15, maxLevel = 16,
  quests = {
    {5761,"Slaying the Beast",16,1,{"Neeru Fireblade","Orgrimmar",49.5,50.6},{"Neeru Fireblade","Orgrimmar",49.5,50.6},nil,"Enter Ragefire Chasm and slay Taragaman the Hungerer, then bring his heart back to Neeru Fireblade in Orgrimmar.",{rl=10,rm=8589934770,tg="ELITE",oc=1}},
    {5728,"Hidden Enemies",16,2,{"Thrall","Orgrimmar",31.7,37.8},{"Thrall","Orgrimmar",31.7,37.8},nil,"Kill Bazzalan and Jergosh the Invoker before returning to Thrall in Orgrimmar.",{rl=10,rm=8589934770,pq=5727,pz="Hidden Enemies (Orgrimmar)",tg="ELITE",oc=2}},
    {5723,"Testing an Enemy's Strength",15,3,{"Rahauro","Thunder Bluff",70.1,29.5},{"Rahauro","Thunder Bluff",70.1,29.5},nil,"Search Orgrimmar for Ragefire Chasm, then kill 8 Ragefire Troggs and 8 Ragefire Shaman before returning to Rahauro in Thunder B...",{rl=9,rm=8589934770,tg="ELITE",oc=2}},
    {5722,"Searching for the Lost Satchel",16,3,{"Rahauro","Thunder Bluff",70.1,29.5},{"Maur Grimtotem",nil,0,0},nil,"Search Ragefire Chasm for Maur Grimtotem's corpse and search it for any items of interest.",{rl=10,rm=8589934770}},
    {5724,"Returning the Lost Satchel",16,4,{"Maur Grimtotem",nil,0,0},{"Rahauro","Thunder Bluff",70.1,29.5},nil,"Take the Grimtotem Satchel to Rahauro in Thunder Bluff.",{rl=10,rm=8589934770,si=14381}},
    {5725,"The Power to Destroy...",16,5,{"Varimathras","Undercity",56.2,92.2},{"Varimathras","Undercity",56.2,92.2},nil,"Bring the books Spells of Shadow and Incantations from the Nether to Varimathras in Undercity.",{rl=10,rm=8589934770,tg="ELITE",oc=2}},
  },
})

SLG:RegisterCompletionistZone({
  id = "comp_h_z_wailing_caverns", name = "Wailing Caverns", faction = "Horde",
  subgroup = "Classic Dungeons", category = "dungeon", zone = "Wailing Caverns",
  minLevel = 16, maxLevel = 22,
  quests = {
    {1487,"Deviate Eradication",21,1,{"Ebru","The Barrens",46.0,35.7},{"Ebru","The Barrens",46.0,35.7},nil,"Ebru in the Wailing Caverns wants you to kill 7 Deviate Ravagers, 7 Deviate Vipers, 7 Deviate Shamblers and 7 Deviate Dreadfangs.",{rl=15,tg="ELITE",oc=4}},
    {959,"Trouble at the Docks",18,1,{"Crane Operator Bigglefuzz","The Barrens",63.1,37.6},{"Crane Operator Bigglefuzz","The Barrens",63.1,37.6},{{"The Barrens",46.8,34.7}},"Crane Operator Bigglefuzz in Ratchet wants you to retrieve the bottle of 99-Year-Old Port from Mad Magglish who is hiding in th...",{rl=14,tg="ELITE",oc=1}},
    {1486,"Deviate Hides",17,1,{"Nalpak","The Barrens",46.0,35.7},{"Nalpak","The Barrens",46.0,35.7},{{"The Barrens",47.5,34.1}},"Nalpak in the Wailing Caverns wants 20 Deviate Hides.",{rl=13,tg="ELITE",oc=1}},
    {1491,"Smart Drinks",18,1,{"Mebok Mizzyrix","The Barrens",62.4,37.6},{"Mebok Mizzyrix","The Barrens",62.4,37.6},{{"The Barrens",47.6,33.0}},"Bring 6 portions of Wailing Essence to Mebok Mizzyrix in Ratchet.",{rl=13,pq=865,pz="Raptor Horns (The Barrens)",tg="ELITE",oc=1}},
    {1489,"Hamuul Runetotem",16,1,{"Tonga Runetotem","The Barrens",52.3,31.9},{"Arch Druid Hamuul Runetotem","Thunder Bluff",78.6,28.6},nil,"Speak with Hamuul Runetotem.",{rl=12,rm=8589934770,pq=880,pz="Altered Beings (The Barrens)"}},
    {1490,"Nara Wildmane",16,2,{"Arch Druid Hamuul Runetotem","Thunder Bluff",78.6,28.6},{"Nara Wildmane","Thunder Bluff",75.7,31.6},nil,"Speak with Nara Wildmane.",{rl=12,rm=8589934770}},
    {914,"Leaders of the Fang",22,3,{"Nara Wildmane","Thunder Bluff",75.7,31.6},{"Nara Wildmane","Thunder Bluff",75.7,31.6},nil,"Bring the Gems of Cobrahn, Anacondra, Pythas and Serpentis to Nara Wildmane in Thunder Bluff.",{rl=16,rm=8589934770,tg="ELITE",oc=4}},
    {962,"Serpentbloom",18,4,{"Apothecary Zamah","Thunder Bluff",22.8,20.9},{"Apothecary Zamah","Thunder Bluff",22.8,20.9},{{"The Barrens",47.6,33.9}},"Apothecary Zamah in Thunder Bluff wants you to collect 10 Serpentbloom.",{rl=14,rm=8589934770,oc=1}},
    {6981,"The Glowing Shard",26,5,{"Glowing Shard",nil,0,0,"item"},{"Falla Sagewind","The Barrens",48.2,32.8},{{"The Barrens",63.0,37.2}},"Travel to Ratchet to find someone that can tell you more about the glowing shard.; Then, deliver the shard as you are directed.",{rl=20,tg="ITEM DROP",si=10441,oc=1}},
  },
})

SLG:RegisterCompletionistZone({
  id = "comp_h_z_shadowfang_keep", name = "Shadowfang Keep", faction = "Horde",
  subgroup = "Classic Dungeons", category = "dungeon", zone = "Shadowfang Keep",
  minLevel = 25, maxLevel = 27,
  quests = {
    {1014,"Arugal Must Die",27,1,{"Dalar Dawnweaver","Silverpine Forest",44.2,39.8},{"Dalar Dawnweaver","Silverpine Forest",44.2,39.8},nil,"Kill Arugal and bring his head to Dalar Dawnweaver at the Sepulcher.",{rl=21,rm=8589934770,tg="ELITE",oc=1}},
    {1098,"Deathstalkers in Shadowfang",25,1,{"High Executor Hadrec","Silverpine Forest",43.4,40.9},{"Deathstalker Vincent",nil,0,0},nil,"Find the Deathstalker Adamant and Deathstalker Vincent.",{rl=19,rm=8589934770}},
    {1013,"The Book of Ur",26,2,{"Keeper Bel'dugur","Undercity",53.7,54.5},{"Keeper Bel'dugur","Undercity",53.7,54.5},nil,"Bring the Book of Ur to Keeper Bel'dugur at the Apothecarium in the Undercity.",{rl=20,rm=8589934770,oc=1}},
  },
})

SLG:RegisterCompletionistZone({
  id = "comp_h_z_blackfathom_deeps", name = "Blackfathom Deeps", faction = "Horde",
  subgroup = "Classic Dungeons", category = "dungeon", zone = "Blackfathom Deeps",
  minLevel = 22, maxLevel = 30,
  quests = {
    {6561,"Blackfathom Villainy",27,1,{"Argent Guard Thaelrid",nil,0,0},{"Bashana Runetotem","Thunder Bluff",71.1,34.2},nil,"Bring the head of Twilight Lord Kelris to Bashana Runetotem in Thunder Bluff.",{rl=21,rm=8589934770,tg="ELITE",oc=1}},
    {1198,"In Search of Thaelrid",24,2,{"Dawnwatcher Shaedlass","Darnassus",55.4,25.0},{"Argent Guard Thaelrid",nil,0,0},nil,"Seek out Argent Guard Thaelrid in Blackfathom Deeps.",{rl=18}},
    {6562,"Trouble in the Deeps",22,3,{"Tsunaman","Stonetalon Mountains",47.4,64.2},{"Je'neu Sancrea","Ashenvale",11.6,34.3},nil,"Speak to Je'neu Sancrea in Ashenvale.",{rl=17,rm=8589934770,ex={6563}}},
    {6921,"Amongst the Ruins",27,4,{"Je'neu Sancrea","Ashenvale",11.6,34.3},{"Je'neu Sancrea","Ashenvale",11.6,34.3},nil,"Bring the Fathom Core to Je'neu Sancrea at Zoram'gar Outpost, Ashenvale.",{rl=21,rm=8589934770,oc=1}},
    {6563,"The Essence of Aku'Mai",22,4,{"Je'neu Sancrea","Ashenvale",11.6,34.3},{"Je'neu Sancrea","Ashenvale",11.6,34.3},{{"Darkshore",32.0,92.8}},"Bring 20 Sapphires of Aku'Mai to Je'neu Sancrea in Ashenvale.",{rl=17,rm=8589934770,oc=1}},
    {6564,"Allegiance to the Old Gods",22,5,{"Damp Note","Ashenvale",13.6,12.1,"item"},{"Je'neu Sancrea","Ashenvale",11.6,34.3},nil,"Bring the Damp Note to Je'neu Sancrea in Ashenvale.",{rl=17,rm=8589934770,tg="ITEM DROP",si=16790}},
    {6565,"Allegiance to the Old Gods",26,6,{"Je'neu Sancrea","Ashenvale",11.6,34.3},{"Je'neu Sancrea","Ashenvale",11.6,34.3},nil,"Kill Lorgus Jett in Blackfathom Deeps and then return to Je'neu Sancrea in Ashenvale.",{rl=20,rm=8589934770,tg="ELITE",oc=1}},
    {6922,"Baron Aquanis",30,7,{"Strange Water Globe",nil,0,0,"item"},{"Je'neu Sancrea","Ashenvale",11.6,34.3},nil,"Bring the Strange Water Globe to Je'neu Sancrea at Zoram'gar Outpost, Ashenvale.",{rl=24,rm=8589934770,tg="ITEM DROP",si=16782}},
  },
})

SLG:RegisterCompletionistZone({
  id = "comp_h_z_gnomeregan", name = "Gnomeregan", faction = "Horde",
  subgroup = "Classic Dungeons", category = "dungeon", zone = "Gnomeregan",
  minLevel = 30, maxLevel = 35,
  quests = {
    {2945,"Grime-Encrusted Ring",34,1,{"Grime-Encrusted Ring",nil,0,0,"item"},{"The Sparklematic 5200",nil,0,0,"obj"},nil,"Figure out a way to remove the grime from the Grime-Encrusted Ring.",{rl=28,tg="ITEM DROP",si=9326}},
    {2904,"A Fine Mess",30,2,{"Kernobee",nil,0,0},{"Scooty","Stranglethorn Vale",27.6,77.5},nil,"Escort Kernobee to the Clockwerk Run exit and then report to Scooty in Booty Bay.",{rl=24,oc=1}},
    {4602,"The Sparklematic 5200!",30,2,{"The Sparklematic 5200",nil,0,0,"obj"},{"The Sparklematic 5200",nil,0,0,"obj"},{{"Dun Morogh",20.9,36.0},{"Dun Morogh",18.1,39.2}},"Insert a Grime-Encrusted Item into the Sparklematic 5200, and be sure to have three silver coins to start the machine.",{rl=25,ex={2951,4601},tg="ELITE",oc=1}},
    {4601,"The Sparklematic 5200!",30,2,{"The Sparklematic 5200",nil,0,0,"obj"},{"The Sparklematic 5200",nil,0,0,"obj"},{{"Dun Morogh",18.1,39.2},{"Dun Morogh",20.9,36.0}},"Insert a Grime-Encrusted Item into the Sparklematic 5200, and be sure to have three silver coins to start the machine.",{rl=25,ex={2951,4602},tg="ELITE",oc=1}},
    {2951,"The Sparklematic 5200!",30,2,{"The Sparklematic 5200",nil,0,0,"obj"},{"The Sparklematic 5200",nil,0,0,"obj"},{{"Dun Morogh",20.9,36.0},{"Dun Morogh",18.1,39.2}},"Insert a Grime-Encrusted Item into the Sparklematic 5200, and be sure to have three silver coins to start the machine.",{rl=25,ex={4601,4602},tg="ELITE",oc=1}},
    {2949,"Return of the Ring",34,2,{"The Sparklematic 5200",nil,0,0,"obj"},{"Nogg","Orgrimmar",76.0,25.4},nil,"You may either keep the ring, or you may find the person responsible for the imprint and engravings on the inside of the band.",{rl=28,rm=8589934770,si=9362}},
    {2841,"Rig Wars",35,3,{"Nogg","Orgrimmar",76.0,25.4},{"Nogg","Orgrimmar",76.0,25.4},nil,"Retrieve the Rig Blueprints and Thermaplugg's Safe Combination from Gnomeregan and bring them to Nogg in Orgrimmar.",{rl=29,rm=8589934770,tg="ELITE",oc=2}},
    {2842,"Chief Engineer Scooty",35,3,{"Sovik","Orgrimmar",75.5,25.4},{"Scooty","Stranglethorn Vale",27.6,77.5},nil,"Speak with Scooty in Booty Bay.",{rl=29,rm=8589934770}},
    {2843,"Gnomer-gooooone!",35,4,{"Scooty","Stranglethorn Vale",27.6,77.5},{"Scooty","Stranglethorn Vale",27.6,77.5},{{"Stranglethorn Vale",27.6,77.5}},"Wait for Scooty to calibrate the Goblin Transponder.",{rl=29,rm=8589934770,oc=1}},
    {2952,"The Sparklematic 5200!",30,5,{"The Sparklematic 5200",nil,0,0,"obj"},{"The Sparklematic 5200",nil,0,0,"obj"},nil,nil,{rl=25,ex={4605,4606}}},
    {4605,"The Sparklematic 5200!",30,5,{"The Sparklematic 5200",nil,0,0,"obj"},{"The Sparklematic 5200",nil,0,0,"obj"},nil,nil,{rl=25,ex={2952,4606}}},
    {4606,"The Sparklematic 5200!",30,5,{"The Sparklematic 5200",nil,0,0,"obj"},{"The Sparklematic 5200",nil,0,0,"obj"},nil,nil,{rl=25,ex={2952,4605}}},
  },
})

SLG:RegisterCompletionistZone({
  id = "comp_h_z_razorfen_kraul", name = "Razorfen Kraul", faction = "Horde",
  subgroup = "Classic Dungeons", category = "dungeon", zone = "Razorfen Kraul",
  minLevel = 26, maxLevel = 34,
  quests = {
    {1144,"Willix the Importer",30,1,{"Willix the Importer",nil,0,0},{"Willix the Importer",nil,0,0},nil,"Escort Willix the Importer out of Razorfen Kraul.",{rl=24,oc=1}},
    {1221,"Blueleaf Tubers",26,2,{"Mebok Mizzyrix","The Barrens",62.4,37.6},{"Mebok Mizzyrix","The Barrens",62.4,37.6},{{"The Barrens",62.3,37.6}},"Grab a Crate with Holes.; Grab a Snufflenose Command Stick.; Grab and read the Snufflenose Owner's Manual.; In Razorfen Kraul, ...",{rl=20,si=6684,oc=4}},
    {1109,"Going, Going, Guano!",33,3,{"Master Apothecary Faranell","Undercity",48.8,69.3},{"Master Apothecary Faranell","Undercity",48.8,69.3},nil,"Bring 1 pile of Kraul Guano to Master Apothecary Faranell in the Undercity.",{rl=30,rm=8589934770,tg="ELITE",oc=1}},
    {1102,"A Vengeful Fate",34,4,{"Auld Stonespire","Thunder Bluff",36.0,59.9},{"Auld Stonespire","Thunder Bluff",36.0,59.9},nil,"Bring Razorflank's Heart to Auld Stonespire in Thunder Bluff.",{rl=29,rm=8589934770,tg="ELITE",oc=1}},
  },
})

SLG:RegisterCompletionistZone({
  id = "comp_h_z_scarlet_monastery", name = "Scarlet Monastery", faction = "Horde",
  subgroup = "Classic Dungeons", category = "dungeon", zone = "Scarlet Monastery",
  minLevel = 33, maxLevel = 42,
  quests = {
    {1051,"Vorrel's Revenge",33,1,{"Vorrel Sengutz",nil,0,0},{"Monika Sengutz","Hillsbrad Foothills",62.7,18.9},{{"Alterac Mountains",32.3,32.8}},"Return Vorrel Sengutz's wedding ring to Monika Sengutz in Tarren Mill.",{rl=27,rm=8589934770,tg="ELITE",oc=1}},
    {1160,"Test of Lore",36,2,{"Parqual Fintallas","Undercity",57.8,65.4},{"Parqual Fintallas","Undercity",57.8,65.4},nil,"Find The Beginnings of the Undead Threat, and return it to Parqual Fintallas in Undercity.",{rl=30,rm=8589934770,pq=1159,pz="Test of Lore (Thousand Needles)",oc=1}},
    {1113,"Hearts of Zeal",33,2,{"Master Apothecary Faranell","Undercity",48.8,69.3},{"Master Apothecary Faranell","Undercity",48.8,69.3},{{"Tirisfal Glades",82.9,33.5}},"Master Apothecary Faranell in the Undercity wants 20 Hearts of Zeal.",{rl=30,rm=8589934770,pq=1109,pz="Going, Going, Guano! (Razorfen Kraul)",tg="ELITE",oc=1}},
    {1048,"Into The Scarlet Monastery",42,3,{"Varimathras","Undercity",56.2,92.2},{"Varimathras","Undercity",56.2,92.2},nil,"Kill High Inquisitor Whitemane, Scarlet Commander Mograine, Herod, the Scarlet Champion and Houndmaster Loksey and then report ...",{rl=36,rm=8589934770,tg="ELITE",oc=4}},
    {1049,"Compendium of the Fallen",38,4,{"Sage Truthseeker","Thunder Bluff",34.4,46.9},{"Sage Truthseeker","Thunder Bluff",34.4,46.9},nil,"Retrieve the Compendium of the Fallen from the Monastery in Tirisfal Glades and return to Sage Truthseeker in Thunder Bluff.",{rl=32,rm=8589934754,oc=1}},
  },
})

SLG:RegisterCompletionistZone({
  id = "comp_h_z_razorfen_downs", name = "Razorfen Downs", faction = "Horde",
  subgroup = "Classic Dungeons", category = "dungeon", zone = "Razorfen Downs",
  minLevel = 35, maxLevel = 45,
  quests = {
    {3523,"Scourge of the Downs",37,1,{"Belnistrasz",nil,0,0},{"Belnistrasz",nil,0,0},nil,"If you agree to aid Belnistrasz, speak with him again and hand the Oathstone he gave you back to him.",{rl=32,si=10682}},
    {3525,"Extinguishing the Idol",37,2,{"Belnistrasz",nil,0,0},{"Belnistrasz's Brazier",nil,0,0,"obj"},{{"The Barrens",50.9,92.9}},"Escort Belnistrasz to the Quilboar's idol in Razorfen Downs.; Protect Belnistrasz while he performs the ritual to shut down the...",{rl=32,oc=1}},
    {6522,"An Unholy Alliance",36,2,{"Small Scroll",nil,0,0,"item"},{"Varimathras","Undercity",56.2,92.2},nil,"Take the Small Scroll to Varimathras in the Undercity.",{rl=30,rm=8589934770,tg="ITEM DROP",si=17008}},
    {6521,"An Unholy Alliance",36,3,{"Varimathras","Undercity",56.2,92.2},{"Varimathras","Undercity",56.2,92.2},{{"The Barrens",48.2,92.6}},"Bring Ambassador Malcin's Head to Varimathras in the Undercity.",{rl=30,rm=8589934770,tg="ELITE",oc=1}},
    {6626,"A Host of Evil",35,4,{"Myriam Moonsinger","The Barrens",49.0,94.9},{"Myriam Moonsinger","The Barrens",49.0,94.9},{{"The Barrens",48.6,95.6},{"The Barrens",47.9,90.7}},"Kill 8 Razorfen Battleguard, 8 Razorfen Thornweavers, and 8 Death's Head Cultists and return to Myriam Moonsinger near the entr...",{rl=29,tg="ELITE",oc=3}},
    {97196,"The Coldbringer's Eye",41,5,{"Sutara Plainstalker","Mulgore",34.6,23.0},{"Sutara Plainstalker","Mulgore",34.6,23.0},nil,"Recover The Coldbringer's Eye from Razorfen Downs.",{rl=35,rm=8589934770,oc=1}},
    {3341,"Bring the End",42,6,{"Andrew Brownell","Undercity",74.0,33.3},{"Andrew Brownell","Undercity",74.0,33.3},nil,"Andrew Brownell wants you to kill Amnennar the Coldbringer and return his skull.",{rl=37,rm=8589934770,tg="ELITE",oc=1}},
    {93604,"Agamaggan's Blood",45,7,{"Kog'thug the Brave","Shen'dralas",72.7,31.2},{"Kog'thug the Brave","Shen'dralas",72.7,31.2},{{"The Barrens",48.9,93.4}},"Venture to Razorfen Downs and acquire Virulent Blood of Agamaggan, then return it to Kog'thug the Brave at Bristleback Retreat ...",{rl=39,pq=93601,pz="Passing the Blame (Shen'dralas)",tg="ELITE",oc=1}},
  },
})

SLG:RegisterCompletionistZone({
  id = "comp_h_z_uldaman", name = "Uldaman", faction = "Horde",
  subgroup = "Classic Dungeons", category = "dungeon", zone = "Uldaman",
  minLevel = 36, maxLevel = 47,
  quests = {
    {2418,"Power Stones",36,1,{"Rigglefuzz","Badlands",42.4,52.9},{"Rigglefuzz","Badlands",42.4,52.9},{{"Badlands",50.2,33.4},{"Badlands",48.0,12.4}},"Bring 8 Dentrium Power Stones and 8 An'Alleum Power Stones to Rigglefuzz in the Badlands.",{rl=30,tg="ELITE",oc=2}},
    {709,"Solution to Doom",40,2,{"Theldurin the Lost","Badlands",51.2,76.8},{"Theldurin the Lost","Badlands",51.2,76.8},{{"Badlands",39.3,18.8}},"Bring the Tablet of Ryun'eh to Theldurin the Lost.",{rl=34,oc=1}},
    {2202,"Uldaman Reagent Run",42,3,{"Jarkal Mossmeld","Badlands",2.4,46.1},{"Jarkal Mossmeld","Badlands",2.4,46.1},{{"Loch Modan",37.0,90.0}},"Bring 12 Magenta Fungus Caps to Jarkal Mossmeld in Kargath.",{rl=36,rm=8589934770,pq=2258,pz="Badlands Reagent Run (Badlands)",oc=1}},
    {2283,"Necklace Recovery",41,4,{"Dran Droffers","Orgrimmar",59.5,36.6},{"Dran Droffers","Orgrimmar",59.5,36.6},{{"Badlands",35.4,23.1},{"Badlands",48.0,12.4},{"Badlands",50.2,33.4}},"Look for a valuable necklace within the Uldaman dig site and bring it back to Dran Droffers in Orgrimmar. The necklace may be d...",{rl=37,rm=8589934770,tg="ELITE",oc=1}},
    {2284,"Necklace Recovery, Take 2",41,5,{"Dran Droffers","Orgrimmar",59.5,36.6},{"Remains of a Paladin",nil,0,0},nil,"Find a clue as to the gems' whereabouts in the depths of Uldaman.",{rl=37,rm=8589934770}},
    {2278,"The Platinum Discs",47,6,{"The Discs of Norgannon",nil,0,0,"obj"},{"The Discs of Norgannon",nil,0,0,"obj"},nil,"Speak with stone watcher and learn what ancient lore it keeps. Once you have learned what lore it has to offer, activate the Di...",{rl=41,oc=1}},
    {2318,"Translating the Journal",42,6,{"Remains of a Paladin",nil,0,0},{"Jarkal Mossmeld","Badlands",2.4,46.1},nil,"Find someone who can translate the paladin's journal. The closest location that might have someone is Kargath, in the Badlands.",{rl=37,rm=8589934770,si=7886}},
    {2338,"Translating the Journal",42,7,{"Jarkal Mossmeld","Badlands",2.4,46.1},{"Jarkal Mossmeld","Badlands",2.4,46.1},nil,"Let Jarkal borrow the necklace. In exchange, he will translate the journal for you.",{rl=37,rm=8589934770,si=7886}},
    {2339,"Find the Gems and Power Source",44,8,{"Jarkal Mossmeld","Badlands",2.4,46.1},{"Jarkal Mossmeld","Badlands",2.4,46.1},nil,"Recover all three gems and a power source for the necklace from Uldaman, and then bring them to Jarkal Mossmeld in Kargath. Jar...",{rl=38,rm=8589934770,tg="ELITE",si=7668,oc=4}},
    {2340,"Deliver the Gems",44,9,{"Jarkal Mossmeld","Badlands",2.4,46.1},{"Dran Droffers","Orgrimmar",59.5,36.6},nil,"Deliver the Necklace and Gem Salvage to Dran Droffers in Orgrimmar.",{rl=38,rm=8589934770,si=7887}},
    {2341,"Necklace Recovery, Take 3",44,10,{"Dran Droffers","Orgrimmar",59.5,36.6},{"Jarkal Mossmeld","Badlands",2.4,46.1},nil,"Visit Jarkal Mossmeld in Kargath to see if he was successful.",{rl=40,rm=8589934770}},
    {2280,"The Platinum Discs",47,11,{"The Discs of Norgannon",nil,0,0,"obj"},{"Sage Truthseeker","Thunder Bluff",34.4,46.9},nil,"Take the miniature version of the Discs of Norgannon to the one of the sages in Thunder Bluff.",{rl=41,rm=8589934770,si=6064}},
    {2342,"Reclaimed Treasures",43,12,{"Patrick Garrett","Undercity",62.3,48.6},{"Patrick Garrett","Undercity",62.3,48.6},{{"Badlands",34.2,18.6}},"Get Patrick Garrett's family treasure from their family chest in the South Common Hall of Uldaman, and bring it to him in the U...",{rl=37,rm=8589934770,oc=1}},
  },
})

SLG:RegisterCompletionistZone({
  id = "comp_h_z_zul_farrak", name = "Zul'Farrak", faction = "Horde",
  subgroup = "Classic Dungeons", category = "dungeon", zone = "Zul'Farrak",
  minLevel = 45, maxLevel = 47,
  quests = {
    {2864,"Tran'rek",45,1,{"Krazek","Stranglethorn Vale",26.9,77.2},{"Tran'rek","Tanaris",51.6,26.8},nil,"Speak with Tran'rek in Gadgetzan.",{rl=40,ex={2865}}},
    {3042,"Troll Temper",45,2,{"Trenton Lighthammer","Tanaris",51.4,28.8},{"Trenton Lighthammer","Tanaris",51.4,28.8},nil,"Bring 20 Vials of Troll Temper to Trenton Lighthammer in Gadgetzan.",{rl=40,tg="ELITE",oc=1}},
    {2768,"Divino-matic Rod",47,2,{"Chief Engineer Bilgewhizzle","Tanaris",52.5,28.5},{"Chief Engineer Bilgewhizzle","Tanaris",52.5,28.5},nil,"Bring the Divino-matic Rod to Chief Engineer Bilgewhizzle in Gadgetzan.",{rl=41,tg="ELITE",oc=1}},
    {2865,"Scarab Shells",45,2,{"Tran'rek","Tanaris",51.6,26.8},{"Tran'rek","Tanaris",51.6,26.8},nil,"Bring 5 Uncracked Scarab Shells to Tran'rek in Gadgetzan.",{rl=40,oc=1}},
    {3527,"The Prophecy of Mosh'aru",47,3,{"Yeh'kinya","Tanaris",67.0,22.4},{"Yeh'kinya","Tanaris",67.0,22.4},nil,"Bring the First and Second Mosh'aru Tablets to Yeh'kinya in Tanaris.",{rl=41,pq=3520,pz="Screecher Spirits (Tanaris)",tg="ELITE",oc=2}},
    {2861,"Tabetha's Task",46,4,{"Anastasia Hartwell","Undercity",85.1,10.0},{"Tabetha","Dustwallow Marsh",46.1,57.1},nil,"Speak with Tabetha in Dustwallow Marsh.",{rl=40,ex={2846}}},
    {2846,"Tiara of the Deep",46,5,{"Tabetha","Dustwallow Marsh",46.1,57.1},{"Tabetha","Dustwallow Marsh",46.1,57.1},nil,"Bring the Tiara of the Deep to Tabetha in Dustwallow Marsh.",{rl=40,tg="ELITE",oc=1}},
    {2936,"The Spider God",45,6,{"Master Gadrin","Durotar",56.0,74.7},{"Master Gadrin","Durotar",56.0,74.7},{{"Tanaris",38.7,19.9}},"Read from the Tablet of Theka to learn the name of the Witherbark spider god, then return to Master Gadrin.",{rl=40,rm=8589934770,pq=2935,pz="Consult Master Gadrin (The Hinterlands)",oc=1}},
    {96775,"Zum'rah's Head",46,7,{"Mazu'kon","Mulgore",32.5,20.7},{"Mazu'kon","Mulgore",32.5,20.7},nil,"Slay Witch Doctor Zum'rah and bring Zum'rah's Head to Mazu'kon in Mulgore.",{rl=42,rm=8589934770,tg="ELITE",oc=1}},
    {2770,"Gahz'rilla",50,8,{"Wizzle Brassbolts","Thousand Needles",78.1,77.1},{"Wizzle Brassbolts","Thousand Needles",78.1,77.1},nil,"Bring Gahz'rilla's Electrified Scale to Wizzle Brassbolts in the Shimmering Flats.",{rl=44,tg="ELITE",oc=1}},
  },
})

SLG:RegisterCompletionistZone({
  id = "comp_h_z_maraudon", name = "Maraudon", faction = "Horde",
  subgroup = "Classic Dungeons", category = "dungeon", zone = "Maraudon",
  minLevel = 42, maxLevel = 51,
  quests = {
    {7068,"Shadowshard Fragments",42,1,{"Uthel'nay","Orgrimmar",39.2,86.3},{"Uthel'nay","Orgrimmar",39.2,86.3},{{"Desolace",28.1,55.6}},"Collect 10 Shadowshard Fragments from Maraudon and return them to Uthel'nay in Orgrimmar.",{rl=39,rm=8589934770,ex={7070},tg="ELITE",oc=1}},
    {7066,"Seed of Life",51,2,{"Zaetar's Spirit",nil,0,0},{"Keeper Remulos","Moonglade",36.2,41.8},nil,"Seek out Remulos in Moonglade and give him the Seed of Life.",{rl=45,si=17760}},
    {7028,"Twisted Evils",47,3,{"Willow","Desolace",62.2,39.6},{"Willow","Desolace",62.2,39.6},{{"Desolace",30.4,60.2}},"Collect 15 Theradric Crystal Carvings for Willow in Desolace.",{rl=41,tg="ELITE",oc=1}},
    {7064,"Corruption of Earth and Seed",51,4,{"Selendra","Desolace",26.9,77.7},{"Selendra","Desolace",26.9,77.7},nil,"Slay Princess Theradras and return to Selendra near Shadowprey Village in Desolace.",{rl=45,rm=8589934770,ex={7065},tg="ELITE",oc=1}},
    {7029,"Vyletongue Corruption",47,4,{"Vark Battlescar","Desolace",23.2,70.3},{"Vark Battlescar","Desolace",23.2,70.3},{{"Desolace",33.2,65.7}},"Fill the Coated Cerulean Vial at the orange crystal pool in Maraudon.; Use the Filled Cerulean Vial on the Vylestem Vines to fo...",{rl=41,rm=8589934770,ex={7041},si=17693,oc=2}},
    {7044,"Legends of Maraudon",49,4,{"Cavindra","Desolace",31.9,63.8},{"Celebras the Redeemed",nil,0,0},nil,"Recover the two parts of the Scepter of Celebras: the Celebrian Rod and the Celebrian Diamond.; Find a way to speak with Celebras.",{rl=43,tg="ELITE",oc=2}},
    {7046,"The Scepter of Celebras",49,5,{"Celebras the Redeemed",nil,0,0},{"Celebras the Redeemed",nil,0,0},nil,"Assist Celebras the Redeemed while he creates the Scepter of Celebras.; Speak with him when the ritual is complete.",{rl=43,oc=1}},
    {7067,"The Pariah's Instructions",48,6,{"Centaur Pariah","Desolace",50.4,86.7},{"Centaur Pariah","Desolace",50.4,86.7},nil,"Read the Pariah's Instructions. Afterwards, obtain the Amulet of Union from Maraudon and return it to the Centaur Pariah in sou...",{rl=42,si=17781,oc=1}},
    {93404,"Rot and Regret",49,7,{"Woodwyrd","Shen'dralas",69.7,71.8},{"Woodwyrd","Shen'dralas",69.7,71.8},{{"Shen'dralas",69.7,71.8}},"Venture to Maraudon and recover a Vial of Earth Song Water and return it to Woodwyrd at the Forlorn Gardens in Desolace.",{rl=43,pq=93594,pz="Word of the Woods (Shen'dralas)",tg="ELITE",oc=2}},
    {96776,"An'she's Radiance",51,8,{"Olana Brighthoof","Mulgore",32.6,24.2},{"Olana Brighthoof","Mulgore",32.6,24.2},nil,"Recover the crystal known as An'she's Radiance from Maraudon.",{rl=45,rm=8589934770,oc=1}},
  },
})

SLG:RegisterCompletionistZone({
  id = "comp_h_z_sunken_temple", name = "Sunken Temple", faction = "Horde",
  subgroup = "Classic Dungeons", category = "dungeon", zone = "Sunken Temple",
  minLevel = 50, maxLevel = 60,
  quests = {
    {3373,"The Essence of Eranikus",55,1,{"Essence of Eranikus",nil,0,0,"item"},{"Essence Font",nil,0,0,"obj"},nil,"Place the Essence of Eranikus in the Essence Font located in this lair in the Sunken Temple.",{rl=49,tg="ITEM DROP",si=10454}},
    {1445,"The Temple of Atal'Hakkar",50,2,{"Fel'zerul","Swamp of Sorrows",47.9,54.8},{"Fel'zerul","Swamp of Sorrows",47.9,54.8},{{"Swamp of Sorrows",80.6,47.5}},"Collect 20 Fetishes of Hakkar and bring them to Fel'Zerul in Stonard.",{rl=44,rm=8589934770,pq=1444,pz="Return to Fel'Zerul (The Hinterlands)",tg="ELITE",oc=1}},
    {3446,"Into the Depths",51,3,{"Marvon Rivetseeker","Tanaris",52.7,45.9},{"Altar of Hakkar",nil,0,0,"obj"},nil,"Find the Altar of Hakkar in the Sunken Temple in Swamp of Sorrows.",{rl=46,pq=3444,pz="The Stone Circle (Tanaris)",si=10466}},
    {3447,"Secret of the Circle",51,3,{"Marvon Rivetseeker","Tanaris",52.7,45.9},{"Idol of Hakkar",nil,0,0,"obj"},nil,"Travel into the Sunken Temple and discover the secret hidden in the circle of statues.",{rl=46,pq=3444,pz="The Stone Circle (Tanaris)"}},
    {3380,"The Sunken Temple",51,4,{"Witch Doctor Uzer'i","Feralas",74.4,43.4},{"Marvon Rivetseeker","Tanaris",52.7,45.9},nil,"Find Marvon Rivetseeker in Tanaris.",{rl=46,rm=8589934770}},
    {3528,"The God Hakkar",53,5,{"Yeh'kinya","Tanaris",67.0,22.4},{"Yeh'kinya","Tanaris",67.0,22.4},nil,"Bring the Filled Egg of Hakkar to Yeh'kinya in Tanaris.",{rl=47,pq=4787,pz="The Ancient Egg (The Hinterlands)",si=10465,oc=1}},
    {1446,"Jammal'an the Prophet",53,6,{"Atal'ai Exile","The Hinterlands",33.8,75.2},{"Atal'ai Exile","The Hinterlands",33.8,75.2},nil,"The Atal'ai Exile in The Hinterlands wants the Head of Jammal'an.",{rl=47,tg="ELITE",oc=1}},
    {8733,"Eranikus, Tyrant of the Dream",60,7,{"Malfurion Stormrage",nil,0,0},{"Forest Wisp","Teldrassil",37.5,47.9},nil,"Travel to the continent of Teldrassil and find Malfurion's agent somewhere outside the walls of Darnassus.",{rl=60,pq=8555,pz="The Charge of the Dragonflights (Tanaris)",tg="RAID"}},
  },
})

SLG:RegisterCompletionistZone({
  id = "comp_h_z_blackrock_mountain", name = "Blackrock Mountain", faction = "Horde",
  subgroup = "Classic Dungeons", category = "dungeon", zone = "Blackrock Mountain",
  minLevel = 52, maxLevel = 60,
  quests = {
    {3906,"Disharmony of Flame",52,1,{"Thunderheart","Badlands",3.3,48.3},{"Thunderheart","Badlands",3.3,48.3},nil,"Travel to the quarry in Blackrock Mountain and slay Overmaster Pyron. Return to Thunderheart when you have completed this assig...",{rl=48,rm=8589934770,tg="ELITE",oc=1}},
    {8994,"Final Preparations",60,2,{"Bodley",nil,0,0},{"Bodley",nil,0,0},nil,"Gather 40 Blackrock Bracers and acquire a Flask of Supreme Power. Return them to Bodley inside Blackrock Mountain.",{rl=58,pq=8989,pz="The Right Piece of Lord Valthalak's Amulet (Blackrock Spire)",tg="RAID",si=22048,oc=2}},
    {8996,"Return to Bodley",60,2,{"Spirit of Lord Valthalak",nil,0,0},{"Bodley",nil,0,0},nil,"Return to Bodley inside Blackrock Mountain and give him the Brazier of Beckoning.",{rl=58,pq=8995,pz="Mea Culpa, Lord Valthalak (Blackrock Spire)",oc=1}},
    {8987,"More Components of Importance",60,2,{"Bodley",nil,0,0},{"Bodley",nil,0,0},{{"Eastern Plaguelands",76.1,72.5}},"Retrieve a Brilliant Sword of Zealotry and return it to Bodley inside Blackrock Mountain.",{rl=58,ex={8986,8988,8989},pq=8970,pz="I See Alcaz Island In Your Future... (Dustwallow Marsh)",tg="ELITE",oc=1}},
    {8986,"More Components of Importance",60,2,{"Bodley",nil,0,0},{"Bodley",nil,0,0},{{"Silithus",61.4,75.2},{"Silithus",53.2,77.6},{"Silithus",58.1,86.9},{"Silithus",52.5,95.1}},"Acquire Druidical Remains and return them to Bodley inside Blackrock Mountain.",{rl=58,ex={8985,8987,8988},pq=8970,pz="I See Alcaz Island In Your Future... (Dustwallow Marsh)",tg="ELITE",oc=1}},
    {8985,"More Components of Importance",60,2,{"Bodley",nil,0,0},{"Bodley",nil,0,0},{{"Winterspring",61.9,68.5},{"Winterspring",58.2,67.3}},"Acquire a Starbreeze Village Relic and return it to Bodley inside Blackrock Mountain.",{rl=58,ex={8986,8987,8988},pq=8970,pz="I See Alcaz Island In Your Future... (Dustwallow Marsh)",tg="ELITE",oc=1}},
    {8988,"More Components of Importance",60,2,{"Bodley",nil,0,0},{"Bodley",nil,0,0},{{"Hillsbrad Foothills",17.1,80.7},{"Hillsbrad Foothills",13.6,83.4}},"Obtain Soul Ashes of the Banished and return them to Bodley inside Blackrock Mountain.",{rl=58,ex={8986,8987,8989},pq=8970,pz="I See Alcaz Island In Your Future... (Dustwallow Marsh)",tg="ELITE",oc=1}},
    {9032,"Bodley's Unfortunate Fate",60,3,{"Mokvar","Orgrimmar",35.0,38.3},{"Bodley",nil,0,0},nil,"Travel to Blackrock Mountain and use the Extra-Dimensional Ghost Revealer to find Bodley near Blackrock Spire.",{rl=58,rm=8589934770,pq=8957,pz="Anthion's Parting Words (Shaman Quests)"}},
    {8961,"Three Kings of Flame",60,4,{"Bodley",nil,0,0},{"Bodley",nil,0,0},{{"Silithus",37.6,44.8},{"Silithus",24.7,32.6},{"Silithus",17.2,84.8}},"Gather the Incendicite of Incendius, the Ember of Emberseer and the Cinder of Cynders, along with a Hallowed Brazier, and retur...",{rl=58,tg="RAID",oc=4}},
    {8964,"Components of Importance",60,5,{"Bodley",nil,0,0},{"Bodley",nil,0,0},{{"Eastern Plaguelands",76.1,72.5}},"Retrieve a Brilliant Sword of Zealotry and return it to Bodley inside Blackrock Mountain.",{rl=58,ex={8962,8963,8965},tg="ELITE",oc=1}},
    {8962,"Components of Importance",60,5,{"Bodley",nil,0,0},{"Bodley",nil,0,0},{{"Silithus",61.4,75.2},{"Silithus",53.2,77.6},{"Silithus",58.1,86.9},{"Silithus",52.5,95.1}},"Acquire Druidical Remains and return them to Bodley inside Blackrock Mountain.",{rl=58,ex={8963,8964,8965},tg="ELITE",oc=1}},
    {8963,"Components of Importance",60,5,{"Bodley",nil,0,0},{"Bodley",nil,0,0},{{"Winterspring",61.9,68.5},{"Winterspring",58.2,67.3}},"Acquire a Starbreeze Village Relic and return it to Bodley inside Blackrock Mountain.",{rl=58,ex={8962,8964,8965},tg="ELITE",oc=1}},
    {8965,"Components of Importance",60,5,{"Bodley",nil,0,0},{"Bodley",nil,0,0},{{"Hillsbrad Foothills",17.1,80.7},{"Hillsbrad Foothills",13.6,83.4}},"Obtain Soul Ashes of the Banished and return them to Bodley inside Blackrock Mountain.",{rl=58,ex={8962,8963,8964},tg="ELITE",oc=1}},
  },
})

SLG:RegisterCompletionistZone({
  id = "comp_h_z_blackrock_depths", name = "Blackrock Depths", faction = "Horde",
  subgroup = "Classic Dungeons", category = "dungeon", zone = "Blackrock Depths",
  minLevel = 52, maxLevel = 59,
  quests = {
    {4201,"The Love Potion",54,1,{"Mistress Nagmara",nil,0,0},{"Mistress Nagmara",nil,0,0},{{"Azshara",47.3,73.8},{"Azshara",47.5,81.7},{"Azshara",56.5,83.1},{"Azshara",75.7,16.2}},"Bring 4 Gromsblood, 10 Giant Silver Veins and Nagmara's Filled Vial to Mistress Nagmara in Blackrock Depths.",{rl=50,tg="ELITE",si=11412,oc=3}},
    {4083,"The Spectral Chalice",55,1,{"Spectral Chalice",nil,0,0,"obj"},{"Spectral Chalice",nil,0,0,"obj"},{{"Feralas",76.8,62.9}},nil,{rl=49,oc=3,sk={"Mining",230}}},
    {3801,"Dark Iron Legacy",52,2,{"Franclorn Forgewright","Burning Steppes",29.0,28.9},{"Franclorn Forgewright","Burning Steppes",29.0,28.9},nil,"Speak with Franclorn Forgewright if you are interested in obtaining a key to the city major.",{rl=48}},
    {3802,"Dark Iron Legacy",52,3,{"Franclorn Forgewright","Burning Steppes",29.0,28.9},{"Monument of Franclorn Forgewright",nil,0,0,"obj"},nil,"Slay Fineous Darkvire and recover the great hammer, Ironfel. Take Ironfel to the Shrine of Thaurissan and place it on the statu...",{rl=48,tg="ELITE",oc=1}},
    {4324,"Yuka Screwspigot",53,4,{"Yorba Screwspigot","Tanaris",67.0,24.0},{"Yuka Screwspigot","Burning Steppes",66.1,21.9},nil,"Speak with Yuka Screwspigot in the Burning Steppes.",{rl=48,ex={4136}}},
    {4136,"Ribbly Screwspigot",53,5,{"Yuka Screwspigot","Burning Steppes",66.1,21.9},{"Yuka Screwspigot","Burning Steppes",66.1,21.9},nil,"Bring Ribbly's Head to Yuka Screwspigot in the Burning Steppes.",{rl=48,tg="ELITE",oc=1}},
    {4123,"The Heart of the Mountain",55,5,{"Maxwort Uberglint","Burning Steppes",65.2,23.9},{"Maxwort Uberglint","Burning Steppes",65.2,23.9},nil,"Bring the Heart of the Mountain to Maxwort Uberglint in the Burning Steppes.",{rl=50,oc=1}},
    {97197,"Fragment of the Firelands",55,6,{"Alaana Stormwalker","Mulgore",33.4,22.6},{"Alaana Stormwalker","Mulgore",33.4,22.6},nil,"Recover a Fragment of the Firelands from Blackrock Depths for Alaana Stormwalker in Mulgore.",{rl=49,rm=8589934770,tg="ELITE",oc=1}},
    {7201,"The Last Element",54,7,{"Shadowmage Vivian Lagrave","Badlands",2.9,47.8},{"Shadowmage Vivian Lagrave","Badlands",2.9,47.8},nil,"Travel to Blackrock Depths and recover 10 Essence of the Elements. Your first inclination is to search the golems and golem mak...",{rl=48,rm=8589934770,pq=3906,pz="Disharmony of Flame (Blackrock Mountain)",tg="ELITE",oc=1}},
    {4134,"Lost Thunderbrew Recipe",55,7,{"Shadowmage Vivian Lagrave","Badlands",2.9,47.8},{"Shadowmage Vivian Lagrave","Badlands",2.9,47.8},nil,"Bring the Lost Thunderbrew Recipe to Vivian Lagrave in Kargath.",{rl=50,rm=8589934770,tg="ELITE",oc=1}},
    {3907,"Disharmony of Fire",56,7,{"Thunderheart","Badlands",3.3,48.3},{"Thunderheart","Badlands",3.3,48.3},nil,"Enter Blackrock Depths and track down Lord Incendius. Slay him and return any source of information you may find to Thunderheart.",{rl=50,rm=8589934770,pq=3906,pz="Disharmony of Flame (Blackrock Mountain)",tg="ELITE",oc=2}},
    {4081,"KILL ON SIGHT: Dark Iron Dwarves",52,7,{"WANTED","Badlands",3.7,47.4,"obj"},{"Warlord Goretooth","Badlands",5.8,47.5},nil,"Venture to Blackrock Depths and destroy the vile aggressors!; Warlord Goretooth wants you to kill 15 Anvilrage Guardsmen, 10 An...",{rl=48,rm=8589934770,tg="ELITE",oc=3}},
    {3981,"Commander Gor'shak",52,7,{"Galamav the Marksman","Badlands",6.0,47.7},{"Commander Gor'shak",nil,0,0},nil,"Find Commander Gor'shak in Blackrock Depths.; You recall that the crudely drawn picture of the orc included bars drawn over the...",{rl=48,rm=8589934770,pq=3906,pz="Disharmony of Flame (Blackrock Mountain)"}},
    {3982,"What Is Going On?",54,8,{"Commander Gor'shak",nil,0,0},{"Commander Gor'shak",nil,0,0},nil,"Defend Gor'shak.",{rl=48,rm=8589934770,tg="ELITE",oc=1}},
    {4001,"What Is Going On?",54,9,{"Commander Gor'shak",nil,0,0},{"Thrall","Orgrimmar",31.7,37.8},nil,"Speak with Kharan Mighthammer and gather information about Princess Moira Bronzebeard's kidnapping. Take that information to Th...",{rl=48,rm=8589934770,tg="ELITE",oc=1}},
    {4002,"The Eastern Kingdom",54,10,{"Thrall","Orgrimmar",31.7,37.8},{"Thrall","Orgrimmar",31.7,37.8},nil,"Speak with Thrall if you are prepared to take on the mission he has planned.",{rl=48,rm=8589934770}},
    {4003,"The Royal Rescue",59,11,{"Thrall","Orgrimmar",31.7,37.8},{"Princess Moira Bronzebeard",nil,0,0},nil,"Slay Emperor Dagran Thaurissan and free Princess Moira Bronzebeard from his evil spell.",{rl=53,rm=8589934770,tg="ELITE",oc=1}},
    {4133,"Vivian Lagrave",55,12,{"Apothecary Zinge","Undercity",50.1,68.0},{"Shadowmage Vivian Lagrave","Badlands",2.9,47.8},nil,"Speak with Shadowmaster Vivian Lagrave in Kargath.",{rl=50,rm=8589934770,ex={4134}}},
    {4082,"KILL ON SIGHT: High Ranking Dark Iron Officials",54,13,{"KILL ON SIGHT","Badlands",3.9,46.7,"obj"},{"Warlord Goretooth","Badlands",5.8,47.5},nil,"Venture to Blackrock Depths and destroy the vile aggressors!; Warlord Goretooth wants you to kill 10 Anvilrage Medics, 10 Anvil...",{rl=50,rm=8589934770,tg="ELITE",oc=3}},
    {4122,"Grark Lorkrub",58,14,{"Lexlort","Badlands",5.9,47.6},{"Grark Lorkrub","Burning Steppes",40.2,34.2},nil,"Travel to the Burning Steppes and find Grark Lorkrub. You recall Lexlort mentioning that he was last seen in a massive Blackroc...",{rl=52,rm=8589934770,si=11286}},
    {4121,"Precarious Predicament",58,15,{"Grark Lorkrub","Burning Steppes",40.2,34.2},{"Lexlort","Badlands",5.9,47.6},{{"Burning Steppes",25.7,27.1}},"Escort your prisoner, Grark Lorkrub, through Burning Steppes and through Blackrock Mountain to the Searing Gorge.; You recall L...",{rl=52,rm=8589934770,oc=1}},
    {4132,"Operation: Death to Angerforge",58,16,{"Warlord Goretooth","Badlands",5.8,47.5},{"Warlord Goretooth","Badlands",5.8,47.5},nil,"Travel to Blackrock Depths and slay General Angerforge! Return to Warlord Goretooth when the task is complete.",{rl=52,rm=8589934770,tg="ELITE",oc=1}},
    {4063,"The Rise of the Machines",58,17,{"Lotwil Veriatus","Badlands",25.9,44.9},{"Lotwil Veriatus","Badlands",25.9,44.9},nil,"Find and slay Golem Lord Argelmach. Return his head to Lotwil. You will also need to collect 10 Intact Elemental Cores from the...",{rl=52,rm=8589934770,pq=4062,pz="The Rise of the Machines (Badlands)",tg="ELITE",oc=2}},
    {7604,"A Binding Contract",60,18,{"Thorium Brotherhood Contract",nil,0,0,"item"},{"Lokhtos Darkbargainer",nil,0,0},nil,"Turn the Thorium Brotherhood Contract in to Lokhtos Darkbargainer if you would like to receive the plans for Sulfuron.",{rl=60,tg="ELITE/ITEM DROP",si=18628,oc=1}},
    {4004,"The Princess Saved?",60,18,{"Princess Moira Bronzebeard",nil,0,0},{"Thrall","Orgrimmar",31.7,37.8},nil,"Return to Thrall!",{rl=54,rm=8589934770}},
    {9015,"The Challenge",60,18,{"Falrin Treeshaper",nil,0,0},{"Anthion Harmon","Eastern Plaguelands",26.1,11.3},nil,"Travel to the Ring of the Law in Blackrock Depths and place the Banner of Provocation in its center as you are sentenced by Hig...",{rl=58,pq=8950,pz="The Instigator's Enchantment (Dire Maul)",tg="ELITE",si=21986,oc=2}},
    {4024,"A Taste of Flame",58,19,{"Cyrus Therepentous","Burning Steppes",95.1,31.6},{"Cyrus Therepentous","Burning Steppes",95.1,31.6},nil,"Travel to Blackrock Depths and slay Bael'Gar.; You only know that the giant resides inside Blackrock Depths. Remember to use th...",{rl=52,pq=4022,pz="A Taste of Flame (Burning Steppes)",tg="ELITE",si=11231,oc=1}},
  },
})

SLG:RegisterCompletionistZone({
  id = "comp_h_z_blackrock_spire", name = "Blackrock Spire", faction = "Horde",
  subgroup = "Classic Dungeons", category = "dungeon", zone = "Blackrock Spire",
  minLevel = 58, maxLevel = 60,
  quests = {
    {4867,"Urok Doomhowl",60,1,{"Warosh",nil,0,0},{"Warosh",nil,0,0},nil,"Read Warosh's Scroll. Bring Warosh's Mojo to Warosh.",{rl=55,tg="ELITE",si=12730,oc=1}},
    {4742,"Seal of Ascension",60,1,{"Scarshield Infiltrator",nil,0,0},{"Scarshield Infiltrator",nil,0,0},nil,"Find the three gemstones of command: The Gemstone of Smolderthorn, Gemstone of Spirestone, and Gemstone of Bloodaxe. Return the...",{rl=57,tg="ELITE",oc=4}},
    {8966,"The Left Piece of Lord Valthalak's Amulet",60,1,{"Bodley",nil,0,0},{"Bodley",nil,0,0},nil,"Use the Brazier of Beckoning to summon forth the spirit of Mor Grayhoof and slay him. Return to Bodley inside Blackrock Mountai...",{rl=58,ex={8967,8968,8969},pq=8962,pz="Components of Importance (Blackrock Mountain)",tg="ELITE",si=22049,oc=2}},
    {8989,"The Right Piece of Lord Valthalak's Amulet",60,1,{"Bodley",nil,0,0},{"Bodley",nil,0,0},nil,"Use the Brazier of Beckoning to summon forth the spirit of Mor Grayhoof and slay him. Return to Bodley inside Blackrock Mountai...",{rl=58,ex={8990,8991,8992},pq=8985,pz="More Components of Importance (Blackrock Mountain)",tg="ELITE",si=22049,oc=2}},
    {8995,"Mea Culpa, Lord Valthalak",60,1,{"Bodley",nil,0,0},{"Spirit of Lord Valthalak",nil,0,0},nil,"Use the Brazier of Beckoning to summon Lord Valthalak. Dispatch him, and use Lord Valthalak's Amulet on the corpse. Then, retur...",{rl=58,pq=8994,pz="Final Preparations (Blackrock Mountain)",tg="RAID",si=22056,oc=2}},
    {7761,"Blackhand's Command",60,1,{"Blackhand's Command",nil,0,0,"item"},{"Drakkisath's Brand",nil,0,0,"obj"},nil,"That is one stupid orc. It would appear as if you need to find this brand and gain the Mark of Drakkisath in order to access th...",{rl=55,tg="RAID/ITEM DROP"}},
    {5160,"The Matron Protectorate",60,1,{"Awbee",nil,0,0},{"Haleh","Winterspring",54.5,51.2},nil,"Travel to Winterspring and find Haleh. Give her Awbee's scale.",{rl=57,si=12923}},
    {5047,"Pip Quickwit, At Your Service!",60,1,{"Pip Quickwit",nil,0,0},{"Malyfous Darkhammer","Winterspring",61.0,38.8},nil,"Talk to Malyfous Darkhammer in Everlook.",{rl=55,si=12710}},
    {4907,"Tinkee Steamboil",60,2,{"Felnok Steelspring","Winterspring",61.6,38.6},{"Tinkee Steamboil","Burning Steppes",65.2,24.0},nil,"Speak with Tinkee Steamboil.",{rl=57,ex={4734},pq=4810,pz="Return to Tinkee (Winterspring)",tg="RAID"}},
    {4866,"Mother's Milk",60,3,{"Ragged John","Burning Steppes",65.0,23.8},{"Ragged John","Burning Steppes",65.0,23.8},{{"Burning Steppes",65.0,23.8}},"In the heart of Blackrock Spire you will find Mother Smolderweb. Engage her and get her to poison you. Chances are good that yo...",{rl=55,oc=1}},
    {4734,"Egg Freezing",60,3,{"Tinkee Steamboil","Burning Steppes",65.2,24.0},{"Tinkee Steamboil","Burning Steppes",65.2,24.0},nil,"Use the Eggscilloscope Prototype on an egg in the Rookery.",{rl=57,pq=4810,pz="Return to Tinkee (Winterspring)",tg="RAID",si=12286,oc=1}},
    {4729,"Kibler's Exotic Pets",59,3,{"Kibler","Burning Steppes",65.9,21.9},{"Kibler","Burning Steppes",65.9,21.9},nil,"Travel to Blackrock Spire and find Bloodaxe Worg Pups. Use the cage to carry the ferocious little beasts. Bring back a Caged Wo...",{rl=55,si=12262,oc=1}},
    {4862,"En-Ay-Es-Tee-Why",59,3,{"Kibler","Burning Steppes",65.9,21.9},{"Kibler","Burning Steppes",65.9,21.9},nil,"Travel to Blackrock Spire and collect 15 Spire Spider Eggs for Kibler.; By the sound of it, these eggs could be found near spid...",{rl=55,oc=1}},
    {4735,"Egg Collection",60,4,{"Tinkee Steamboil","Burning Steppes",65.2,24.0},{"Tinkee Steamboil","Burning Steppes",65.2,24.0},nil,"Bring 8 Collected Dragon Eggs and the Collectronic Module to Tinkee Steamboil at Flame Crest in the Burning Steppes.",{rl=57,tg="RAID",si=12287,oc=1}},
    {4743,"Seal of Ascension",60,5,{"Scarshield Infiltrator",nil,0,0},{"Scarshield Infiltrator",nil,0,0},{{"Dustwallow Marsh",56.4,87.8}},"Travel to the Wyrmbog in Dustwallow Marsh. Find the ancient drake, Emberstrife and beat him without mercy until his will is bro...",{rl=57,si=12339,oc=1}},
    {4788,"The Final Tablets",58,6,{"Prospector Ironboot","Tanaris",66.9,24.0},{"Prospector Ironboot","Tanaris",66.9,24.0},nil,"Bring the Fifth and Sixth Mosh'aru Tablets to Prospector Ironboot in Tanaris.",{rl=52,pq=5065,pz="The Lost Tablets of Mosh'aru (Eastern Plaguelands)",oc=2}},
    {6602,"Blood of the Black Dragon Champion",60,7,{"Rexxar","Desolace",54.0,2.0},{"Rexxar","Desolace",54.0,2.0},nil,"Travel to Blackrock Spire and slay General Drakkisath. Gather his blood and return it to Rexxar.",{rl=55,rm=8589934770,pq=6601,pz="Ascension... (Dustwallow Marsh)",tg="RAID",oc=1}},
    {4974,"For The Horde!",60,8,{"Thrall","Orgrimmar",31.7,37.8},{"Thrall","Orgrimmar",31.7,37.8},nil,"Travel to Blackrock Spire and slay Warchief Rend Blackhand. Take his head and return to Orgrimmar.",{rl=55,rm=8589934770,pq=4941,pz="Eitrigg's Wisdom (Orgrimmar)",tg="RAID",oc=1}},
    {4768,"The Darkstone Tablet",60,9,{"Shadowmage Vivian Lagrave","Badlands",2.9,47.8},{"Shadowmage Vivian Lagrave","Badlands",2.9,47.8},nil,"Bring the Darkstone Tablet to Shadow Mage Vivian Lagrave in Kargath.",{rl=57,rm=8589934770,tg="RAID",oc=1}},
    {4903,"Warlord's Command",60,9,{"Warlord Goretooth","Badlands",5.8,47.5},{"Warlord Goretooth","Badlands",5.8,47.5},nil,"Slay Highlord Omokk, War Master Voone, and Overlord Wyrmthalak. Recover Important Blackrock Documents. Return to Warlord Goreto...",{rl=55,rm=8589934770,tg="ELITE",oc=4}},
    {98325,"Blood and Thunder",60,9,{"Warlord Goretooth","Badlands",5.8,47.5},{"Warlord Goretooth","Badlands",5.8,47.5},nil,"Speak to Warlord Goretooth to serve the Kargath Expeditionary Force.",{rl=55,rm=8589934770}},
    {4724,"The Pack Mistress",59,9,{"Galamav the Marksman","Badlands",6.0,47.7},{"Galamav the Marksman","Badlands",6.0,47.7},nil,"Slay Halycon, pack mistress of the Bloodaxe worg.",{rl=55,rm=8589934770,tg="ELITE",oc=1}},
    {4981,"Operative Bijou",59,9,{"Lexlort","Badlands",5.9,47.6},{"Bijou",nil,0,0},nil,"Travel to Blackrock Spire and find out what happened to Bijou.",{rl=55,rm=8589934770}},
    {4982,"Bijou's Belongings",59,10,{"Bijou",nil,0,0},{"Bijou",nil,0,0},nil,"Find Bijou's Belongings and return them to her. You recall her mentioning that she stashed them on the bottom floor of the city.",{rl=55,rm=8589934770,oc=1}},
    {4983,"Bijou's Reconnaissance Report",59,11,{"Bijou",nil,0,0},{"Lexlort","Badlands",5.9,47.6},nil,"Take Bijou's Reconnaissance Report back to Grandmaster Lexlort in Kargath.",{rl=55,rm=8589934770,si=12652}},
    {4769,"Vivian Lagrave and the Darkstone Tablet",60,12,{"Apothecary Zinge","Undercity",50.1,68.0},{"Shadowmage Vivian Lagrave","Badlands",2.9,47.8},nil,"Speak with Shadowmage Vivian Lagrave.",{rl=57,rm=8589934770,ex={4768},tg="RAID"}},
    {6569,"Oculus Illusions",60,13,{"Myranda the Hag","Western Plaguelands",50.8,77.8},{"Myranda the Hag","Western Plaguelands",50.8,77.8},nil,"Travel to Blackrock Spire and collect 20 Black Dragonspawn Eyes. Return to Myranda the Hag when the task is complete.",{rl=55,rm=8589934770,pq=6568,pz="The Testament of Rexxar (Desolace)",tg="RAID",oc=1}},
    {5127,"The Demon Forge",60,14,{"Lorax","Winterspring",63.8,73.8},{"Lorax","Winterspring",63.8,73.8},nil,"Travel to Blackrock Spire and find Goraluk Anvilcrack. Slay him and then use the Blood Stained Pike upon his corpse. After his ...",{rl=55,pq=5126,pz="Lorax's Tale (Warrior Quests)",tg="RAID",si=12848,oc=2,sk={"Blacksmithing",270}}},
  },
})

SLG:RegisterCompletionistZone({
  id = "comp_h_z_dire_maul", name = "Dire Maul", faction = "Horde",
  subgroup = "Classic Dungeons", category = "dungeon", zone = "Dire Maul",
  minLevel = 57, maxLevel = 60,
  quests = {
    {7461,"The Madness Within",60,1,{"Shen'dralar Ancient",nil,0,0},{"Shen'dralar Ancient",nil,0,0},nil,"You must destroy the guardians surrounding the 5 Pylons that power the Prison of Immol'thar. Once the Pylons have powered down,...",{rl=56,tg="ELITE",oc=2}},
    {8967,"The Left Piece of Lord Valthalak's Amulet",60,1,{"Bodley",nil,0,0},{"Bodley",nil,0,0},nil,"Use the Brazier of Beckoning to summon forth the spirit of Isalien and slay her. Return to Bodley inside Blackrock Mountain wit...",{rl=58,ex={8966,8968,8969},pq=8962,pz="Components of Importance (Blackrock Mountain)",tg="ELITE",si=22050,oc=2}},
    {5525,"Free Knot!",60,1,{"Knot Thimblejack",nil,0,0},{"Knot Thimblejack",nil,0,0},nil,nil,{rl=57,tg="ELITE",oc=1}},
    {7703,"Unfinished Gordok Business",60,1,{"Captain Kromcrush",nil,0,0},{"Captain Kromcrush",nil,0,0},nil,"Find the Gauntlet of Gordok Might and return it to Captain Kromcrush in Dire Maul.; According to Kromcrush, the \\\"old timey sto...",{rl=56,oc=1}},
    {8990,"The Right Piece of Lord Valthalak's Amulet",60,1,{"Bodley",nil,0,0},{"Bodley",nil,0,0},nil,"Use the Brazier of Beckoning to summon forth the spirit of Isalien and slay her. Return to Bodley inside Blackrock Mountain wit...",{rl=58,ex={8989,8991,8992},pq=8985,pz="More Components of Importance (Blackrock Mountain)",tg="ELITE",si=22050,oc=2}},
    {5528,"The Gordok Taste Test",60,1,{"Stomper Kreeg",nil,0,0},{"Stomper Kreeg",nil,0,0},nil,nil,{rl=57}},
    {5518,"The Gordok Ogre Suit",60,1,{"Knot Thimblejack",nil,0,0},{"Knot Thimblejack",nil,0,0},{{"Stormwind City",64.7,71.3},{"Stormwind City",53.1,81.8}},"Bring 4 Bolts of Runecloth, 8 Rugged Leather, 2 Rune Threads, and Ogre Tannin to Knot Thimblejack. He is currently chained insi...",{rl=56,oc=4}},
    {7877,"The Treasure of the Shen'dralar",60,2,{"Shen'dralar Ancient",nil,0,0},{"Treasure of the Shen'dralar",nil,0,0,"obj"},nil,"Return to the Athenaeum and find the Treasure of the Shen'dralar. Claim your reward!",{rl=56}},
    {7492,"Camp Mojache",57,3,{"Harbinger Balthazad","Undercity",63.9,44.1},{"Talo Thornhoof","Feralas",76.2,43.8},nil,"Speak with Talo Thornhoof at Camp Mojache in Feralas.",{rl=54,rm=8589934770,ex={7489}}},
    {7481,"Elven Legends",60,4,{"Sage Korolusk","Feralas",74.4,44.0},{"Sage Korolusk","Feralas",74.4,44.0},nil,"Search Dire Maul for Telmius Dreamseeker. Report back to Sage Korolusk at Camp Mojache with whatever information that you may f...",{rl=54,rm=8589934770,oc=1}},
    {7489,"Lethtendris's Web",57,4,{"Talo Thornhoof","Feralas",76.2,43.8},{"Talo Thornhoof","Feralas",76.2,43.8},nil,"Bring Lethtendris's Web to Talo Thornhoof at Camp Mojache in Feralas.",{rl=54,rm=8589934770,tg="ELITE",oc=1}},
    {7441,"Pusillin and the Elder Azj'Tordin",58,4,{"Azj'Tordin","Feralas",76.9,37.4},{"Azj'Tordin","Feralas",76.9,37.4},nil,"Travel to Dire Maul and locate the Imp, Pusillin. Convince Pusillin to give you Azj'Tordin's Book of Incantations through any m...",{rl=54,tg="ELITE",oc=1}},
    {8948,"Anthion's Old Friend",60,5,{"Anthion Harmon","Eastern Plaguelands",26.1,11.3},{"Falrin Treeshaper",nil,0,0},nil,"Take the incomplete Banner of Provocation to Falrin Treeshaper at the library in Dire Maul.",{rl=58,pq=8947,pz="Anthion's Strange Request (Eastern Plaguelands)",si=21983}},
    {8949,"Falrin's Vendetta",60,6,{"Falrin Treeshaper",nil,0,0},{"Falrin Treeshaper",nil,0,0},nil,"Collect 25 Ogre Warbeads from Ogres inside Dire Maul or Blackrock Spire and return to Falrin Treeshaper inside the Athenaeum in...",{rl=58,tg="ELITE",oc=1}},
    {8950,"The Instigator's Enchantment",60,7,{"Falrin Treeshaper",nil,0,0},{"Falrin Treeshaper",nil,0,0},nil,"Bring the following to Falrin Treeshaper inside Dire Maul: 1 Jeering Spectre's Essence, 4 Dark Runes and 8 Large Brilliant Shards.",{rl=58,tg="ELITE",oc=3}},
  },
})

SLG:RegisterCompletionistZone({
  id = "comp_h_z_scholomance", name = "Scholomance", faction = "Horde",
  subgroup = "Classic Dungeons", category = "dungeon", zone = "Scholomance",
  minLevel = 58, maxLevel = 60,
  quests = {
    {8992,"The Right Piece of Lord Valthalak's Amulet",60,1,{"Bodley",nil,0,0},{"Bodley",nil,0,0},nil,"Use the Brazier of Beckoning to summon forth the spirit of Kormok and slay him. Return to Bodley inside Blackrock Mountain with...",{rl=58,ex={8989,8990,8991},pq=8985,pz="More Components of Importance (Blackrock Mountain)",tg="ELITE",si=22052,oc=2}},
    {8969,"The Left Piece of Lord Valthalak's Amulet",60,1,{"Bodley",nil,0,0},{"Bodley",nil,0,0},nil,"Use the Brazier of Beckoning to summon forth the spirit of Kormok and slay him. Return to Bodley inside Blackrock Mountain with...",{rl=58,ex={8966,8967,8968},pq=8962,pz="Components of Importance (Blackrock Mountain)",tg="ELITE",si=22052,oc=2}},
    {5531,"Betina Bigglezink",60,2,{"Leonid Barthalomew the Revered","Eastern Plaguelands",71.9,48.3},{"Betina Bigglezink","Eastern Plaguelands",71.7,49.9},nil,"Bring the Frozen Eggs to Betina Bigglezink.",{rl=57,pq=5522,pz="Leonid Barthalomew (Burning Steppes)",si=13761}},
    {4771,"Dawn's Gambit",60,3,{"Betina Bigglezink","Eastern Plaguelands",71.7,49.9},{"Betina Bigglezink","Eastern Plaguelands",71.7,49.9},nil,"Place Dawn's Gambit in the Viewing Room of the Scholomance. Defeat Vectus, then return to Betina Bigglezink.",{rl=57,tg="ELITE",si=12368,oc=1}},
    {5529,"Plagued Hatchlings",58,3,{"Betina Bigglezink","Eastern Plaguelands",71.7,49.9},{"Betina Bigglezink","Eastern Plaguelands",71.7,49.9},nil,"Kill 20 Plagued Hatchlings, then return to Betina Bigglezink at the Light's Hope Chapel.",{rl=55,oc=1}},
    {5382,"Doctor Theolen Krastinov, the Butcher",60,4,{"Eva Sarkhoff","Western Plaguelands",70.2,73.7},{"Eva Sarkhoff","Western Plaguelands",70.2,73.7},nil,"Find Doctor Theolen Krastinov inside the Scholomance. Destroy him, then burn the Remains of Eva Sarkhoff and the Remains of Luc...",{rl=55,tg="ELITE",oc=3}},
    {5466,"The Lich, Ras Frostwhisper",60,4,{"Magistrate Marduke","Western Plaguelands",70.6,74.1},{"Magistrate Marduke","Western Plaguelands",70.6,74.1},nil,"Find Ras Frostwhisper in the Scholomance. When you have found him, use the Soulbound Keepsake on his undead visage. Should you ...",{rl=57,pq=5465,pz="Soulbound Keepsake (Western Plaguelands)",tg="ELITE",si=13752,oc=1}},
    {5515,"Krastinov's Bag of Horrors",60,5,{"Eva Sarkhoff","Western Plaguelands",70.2,73.7},{"Eva Sarkhoff","Western Plaguelands",70.2,73.7},nil,"Locate Jandice Barov in the Scholomance and destroy her. From her corpse recover Krastinov's Bag of Horrors. Return the bag to ...",{rl=55,tg="ELITE",oc=1}},
    {5384,"Kirtonos the Herald",60,6,{"Eva Sarkhoff","Western Plaguelands",70.2,73.7},{"Eva Sarkhoff","Western Plaguelands",70.2,73.7},nil,"Return to the Scholomance with the Blood of Innocents. Find the porch and place the Blood of Innocents in the brazier. Kirtonos...",{rl=55,tg="ELITE",si=13523,oc=1}},
    {5341,"Barov Family Fortune",60,7,{"Alexi Barov","Tirisfal Glades",83.1,71.6},{"Alexi Barov","Tirisfal Glades",83.1,71.6},nil,"Venture to the Scholomance and recover the Barov family fortune. Four deeds make up this fortune: The Deed to Caer Darrow; The ...",{rl=54,rm=8589934770,oc=4}},
  },
})

SLG:RegisterCompletionistZone({
  id = "comp_h_z_stratholme", name = "Stratholme", faction = "Horde",
  subgroup = "Classic Dungeons", category = "dungeon", zone = "Stratholme",
  minLevel = 60, maxLevel = 60,
  quests = {
    {8968,"The Left Piece of Lord Valthalak's Amulet",60,1,{"Bodley",nil,0,0},{"Bodley",nil,0,0},nil,"Use the Brazier of Beckoning to summon forth Jarien and Sothos and slay them. Return to Bodley inside Blackrock Mountain with t...",{rl=58,ex={8966,8967,8969},pq=8962,pz="Components of Importance (Blackrock Mountain)",tg="ELITE",si=22051,oc=3}},
    {8991,"The Right Piece of Lord Valthalak's Amulet",60,1,{"Bodley",nil,0,0},{"Bodley",nil,0,0},nil,"Use the Brazier of Beckoning to summon forth Jarien and Sothos and slay them. Return to Bodley inside Blackrock Mountain with t...",{rl=58,ex={8989,8990,8992},pq=8985,pz="More Components of Importance (Blackrock Mountain)",tg="ELITE",si=22051,oc=3}},
    {5125,"Aurius' Reckoning",60,1,{"Aurius",nil,0,0},{"Aurius",nil,0,0},nil,nil,{rl=55,pq=5122,pz="The Medallion of Faith (World & Rep Repeatables)"}},
    {5251,"The Archivist",60,2,{"Duke Nicholas Zverenhoff","Eastern Plaguelands",71.6,50.1},{"Duke Nicholas Zverenhoff","Eastern Plaguelands",71.6,50.1},nil,"Travel to Stratholme and find Archivist Galford of the Scarlet Crusade. Destroy him and burn down the Scarlet Archive.",{rl=55,tg="ELITE",oc=2}},
    {5212,"The Flesh Does Not Lie",60,2,{"Betina Bigglezink","Eastern Plaguelands",71.7,49.9},{"Betina Bigglezink","Eastern Plaguelands",71.7,49.9},nil,"Recover 10 Plagued Flesh Samples from Stratholme and return them to Betina Bigglezink. You suspect that any creature in Stratho...",{rl=55,tg="ELITE",oc=1}},
    {5243,"Houses of the Holy",60,2,{"Leonid Barthalomew the Revered","Eastern Plaguelands",71.9,48.3},{"Leonid Barthalomew the Revered","Eastern Plaguelands",71.9,48.3},nil,"Travel to Stratholme, in the north. Search the supply crates that litter the city and recover 5 Stratholme Holy Water. Return t...",{rl=55,oc=1}},
    {5214,"The Great Ezra Grimm",60,2,{"Smokey LaRue","Eastern Plaguelands",70.9,48.4},{"Smokey LaRue","Eastern Plaguelands",70.9,48.4},nil,"Find Ezra Grimm's smoke shop in Stratholme and recover a box of Grimm's Premium Tobacco. Return to Smokey LaRue when the job is...",{rl=55,tg="ELITE",oc=1}},
    {5463,"Menethil's Gift",60,2,{"Leonid Barthalomew the Revered","Eastern Plaguelands",71.9,48.3},{"Menethil's Gift",nil,0,0,"obj"},nil,"Travel to Stratholme and find Menethil's Gift. Place the Keepsake of Remembrance upon the unholy ground.",{rl=57,pq=5462,pz="The Dying, Ras Frostwhisper (Western Plaguelands)",si=13585}},
    {5262,"The Truth Comes Crashing Down",60,3,{"Head of Balnazzar",nil,0,0,"item"},{"Duke Nicholas Zverenhoff","Eastern Plaguelands",71.6,50.1},nil,"Take the Head of Balnazzar to Duke Nicholas Zverenhoff in the Eastern Plaguelands.",{rl=55,tg="ITEM DROP",si=13250}},
    {5213,"The Active Agent",60,4,{"Betina Bigglezink","Eastern Plaguelands",71.7,49.9},{"Betina Bigglezink","Eastern Plaguelands",71.7,49.9},nil,"Travel to Stratholme and search the ziggurats. Find and return new Scourge Data to Betina Bigglezink.",{rl=55,oc=1}},
    {5263,"Above and Beyond",60,4,{"Duke Nicholas Zverenhoff","Eastern Plaguelands",71.6,50.1},{"Duke Nicholas Zverenhoff","Eastern Plaguelands",71.6,50.1},nil,"Venture to Stratholme and destroy Baron Rivendare. Take his head and return to Duke Nicholas Zverenhoff.",{rl=55,tg="ELITE",oc=1}},
    {6163,"Ramstein",60,5,{"Nathanos Blightcaller","Eastern Plaguelands",22.2,63.5},{"Nathanos Blightcaller","Eastern Plaguelands",22.2,63.5},nil,"Travel to Stratholme and slay Ramstein the Gorger. Take his head as a souvenir for Nathanos.",{rl=56,rm=8589934770,pq=6135,pz="Duskwing, Oh How I Hate Thee... (Eastern Plaguelands)",tg="ELITE",oc=1}},
    {5282,"The Restless Souls",60,6,{"Egan","Eastern Plaguelands",11.4,26.6},{"Egan","Eastern Plaguelands",11.4,26.6},nil,"Use Egan's Blaster on the ghostly and spectral citizens of Stratholme. When the restless souls break free from their ghostly sh...",{rl=55,pq=5281,pz="The Restless Souls (Eastern Plaguelands)",si=13289,oc=1}},
    {8945,"Dead Man's Plea",60,7,{"Anthion Harmon","Eastern Plaguelands",26.1,11.3},{"Ysida Harmon",nil,0,0},nil,"Go into Stratholme and rescue Ysida Harmon from Baron Rivendare.",{rl=58,pq=8929,pz="In Search of Anthion (Eastern Plaguelands)",oc=1}},
    {5848,"Of Love and Family",60,8,{"Artist Renfray","Western Plaguelands",65.8,75.4},{"Tirion Fordring","Eastern Plaguelands",5.2,35.6},nil,"Travel to Stratholme, in the northern part of the Plaguelands. It is in the Scarlet Bastion that you will find the painting 'Of...",{rl=54,pq=5846,pz="Of Love and Family (Eastern Plaguelands)",oc=1}},
  },
})

SLG:RegisterCompletionistZone({
  id = "comp_h_z_molten_core", name = "Molten Core", faction = "Horde",
  subgroup = "Raids & Legendary", category = "dungeon", zone = "Molten Core",
  minLevel = 60, maxLevel = 60,
  quests = {
    {7848,"Attunement to the Core",60,1,{"Lothos Riftwaker","Searing Gorge",32.1,94.7},{"Lothos Riftwaker","Searing Gorge",32.1,94.7},nil,"Venture to the Molten Core entry portal in Blackrock Depths and recover a Core Fragment. Return to Lothos Riftwaker in Blackroc...",{rl=55,tg="RAID",oc=1}},
    {8578,"Scrying Goggles? No Problem!",60,2,{"Inconspicuous Crate","Silverpine Forest",46.2,86.7,"obj"},{"Narain Soothfancy","Tanaris",65.2,18.6},nil,"Find Narain's Scrying Goggles and return them to Narain Soothfancy in Tanaris.",{rl=60,pq=8577,pz="Stewvul, Ex-B.F.F. (Tanaris)",tg="RAID",oc=1}},
  },
})

SLG:RegisterCompletionistZone({
  id = "comp_h_z_blackwing_lair", name = "Blackwing Lair", faction = "Horde",
  subgroup = "Raids & Legendary", category = "dungeon", zone = "Blackwing Lair",
  minLevel = 60, maxLevel = 60,
  quests = {
    {8730,"Nefarius's Corruption",60,1,{"Vaelastrasz the Corrupt",nil,0,0},{"Anachronos","Tanaris",65.3,50.0},nil,"Slay Nefarian and recover the Red Scepter Shard. Return the Red Scepter Shard to Anachronos at the Caverns of Time in Tanaris. ...",{rl=60,pq=8555,pz="The Charge of the Dragonflights (Tanaris)",tg="RAID",oc=1}},
    {8288,"Only One May Rise",60,2,{"Baristolth of the Shifting Sands","Silithus",49.5,36.5},{"Baristolth of the Shifting Sands","Silithus",49.5,36.5},nil,"Return the Head of the Broodlord Lashlayer to Baristolth of the Shifting Sands at Cenarion Hold in Silithus.",{rl=60,pq=8286,pz="What Tomorrow Brings (Silithus)",tg="RAID",oc=1}},
  },
})

SLG:RegisterCompletionistZone({
  id = "comp_h_z_zul_gurub", name = "Zul'Gurub", faction = "Horde",
  subgroup = "Raids & Legendary", category = "dungeon", zone = "Zul'Gurub",
  minLevel = 58, maxLevel = 60,
  quests = {
    {8227,"Nat's Measuring Tape",60,1,{"Battered Tackle Box",nil,0,0,"obj"},{"Nat Pagle","Dustwallow Marsh",58.6,60.1},nil,"Return Nat's Measuring Tape to Nat Pagle in Dustwallow Marsh.",{rl=58,si=19973}},
    {8183,"The Heart of Hakkar",60,1,{"Heart of Hakkar",nil,0,0,"item"},{"Molthor","Stranglethorn Vale",15.0,15.1},nil,"Bring the Heart of Hakkar to Molthor on Yojamba Isle.",{rl=58,tg="ITEM DROP",si=19802}},
    {8201,"A Collection of Heads",60,2,{"Exzhal","Stranglethorn Vale",15.3,15.5},{"Exzhal","Stranglethorn Vale",15.3,15.5},nil,"String 5 Channeler's Heads, then return the Collection of Troll Heads to Exzhal on Yojamba Isle.",{rl=58,tg="RAID",si=19883,oc=1}},
    {8240,"A Bijou for Zanza",60,2,{"Vinchaxa","Stranglethorn Vale",14.5,15.8},{"Vinchaxa","Stranglethorn Vale",14.5,15.8},nil,"Destroy any one of the Hakkari Bijous found in Zul'Gurub at the Altar of Zanza on Yojamba Isle. When done, speak with Vinchaxa ...",{rl=58}},
    {8181,"Confront Yeh'kinya",58,3,{"Prospector Ironboot","Tanaris",66.9,24.0},{"Yeh'kinya","Tanaris",67.0,22.4},nil,"Speak with Yeh'kinya.",{rl=52,pq=4788,pz="The Final Tablets (Blackrock Spire)"}},
  },
})

SLG:RegisterCompletionistZone({
  id = "comp_h_z_ruins_of_ahn_qiraj", name = "Ruins of Ahn'Qiraj", faction = "Horde",
  subgroup = "Raids & Legendary", category = "dungeon", zone = "Ruins of Ahn'Qiraj",
  minLevel = 60, maxLevel = 60,
  quests = {
    {8791,"The Fall of Ossirian",60,1,{"Head of Ossirian the Unscarred",nil,0,0,"item"},{"Commander Mar'alith","Silithus",49.2,34.2},nil,"Deliver the Head of Ossirian the Unscarred to Commander Mar'alith at Cenarion Hold in Silithus.",{rl=60,tg="RAID/ITEM DROP",si=21220}},
  },
})

SLG:RegisterCompletionistZone({
  id = "comp_h_z_temple_of_ahn_qiraj", name = "Temple of Ahn'Qiraj", faction = "Horde",
  subgroup = "Raids & Legendary", category = "dungeon", zone = "Temple of Ahn'Qiraj",
  minLevel = 60, maxLevel = 60,
  quests = {
    {8801,"C'Thun's Legacy",60,1,{"Eye of C'Thun",nil,0,0,"item"},{"Caelestrasz",nil,0,0},nil,"Take the Eye of C'Thun to Caelastrasz in the Temple of Ahn'Qiraj.",{rl=60,tg="RAID/ITEM DROP",si=21221}},
    {8579,"Mortal Champions",60,2,{"Kandrostrasz",nil,0,0},{"Kandrostrasz",nil,0,0},nil,nil,{rl=60,tg="ELITE",oc=1}},
    {8802,"The Savior of Kalimdor",60,2,{"Caelestrasz",nil,0,0},{"Anachronos","Tanaris",65.3,50.0},nil,"Take the Eye of C'Thun to Anachronos at the Caverns of Time.",{rl=60,tg="RAID",si=21221}},
  },
})

SLG:RegisterCompletionistZone({
  id = "comp_h_z_naxxramas", name = "Naxxramas", faction = "Horde",
  subgroup = "Raids & Legendary", category = "dungeon", zone = "Naxxramas",
  minLevel = 60, maxLevel = 60,
  quests = {
    {9233,"Omarion's Handbook",60,1,{"Omarion's Handbook",nil,0,0,"item"},{"Craftsman Wilhelm","Eastern Plaguelands",71.2,49.9},nil,"Take Omarion's Handbook to Craftsman Wilhelm at Light's Hope Chapel in the Eastern Plaguelands.",{rl=60,pq=9121,pz="The Dread Citadel - Naxxramas (Eastern Plaguelands)",tg="RAID/ITEM DROP",si=22719}},
    {9120,"The Fall of Kel'Thuzad",60,1,{"The Phylactery of Kel'Thuzad",nil,0,0,"item"},{"Father Inigo Montoy","Eastern Plaguelands",71.7,48.6},nil,"Take the Phylactery of Kel'Thuzad to Light's Hope Chapel in the Eastern Plaguelands.",{rl=60,pq=9121,pz="The Dread Citadel - Naxxramas (Eastern Plaguelands)",tg="RAID/ITEM DROP",si=22520}},
    {9033,"Echoes of War",60,2,{"Commander Eligor Dawnbringer","Eastern Plaguelands",71.7,48.6},{"Commander Eligor Dawnbringer","Eastern Plaguelands",71.7,48.6},nil,"Commander Eligor Dawnbringer at Light's Hope Chapel in the Eastern Plaguelands wants you to slay 5 Living Monstrosities, 5 Ston...",{rl=60,pq=9121,pz="The Dread Citadel - Naxxramas (Eastern Plaguelands)",tg="RAID",oc=4}},
    {9237,"Glacial Cloak",60,2,{"Craftsman Wilhelm","Eastern Plaguelands",71.2,49.9},{"Craftsman Wilhelm","Eastern Plaguelands",71.2,49.9},{{"Searing Gorge",58.0,27.7},{"Searing Gorge",31.0,40.8},{"Searing Gorge",26.4,75.4},{"Searing Gorge",53.0,70.9}},"Craftsman Wilhelm at Light's Hope Chapel in the Eastern Plaguelands wants 5 Frozen Runes, 4 Bolts of Runecloth, 2 Essences of W...",{rl=60,tg="RAID",oc=5}},
    {9229,"The Fate of Ramaladni",60,3,{"Korfax, Champion of the Light","Eastern Plaguelands",72.0,48.5},{"Korfax, Champion of the Light","Eastern Plaguelands",72.0,48.5},nil,"Enter Naxxramas and uncover the Fate of Ramaladni.",{rl=60,tg="RAID",oc=1}},
    {9232,"The Only Song I Know...",60,3,{"Craftsman Wilhelm","Eastern Plaguelands",71.2,49.9},{"Craftsman Wilhelm","Eastern Plaguelands",71.2,49.9},{{"Eastern Plaguelands",62.8,26.9},{"Eastern Plaguelands",44.0,41.0},{"Eastern Plaguelands",36.0,41.3},{"Eastern Plaguelands",54.9,68.8}},"Craftsman Wilhelm at Light's Hope Chapel in the Eastern Plaguelands wants you to bring him 2 Frozen Runes, 2 Essence of Water, ...",{rl=60,tg="RAID",oc=3}},
    {9230,"Ramaladni's Icy Grasp",60,4,{"Korfax, Champion of the Light","Eastern Plaguelands",72.0,48.5},{"Korfax, Champion of the Light","Eastern Plaguelands",72.0,48.5},{{"The Hinterlands",60.8,64.5},{"The Hinterlands",67.3,68.7},{"The Hinterlands",60.0,71.5},{"The Hinterlands",65.9,80.4}},"Korfax at Light's Hope Chapel in the Eastern Plaguelands wants you to bring him 1 Frozen Rune, 1 Blue Sapphire and 1 Arcanite Bar.",{rl=60,tg="RAID",oc=3}},
  },
})

SLG:RegisterCompletionistZone({
  id = "comp_h_neg_344", name = "Legendary Quests", faction = "Horde",
  subgroup = "Raids & Legendary", category = "dungeon", zone = "Legendary Quests",
  minLevel = 60, maxLevel = 60,
  quests = {
    {7785,"Examine the Vessel",60,1,{"Vessel of Rebirth","Silithus",21.7,8.6,"item"},{"Highlord Demitrian","Silithus",21.7,8.6},nil,"Examine the Vessel of Rebirth and return it to Highlord Demitrian.",{rl=60,tg="ITEM DROP",si=19016}},
    {7786,"Thunderaan the Windseeker",60,2,{"Highlord Demitrian","Silithus",21.7,8.6},{"Highlord Demitrian","Silithus",21.7,8.6},nil,"To free Thunderaan the Windseeker from his prison, you must present the right and left halves of the Bindings of the Windseeker...",{rl=60,tg="RAID",oc=4}},
    {7787,"Rise, Thunderfury!",60,3,{"Dormant Wind Kissed Blade",nil,0,0,"item"},{"Highlord Demitrian","Silithus",21.7,8.6},nil,"Present the Dormant Wind Kissed Blade to Highlord Demitrian.",{rl=60,tg="ITEM DROP",si=19018}},
  },
})

SLG:RegisterCompletionistZone({
  id = "comp_h_neg_1", name = "Epic & Nightmare Quests", faction = "Horde",
  subgroup = "Raids & Legendary", category = "dungeon", zone = "Epic & Nightmare Quests",
  minLevel = 60, maxLevel = 60,
  quests = {
    {8446,"Shrouded in Nightmare",60,1,{"Nightmare Engulfed Object","Duskwood",46.5,39.6,"item"},{"Keeper Remulos","Moonglade",36.2,41.8},nil,"Find someone capable of deciphering the meaning behind the Nightmare Engulfed Object.; Perhaps a druid of great power could ass...",{rl=60,tg="RAID/ITEM DROP",si=20644}},
    {8447,"Waking Legends",60,2,{"Keeper Remulos","Moonglade",36.2,41.8},{"Keeper Remulos","Moonglade",36.2,41.8},{{"Moonglade",40.0,48.6}},"Wait for Keeper Remulos at the Moonglade to cleanse the Nightmare Engulfed Object.",{rl=60,tg="RAID",oc=1}},
  },
})

SLG:RegisterCompletionistZone({
  id = "comp_h_z_city_of_dalaran", name = "City of Dalaran", faction = "Horde",
  subgroup = "Forever Dungeons", category = "dungeon", zone = "City of Dalaran",
  minLevel = 33, maxLevel = 33,
  quests = {
    {96987,"Opportunistic Education",33,1,{"Rexxie Copperclutch",nil,0,0},{"Rexxie Copperclutch",nil,0,0},nil,"Collect the Founding of Dalaran from the City of Dalaran for Rexxie Copperclutch near the sewer entrance.",{rl=27,rm=8589934770,oc=1}},
    {96984,"Heart of Disruption",33,2,{"Image of Archmage Modera","Silverpine Forest",68.6,45.1},{"Magus Wordeen Voidglare","Hillsbrad Foothills",61.6,20.9},nil,"Collect the Arcane Mote in the City of Dalaran for Magus Wordeen Voidglare in Tarren Mill.",{rl=27,rm=8589934770,ex={92458},pq=92434,pz="Blood in the Streets (Alterac Mountains)",tg="ELITE",si=277507,oc=1}},
    {96986,"The Grave Knight",33,3,{"Melisara","Hillsbrad Foothills",62.6,20.6},{"Melisara","Hillsbrad Foothills",62.6,20.6},nil,"Defeat Atrexis the Grave Knight in the City of Dalaran for Melisara in Tarren Mill.",{rl=27,rm=8589934770,tg="ELITE",oc=1}},
    {96988,"Source of Power",33,4,{"Doctor Martin Felben","Undercity",46.6,74.1},{"Doctor Martin Felben","Undercity",46.6,74.1},nil,"Collect 6 Cracked Sentry Cores in the City of Dalaran for Doctor Martin Felben in Undercity.",{rl=27,rm=8589934770,tg="ELITE",oc=1}},
  },
})

SLG:RegisterCompletionistZone({
  id = "comp_h_z_ruins_of_lordaeron", name = "Ruins of Lordaeron", faction = "Horde",
  subgroup = "Forever Dungeons", category = "dungeon", zone = "Ruins of Lordaeron",
  minLevel = 21, maxLevel = 22,
  quests = {
    {97288,"Unending Torment",21,1,{"Abominable Head",nil,0,0,"item"},{"Master Apothecary Faranell","Undercity",48.8,69.3},nil,"Deliver the Abominable Head to Master Apothecary Faranell within the Undercity.",{rl=15,rm=8589934770,tg="ITEM DROP",si=280438}},
    {95204,"Crest of Lordaeron",22,1,{"Crest of Lordaeron",nil,0,0,"item"},{"Oran Snakewrithe","Undercity",73.1,32.9},nil,"Bring the Crest of Lordaeron to Oran Snakewrithe in Undercity.",{rl=16,rm=8589934770,ex={95189},tg="ITEM DROP",si=275521}},
    {95216,"The New Plague",22,2,{"Theodore Griffs","Undercity",46.3,71.9},{"Theodore Griffs","Undercity",46.3,71.9},nil,"Collect the Highly Toxic Strain from Witherfang in Ruins of Lordaeron for Theodore Griffs in Undercity.",{rl=16,rm=8589934770,pq=451,pz="A Recipe For Death (Silverpine Forest)",tg="ELITE",oc=1}},
    {97289,"Unending Torment",21,2,{"Master Apothecary Faranell","Undercity",48.8,69.3},{"Unfinished Abomination","Undercity",45.9,61.7},nil,"Bring the Head of the Baron to the body of Othmar in the Undercity.",{rl=15,rm=8589934770,si=268518}},
    {97291,"Unending Torment",21,2,{"Master Apothecary Faranell","Undercity",48.8,69.3},{"Master Apothecary Faranell","Undercity",48.8,69.3},{{"Undercity",65.2,49.8},{"Undercity",54.0,49.3}},"Collect a Toxic Skullcap from Tawny Grisette in the Trade Quarter, Blisterweed near the Herbalism Trainer, and Essence of Agony...",{rl=15,rm=8589934770,pq=97290,pz="Unending Torment (Undercity)",oc=3}},
    {97292,"Unending Torment",21,3,{"Master Apothecary Faranell","Undercity",48.8,69.3},{"Master Apothecary Faranell","Undercity",48.8,69.3},{{"Undercity",46.0,61.9}},"Inject the Hissing Serum into the system above Othmar's body for Master Apothecary Faranell.",{rl=15,rm=8589934770,si=281327,oc=1}},
    {92421,"Light's Justice",22,4,{"Morbin Lightbane","Undercity",58.1,89.5},{"Morbin Lightbane","Undercity",58.1,89.5},nil,"Collect 25 Intact Limbs within The Ruins of Lordaeron for Morbin Lightbane in the Undercity.",{rl=16,rm=8589934770,tg="ELITE",oc=1}},
    {92422,"The Wrath of Rath'mael",22,5,{"Deathguard Kristof","Tirisfal Glades",65.2,60.2},{"Deathguard Kristof","Tirisfal Glades",65.2,60.2},nil,"Kill Rath'mael in the Ruins of Lordaeron for Deathguard Kristof in Brill.",{rl=16,rm=8589934770,pq=99156,pz="Rear Guard Patrol (Tirisfal Glades)",tg="ELITE",oc=1}},
    {92401,"A Frightened Request",22,6,{"Tabitha Heartweaver","Silverpine Forest",44.5,43.0},{"Tabitha Heartweaver","Silverpine Forest",44.5,43.0},nil,"Investigate the disappearance of Edward Heartweaver in the Ruins of Lordaeron.",{rl=16,rm=8589934770,oc=1}},
  },
})

SLG:RegisterCompletionistZone({
  id = "comp_h_z_excavation_site_wetlands", name = "Excavation Site: Wetlands", faction = "Horde",
  subgroup = "Forever Dungeons", category = "dungeon", zone = "Excavation Site: Wetlands",
  minLevel = 31, maxLevel = 31,
  quests = {
    {95664,"Elder Knowledge",31,1,{"Titan Relic",nil,0,0,"item"},{"Bashana Runetotem","Thunder Bluff",71.1,34.2},nil,"Take the Titan Relic to the Elder Rise in Thunder Bluff and look for someone who can tell you more about it.",{rl=25,rm=8589934770,tg="ELITE/ITEM DROP",oc=1}},
    {98823,"Earthen Echo",31,2,{"Bashana Runetotem","Thunder Bluff",71.1,34.2},{"Muln Earthfury","Mulgore",33.4,22.6},nil,"Bring the Titan Relic to Muln Earthfury at the Skywatcher Plateau in northwest Mulgore.",{rl=25,rm=8589934770,si=287958}},
    {95697,"Changing Tastes",31,3,{"Borstan","Orgrimmar",57.2,53.3},{"Borstan","Orgrimmar",57.2,53.3},nil,"Enter the Excavation Sites in the Wetlands and bring back Thicket Raptor Meat.",{rl=25,rm=8589934770,tg="ELITE",oc=1}},
    {95663,"Dragonmaw Rumors",31,4,{"Zaruk","Arathi Highlands",74.5,35.6},{"Deathstalker Agent","Wetlands",51.5,59.3},nil,"Travel to the Wetlands and meet the Deathstalker Agent in the hills above the Dragonmaw camp.",{rl=25,rm=8589934770}},
    {95682,"Open the Maw",31,5,{"Deathstalker Agent","Wetlands",51.5,59.3},{"Deathstalker Agent","Wetlands",51.5,59.3},nil,"Slay the Dragonmaw forces within the Excavation Site and return to the Deathstalker Agent outside with anything you recover.",{rl=25,rm=8589934770,tg="ELITE",oc=3}},
  },
})

SLG:RegisterCompletionistZone({
  id = "comp_h_z_the_hall_of_thanes", name = "The Hall of Thanes", faction = "Horde",
  subgroup = "Forever Dungeons", category = "dungeon", zone = "The Hall of Thanes",
  minLevel = 15, maxLevel = 15,
  quests = {
    {96395,"An Ancient Grudge",15,1,{"Ghostly Attendant",nil,0,0},{"Ghostly Attendant",nil,0,0},nil,"Put the spirit of Faldrim Anvilmar to rest and then return to the Ghostly Attendant in the Hall of Thanes.",{rl=10,tg="ELITE",oc=1}},
  },
})

SLG:RegisterCompletionistZone({
  id = "comp_h_z_the_drowned_city", name = "The Drowned City", faction = "Horde",
  subgroup = "Forever Dungeons", category = "dungeon", zone = "The Drowned City",
  minLevel = 38, maxLevel = 40,
  quests = {
    {95775,"The Drowned City",40,1,{"Kin'weelay","Stranglethorn Vale",32.3,27.7},{"Kin'weelay","Stranglethorn Vale",32.3,27.7},nil,"Use the hide and charcoal to create rubbings of the tablets found in the Drowned City.",{rl=34,rm=8589934770,pq=95770,pz="Locating the Lost City (Stranglethorn Vale)",oc=4}},
    {95776,"The Only Good Brinescale...",38,1,{"Commander Aggro'gosh","Stranglethorn Vale",32.2,28.9},{"Commander Aggro'gosh","Stranglethorn Vale",32.2,28.9},nil,"Slay Var'Taka in the Drowned City.",{rl=32,rm=8589934770,pq=95770,pz="Locating the Lost City (Stranglethorn Vale)",tg="ELITE",oc=1}},
    {95789,"Shady Saltseers",40,2,{"Krazek","Stranglethorn Vale",26.9,77.2},{"Krazek","Stranglethorn Vale",26.9,77.2},nil,"Collect 10 Voodoo Infused Artifacts from Saltseer pirates in the Drowned City.",{rl=34,tg="ELITE",oc=1}},
    {95791,"The Saltseer Captain",40,2,{"Krazek","Stranglethorn Vale",26.9,77.2},{"Krazek","Stranglethorn Vale",26.9,77.2},nil,"Slay 3 Saltseer Coroners and Captain Dreadrise in the Drowned City.",{rl=34,tg="ELITE",oc=2}},
    {96774,"Ancient Gurubashi Idol",40,3,{"Mazu'kon","Mulgore",32.5,20.7},{"Mazu'kon","Mulgore",32.5,20.7},nil,"Recover an Ancient Gurubashi Idol from the Drowned City.",{rl=34,rm=8589934770,tg="ELITE",oc=1}},
  },
})

SLG:RegisterCompletionistZone({
  id = "comp_h_z_blackmaw_hold", name = "Blackmaw Hold", faction = "Horde",
  subgroup = "Forever Dungeons", category = "dungeon", zone = "Blackmaw Hold",
  minLevel = 55, maxLevel = 60,
  quests = {
    {92070,"A Lost Memento",55,1,{"Feathered Charm Necklace","Azshara",35.1,24.1,"item"},{"Unele","Azshara",43.2,18.1},{{"Azshara",35.9,26.7},{"Azshara",39.2,34.0}},"Find the owner of the Feathered Charm Necklace.",{rl=49,tg="ELITE/ITEM DROP",oc=1}},
    {92066,"The Twin Bears",55,1,{"Lorekeeper Nok","Azshara",41.3,20.1},{"Lorekeeper Nok","Azshara",41.3,20.1},nil,"Find the Totem of Ursoc and the Totem of Ursol inside Blackmaw Hold. Then, return them to Lorekeeper Nok at Ursolan.",{rl=49,oc=2}},
    {92065,"Blackmaw Reclamation",60,1,{"Gatekeeper Rageroar","Azshara",42.3,20.1},{"Gatekeeper Rageroar","Azshara",42.3,20.1},nil,"Bring Varrox Bleakhoof's Head to Gatekeeper Rageroar at Ursolan.",{rl=54,tg="ELITE",oc=1}},
    {92069,"Claws That Rend, Tusks that Gore",58,2,{"Ogtinc","Azshara",42.4,42.6},{"Ogtinc","Azshara",42.4,42.6},nil,"Bring the Claws of the Great Bear and the Tusks of the Unbroken to Ogtinc, in Azshara.",{rl=52,tg="ELITE",oc=2}},
    {97327,"Blackmaw Pouches",60,2,{"Ekkal","Azshara",42.0,38.9},{"Ekkal","Azshara",42.0,38.9},{{"Azshara",35.3,24.5}},"Enter Blackmaw Hold and recover 5 Blackmaw Pouches for Ekkal at the Ruins of Eldarath in Azshara.",{rl=55,tg="ELITE",oc=1}},
    {96246,"Blackmaw Pouches",60,3,{"Ekkal","Azshara",42.0,38.9},{"Ekkal","Azshara",42.0,38.9},{{"Azshara",35.3,24.5}},nil,{rl=55,tg="ELITE",oc=1}},
    {92343,"Get to the Roots of It",55,4,{"Nara Wildmane","Thunder Bluff",75.7,31.6},{"Nara Wildmane","Thunder Bluff",75.7,31.6},nil,"Gather 10 Nordrassil Root Caps inside Blackmaw Hold for Nara Wildmane in Thunder Bluff.",{rl=49,rm=8589934770,pq=92345,pz="Beneath Nordrassil (Azshara)",oc=1}},
    {97198,"Blackmaw Magic",59,5,{"Muln Earthfury","Mulgore",33.4,22.6},{"Muln Earthfury","Mulgore",33.4,22.6},nil,"Recover a Blackmaw Ritual Totem from Blackmaw Hold.",{rl=53,rm=8589934770,tg="ELITE",oc=1}},
  },
})

SLG:RegisterCompletionistZone({
  id = "comp_h_z_alcaz_prison", name = "Alcaz Prison", faction = "Horde",
  subgroup = "Forever Dungeons", category = "dungeon", zone = "Alcaz Prison",
  minLevel = 53, maxLevel = 53,
  quests = {
    {96332,"A Little Payback",53,1,{"Sergeant Ulka","Dustwallow Marsh",70.3,18.9},{"Sergeant Ulka","Dustwallow Marsh",70.3,18.9},nil,"Enter the Alcaz Prison and slay 15 Strashasz Soldiers, 8 Strashaz Enchantresses, and bring the head of Tidemistress Ca'zass to ...",{rl=48,rm=8589934770,pq=95285,pz="Right Place, Wrong Time (Dustwallow Marsh)"}},
    {96334,"Blood Red Bandanas",53,1,{"Sergeant Ulka","Dustwallow Marsh",70.3,18.9},{"Eitrigg","Orgrimmar",34.3,39.4},nil,"Enter Alcaz Prison and collect 8 Blood Red Bandanas from the human guards there.",{rl=48,rm=8589934770,pq=95285,pz="Right Place, Wrong Time (Dustwallow Marsh)",tg="ELITE",oc=1}},
    {96376,"State Secrets",53,2,{"Nazgrel","Orgrimmar",32.3,35.8},{"Nazgrel","Orgrimmar",32.3,35.8},nil,nil,{rl=48,rm=8589934770,ex={96377,96379},oc=1}},
    {96379,"State Secrets",53,3,{"Rix Xizzix","Stranglethorn Vale",28.5,75.8},{"Rix Xizzix","Stranglethorn Vale",28.5,75.8},nil,nil,{rl=48,ex={96376,96377}}},
  },
})

SLG:RegisterCompletionistZone({
  id = "comp_h_z_krol_dok_stronghold", name = "Krol'dok Stronghold", faction = "Horde",
  subgroup = "Forever Dungeons", category = "dungeon", zone = "Krol'dok Stronghold",
  minLevel = 41, maxLevel = 45,
  quests = {
    {94973,"Krol'dok Moulding",41,1,{"Krol'dok Moulding",nil,0,0,"item"},{"Kreza Darkthorn","Riverglades",59.9,46.0},nil,"Find someone in Rog'mar who may know about the mould.",{rl=38,rm=8589934770,tg="ITEM DROP",si=267137}},
    {94972,"Tome of Twilight",44,2,{"Tran'gul","Riverglades",59.5,44.0},{"Tran'gul","Riverglades",59.5,44.0},nil,"Recover the Tome of Twilight from Krol'dok Stronghold.",{rl=39,rm=8589934770,pq=95278,pz="It Is Time, Brother... (Riverglades)",tg="ELITE",oc=1}},
    {94968,"Eye of Mugg",45,2,{"Krom'rosh","Riverglades",59.4,45.6},{"Krom'rosh","Riverglades",59.4,45.6},nil,"Infiltrate Krol'dok Stronghold and return to Krom'rosh with proof of their leader's demise.",{rl=40,rm=8589934770,pq=95278,pz="It Is Time, Brother... (Riverglades)",tg="ELITE",oc=1}},
    {94974,"Key Ingredients",41,2,{"Kreza Darkthorn","Riverglades",59.9,46.0},{"Kreza Darkthorn","Riverglades",59.9,46.0},{{"Elwynn Forest",41.2,69.9}},"Bring 4 Thick Leather and 12 Iron Bar to Kreza Darkthorn.",{rl=38,rm=8589934770,oc=2}},
    {94975,"A Token of Vengeance",42,3,{"Da'grosh","Riverglades",33.5,37.9},{"Da'grosh","Riverglades",33.5,37.9},nil,"Collect 15 Cultist Ears from the Twilight's Hammer in Krol'dok Stronghold.",{rl=38,rm=8589934770,pq=94768,pz="Bring Me His Head (Riverglades)",tg="ELITE",oc=1}},
  },
})

SLG:RegisterCompletionistZone({
  id = "comp_h_z_the_shaper_s_terrace", name = "The Shaper's Terrace", faction = "Horde",
  subgroup = "Forever Dungeons", category = "dungeon", zone = "The Shaper's Terrace",
  minLevel = 60, maxLevel = 60,
  quests = {
    {97049,"Essence of Seeping Slimes",60,1,{"Chemist Fuely","Undercity",47.5,73.3},{"Chemist Fuely","Undercity",47.5,73.3},nil,"Gather 8 Seeping Slime Essence in the Shaper's Terrace.",{rl=55,rm=8589934770,tg="ELITE",oc=1}},
    {95926,"The Dark Crystal",60,1,{"Master Apothecary Faranell","Undercity",48.8,69.3},{"Master Apothecary Faranell","Undercity",48.8,69.3},nil,"Gather a colorless Drained Crystal Fragment near the Achromatic Crystal in the Shaper's Terrace.",{rl=55,rm=8589934770,oc=1}},
    {95928,"Crystalline Elements",60,2,{"Mayena Earthseeker","Mulgore",35.0,22.1},{"Mayena Earthseeker","Mulgore",35.0,22.1},nil,"Bring Mayena Earthseeker a Moist Crystal, a Charged Crystal, a Noxious Crystal and a Fiery Crystal from Shaper's Terrace.",{rl=55,rm=8589934770,oc=4}},
  },
})
end)
