-- ============================================================================
-- Sharpie's Leveling Guide — Completionist_Alliance_Dungeons.lua
-- WoW Forever Completionist Pack (Alliance) — Level-Tiered Spatial TSP Loops
-- Copyright (c) 2026 SuperSharpie. All Rights Reserved.
-- ============================================================================

local _, SLG = ...
SLG:RegisterDeferredPack("Alliance", function()

SLG:RegisterCompletionistZone({
  id = "comp_a_z_the_deadmines", name = "The Deadmines", faction = "Alliance",
  subgroup = "Classic Dungeons", category = "dungeon", zone = "The Deadmines",
  minLevel = 17, maxLevel = 22,
  quests = {
    {166,"The Defias Brotherhood",22,1,{"Gryan Stoutmantle","Westfall",56.3,47.5},{"Gryan Stoutmantle","Westfall",56.3,47.5},nil,"Kill Edwin VanCleef and bring his head to Gryan Stoutmantle.",{rl=16,rm=4294967373,pq=155,pz="The Defias Brotherhood (Westfall)",tg="ELITE",oc=1}},
    {214,"Red Silk Bandanas",17,1,{"Scout Riell","Westfall",56.7,47.4},{"Scout Riell","Westfall",56.7,47.4},{{"Westfall",41.9,76.6}},"Scout Riell at the Sentinel Hill Tower wants you to bring her 10 Red Silk Bandanas.",{rl=14,rm=4294967373,pq=155,pz="The Defias Brotherhood (Westfall)",tg="ELITE",oc=1}},
    {92753,"Destruction in Deadmines",18,1,{"Alba Fairmoon","Westfall",52.5,53.0},{"Alba Fairmoon","Westfall",38.7,83.7},nil,"Find the forge hidden in the Deadmines, and plant the Extra-Destructive Explosives nearby. Then, meet up with Alba Fairmoon at ...",{rl=12,rm=4294967373,pq=92752,pz="Explosive Consultation (Westfall)",si=254553,oc=1}},
    {2040,"Underground Assault",20,2,{"Shoni the Shilent","Stormwind City",62.6,34.1},{"Shoni the Shilent","Stormwind City",62.6,34.1},nil,"Retrieve the Gnoam Sprecklesprocket from the Deadmines and return it to Shoni the Shilent in Stormwind.",{rl=15,rm=4294967373,tg="ELITE",oc=1}},
    {168,"Collecting Memories",18,2,{"Wilder Thistlenettle","Stormwind City",70.3,40.8},{"Wilder Thistlenettle","Stormwind City",70.3,40.8},{{"Westfall",41.6,81.7}},"Retrieve 4 Miners' Union Cards and return them to Wilder Thistlenettle in Stormwind.",{rl=14,rm=4294967373,tg="ELITE",oc=1}},
    {167,"Oh Brother. . .",20,2,{"Wilder Thistlenettle","Stormwind City",70.3,40.8},{"Wilder Thistlenettle","Stormwind City",70.3,40.8},{{"Westfall",42.2,82.6}},"Bring Foreman Thistlenettle's Explorers' League Badge to Wilder Thistlenettle in Stormwind.",{rl=15,rm=4294967373,tg="ELITE",oc=1}},
  },
})

SLG:RegisterCompletionistZone({
  id = "comp_a_z_wailing_caverns", name = "Wailing Caverns", faction = "Alliance",
  subgroup = "Classic Dungeons", category = "dungeon", zone = "Wailing Caverns",
  minLevel = 17, maxLevel = 26,
  quests = {
    {1487,"Deviate Eradication",21,1,{"Ebru","The Barrens",46.0,35.7},{"Ebru","The Barrens",46.0,35.7},nil,"Ebru in the Wailing Caverns wants you to kill 7 Deviate Ravagers, 7 Deviate Vipers, 7 Deviate Shamblers and 7 Deviate Dreadfangs.",{rl=15,tg="ELITE",oc=4}},
    {1486,"Deviate Hides",17,1,{"Nalpak","The Barrens",46.0,35.7},{"Nalpak","The Barrens",46.0,35.7},{{"The Barrens",47.5,34.1}},"Nalpak in the Wailing Caverns wants 20 Deviate Hides.",{rl=13,tg="ELITE",oc=1}},
    {1491,"Smart Drinks",18,2,{"Mebok Mizzyrix","The Barrens",62.4,37.6},{"Mebok Mizzyrix","The Barrens",62.4,37.6},{{"The Barrens",47.6,33.0}},"Bring 6 portions of Wailing Essence to Mebok Mizzyrix in Ratchet.",{rl=13,pq=865,pz="Raptor Horns (The Barrens)",tg="ELITE",oc=1}},
    {959,"Trouble at the Docks",18,2,{"Crane Operator Bigglefuzz","The Barrens",63.1,37.6},{"Crane Operator Bigglefuzz","The Barrens",63.1,37.6},{{"The Barrens",46.8,34.7}},"Crane Operator Bigglefuzz in Ratchet wants you to retrieve the bottle of 99-Year-Old Port from Mad Magglish who is hiding in th...",{rl=14,tg="ELITE",oc=1}},
    {6981,"The Glowing Shard",26,3,{"Glowing Shard",nil,0,0,"item"},{"Falla Sagewind","The Barrens",48.2,32.8},{{"The Barrens",63.0,37.2}},"Travel to Ratchet to find someone that can tell you more about the glowing shard.; Then, deliver the shard as you are directed.",{rl=20,tg="ITEM DROP",si=10441,oc=1}},
  },
})

SLG:RegisterCompletionistZone({
  id = "comp_a_z_blackfathom_deeps", name = "Blackfathom Deeps", faction = "Alliance",
  subgroup = "Classic Dungeons", category = "dungeon", zone = "Blackfathom Deeps",
  minLevel = 23, maxLevel = 27,
  quests = {
    {1200,"Blackfathom Villainy",27,1,{"Argent Guard Thaelrid",nil,0,0},{"Dawnwatcher Selgorm","Darnassus",56.2,24.4},nil,"Bring the head of Twilight Lord Kelris to Dawnwatcher Selgorm in Darnassus.",{rl=21,rm=4294967373,tg="ELITE",oc=1}},
    {1199,"Twilight Falls",25,2,{"Argent Guard Manados","Darnassus",55.2,24.0},{"Argent Guard Manados","Darnassus",55.2,24.0},nil,"Bring 10 Twilight Pendants to Argent Guard Manados in Darnassus.",{rl=20,rm=4294967373,tg="ELITE",oc=1}},
    {1198,"In Search of Thaelrid",24,2,{"Dawnwatcher Shaedlass","Darnassus",55.4,25.0},{"Argent Guard Thaelrid",nil,0,0},nil,"Seek out Argent Guard Thaelrid in Blackfathom Deeps.",{rl=18}},
    {1275,"Researching the Corruption",24,3,{"Gershala Nightwhisper","Darkshore",38.3,43.0},{"Gershala Nightwhisper","Darkshore",38.3,43.0},{{"Darkshore",32.1,93.1}},"Gershala Nightwhisper in Auberdine wants 8 Corrupt Brain stems.",{rl=18,rm=4294967373,tg="ELITE",oc=1}},
    {971,"Knowledge in the Deeps",23,4,{"Gerrig Bonegrip","Ironforge",50.8,5.6},{"Gerrig Bonegrip","Ironforge",50.8,5.6},nil,"Bring the Lorgalis Manuscript to Gerrig Bonegrip in the Forlorn Cavern in Ironforge.",{rl=18,rm=4294967373,oc=1}},
  },
})

SLG:RegisterCompletionistZone({
  id = "comp_a_z_the_stockade", name = "The Stockade", faction = "Alliance",
  subgroup = "Classic Dungeons", category = "dungeon", zone = "The Stockade",
  minLevel = 25, maxLevel = 29,
  quests = {
    {386,"What Comes Around...",25,1,{"Guard Berton","Redridge Mountains",21.2,46.6},{"Guard Berton","Redridge Mountains",21.2,46.6},nil,"Bring the head of Targorr the Dread to Guard Berton in Lakeshire.",{rl=22,rm=4294967373,tg="ELITE",oc=1}},
    {387,"Quell The Uprising",26,2,{"Warden Thelwater","Stormwind City",51.5,69.4},{"Warden Thelwater","Stormwind City",51.5,69.4},nil,"Warden Thelwater of Stormwind wants you to kill 10 Defias Prisoners, 8 Defias Convicts, and 8 Defias Insurgents in The Stockade.",{rl=22,rm=4294967373,tg="ELITE",oc=3}},
    {391,"The Stockade Riots",29,2,{"Warden Thelwater","Stormwind City",51.5,69.4},{"Warden Thelwater","Stormwind City",51.5,69.4},nil,"Kill Bazil Thredd and bring his head back to Warden Thelwater at the Stockade.",{rl=23,rm=4294967373,pq=389,pz="Bazil Thredd (Stormwind City)",tg="ELITE",oc=1}},
    {388,"The Color of Blood",26,3,{"Nikova Raskol","Stormwind City",76.4,63.7},{"Nikova Raskol","Stormwind City",76.4,63.7},nil,"Nikova Raskol of Stormwind wants you to collect 10 Red Wool Bandanas.",{rl=22,rm=4294967373,tg="ELITE",oc=1}},
    {377,"Crime and Punishment",26,4,{"Councilman Millstipe","Duskwood",71.9,47.8},{"Councilman Millstipe","Duskwood",71.9,47.8},nil,"Councilman Millstipe of Darkshire wants you to bring him the hand of Dextren Ward.",{rl=22,rm=4294967373,tg="ELITE",oc=1}},
    {378,"The Fury Runs Deep",27,5,{"Motley Garmason","Wetlands",49.7,18.2},{"Motley Garmason","Wetlands",49.7,18.2},nil,"Motley Garmason wants Kam Deepfury's head brought to him at Dun Modr.",{rl=22,rm=4294967373,pq=303,pz="The Dark Iron War (Wetlands)",tg="ELITE",oc=1}},
  },
})

SLG:RegisterCompletionistZone({
  id = "comp_a_z_gnomeregan", name = "Gnomeregan", faction = "Alliance",
  subgroup = "Classic Dungeons", category = "dungeon", zone = "Gnomeregan",
  minLevel = 26, maxLevel = 34,
  quests = {
    {2945,"Grime-Encrusted Ring",34,1,{"Grime-Encrusted Ring",nil,0,0,"item"},{"The Sparklematic 5200",nil,0,0,"obj"},nil,"Figure out a way to remove the grime from the Grime-Encrusted Ring.",{rl=28,tg="ITEM DROP",si=9326}},
    {2904,"A Fine Mess",30,2,{"Kernobee",nil,0,0},{"Scooty","Stranglethorn Vale",27.6,77.5},nil,"Escort Kernobee to the Clockwerk Run exit and then report to Scooty in Booty Bay.",{rl=24,oc=1}},
    {2951,"The Sparklematic 5200!",30,2,{"The Sparklematic 5200",nil,0,0,"obj"},{"The Sparklematic 5200",nil,0,0,"obj"},{{"Dun Morogh",20.9,36.0},{"Dun Morogh",18.1,39.2}},"Insert a Grime-Encrusted Item into the Sparklematic 5200, and be sure to have three silver coins to start the machine.",{rl=25,ex={4601,4602},tg="ELITE",oc=1}},
    {4601,"The Sparklematic 5200!",30,2,{"The Sparklematic 5200",nil,0,0,"obj"},{"The Sparklematic 5200",nil,0,0,"obj"},{{"Dun Morogh",18.1,39.2},{"Dun Morogh",20.9,36.0}},"Insert a Grime-Encrusted Item into the Sparklematic 5200, and be sure to have three silver coins to start the machine.",{rl=25,ex={2951,4602},tg="ELITE",oc=1}},
    {4602,"The Sparklematic 5200!",30,2,{"The Sparklematic 5200",nil,0,0,"obj"},{"The Sparklematic 5200",nil,0,0,"obj"},{{"Dun Morogh",20.9,36.0},{"Dun Morogh",18.1,39.2}},"Insert a Grime-Encrusted Item into the Sparklematic 5200, and be sure to have three silver coins to start the machine.",{rl=25,ex={2951,4601},tg="ELITE",oc=1}},
    {2947,"Return of the Ring",34,2,{"The Sparklematic 5200",nil,0,0,"obj"},{"Talvash del Kissel","Ironforge",36.4,3.6},nil,"You may either keep the ring, or you may find the person responsible for the imprint and engravings on the inside of the band.",{rl=28,rm=4294967373,si=9362}},
    {2929,"The Grand Betrayal",35,3,{"High Tinker Mekkatorque","Ironforge",68.8,49.0},{"High Tinker Mekkatorque","Ironforge",68.8,49.0},nil,"Venture to Gnomeregan and kill Mekgineer Thermaplugg. Return to High Tinker Mekkatorque when the task is complete.",{rl=29,rm=4294967373,tg="ELITE",oc=1}},
    {2930,"Data Rescue",30,3,{"Master Mechanic Castpipe","Ironforge",69.8,48.1},{"Master Mechanic Castpipe","Ironforge",69.8,48.1},nil,"Bring a Prismatic Punch Card to Master Mechanic Castpipe in Ironforge.",{rl=25,rm=4294967373,oc=1}},
    {2924,"Essential Artificials",30,3,{"Klockmort Spannerspan","Ironforge",67.9,46.1},{"Klockmort Spannerspan","Ironforge",67.9,46.1},nil,"Bring 12 Essential Artificials to Klockmort Spannerspan in Ironforge.",{rl=24,rm=4294967373,oc=1}},
    {2927,"The Day After",27,3,{"Gnoarn","Ironforge",69.2,50.5},{"Ozzie Togglevolt","Dun Morogh",45.9,49.4},nil,"Speak with Ozzie Togglevolt in Kharanos.",{rl=21,rm=4294967373,ex={2926}}},
    {2922,"Save Techbot's Brain!",26,3,{"Tinkmaster Overspark","Ironforge",69.5,50.3},{"Tinkmaster Overspark","Ironforge",69.5,50.3},{{"Dun Morogh",19.8,31.9}},"Bring Techbot's Memory Core to Tinkmaster Overspark in Ironforge.",{rl=20,rm=4294967373,tg="ELITE",oc=1}},
    {2952,"The Sparklematic 5200!",30,4,{"The Sparklematic 5200",nil,0,0,"obj"},{"The Sparklematic 5200",nil,0,0,"obj"},nil,nil,{rl=25,ex={4605,4606}}},
    {4605,"The Sparklematic 5200!",30,4,{"The Sparklematic 5200",nil,0,0,"obj"},{"The Sparklematic 5200",nil,0,0,"obj"},nil,nil,{rl=25,ex={2952,4606}}},
    {4606,"The Sparklematic 5200!",30,4,{"The Sparklematic 5200",nil,0,0,"obj"},{"The Sparklematic 5200",nil,0,0,"obj"},nil,nil,{rl=25,ex={2952,4605}}},
    {2923,"Tinkmaster Overspark",26,5,{"Brother Sarno","Stormwind City",51.0,48.4},{"Tinkmaster Overspark","Ironforge",69.5,50.3},nil,"Speak with Tinkmaster Overspark in Ironforge.",{rl=20,rm=4294967373,ex={2922}}},
    {2926,"Gnogaine",27,6,{"Ozzie Togglevolt","Dun Morogh",45.9,49.4},{"Ozzie Togglevolt","Dun Morogh",45.9,49.4},{{"Dun Morogh",20.9,36.0}},"Use the Empty Leaden Collection Phial on Irradiated Invaders or Irradiated Pillagers to collect radioactive fallout. Once it is...",{rl=21,rm=4294967373,tg="ELITE",si=9283,oc=1}},
    {2962,"The Only Cure is More Green Glow",30,7,{"Ozzie Togglevolt","Dun Morogh",45.9,49.4},{"Ozzie Togglevolt","Dun Morogh",45.9,49.4},nil,"Travel to Gnomeregan and bring back High Potency Radioactive Fallout. Be warned, the fallout is unstable and will collapse rath...",{rl=24,rm=4294967373,tg="ELITE",si=9364,oc=1}},
    {2931,"Castpipe's Task",28,8,{"Gaxim Rustfizzle","Stonetalon Mountains",59.5,67.2},{"Master Mechanic Castpipe","Ironforge",69.8,48.1},nil,"Speak with Master Mechanic Castpipe in Ironforge.",{rl=25,rm=4294967373,ex={2930}}},
    {2925,"Klockmort's Essentials",30,9,{"Mathiel","Darnassus",59.5,45.4},{"Klockmort Spannerspan","Ironforge",67.9,46.1},nil,"Speak with Klockmort Spannerspan in Ironforge.",{rl=24,rm=4294967373,ex={2924}}},
    {2928,"Gyrodrillmatic Excavationators",30,10,{"Shoni the Shilent","Stormwind City",62.6,34.1},{"Shoni the Shilent","Stormwind City",62.6,34.1},{{"Dun Morogh",20.9,36.0},{"Dun Morogh",18.1,39.2}},"Bring twenty-four Robo-mechanical Guts to Shoni in Stormwind.",{rl=24,rm=4294967373,tg="ELITE",oc=1}},
  },
})

SLG:RegisterCompletionistZone({
  id = "comp_a_z_razorfen_kraul", name = "Razorfen Kraul", faction = "Alliance",
  subgroup = "Classic Dungeons", category = "dungeon", zone = "Razorfen Kraul",
  minLevel = 26, maxLevel = 34,
  quests = {
    {1144,"Willix the Importer",30,1,{"Willix the Importer",nil,0,0},{"Willix the Importer",nil,0,0},nil,"Escort Willix the Importer out of Razorfen Kraul.",{rl=24,oc=1}},
    {1142,"Mortality Wanes",30,1,{"Heralath Fallowbrook",nil,0,0},{"Treshala Fallowbrook","Darnassus",69.5,67.8},nil,"Find and return Treshala's Pendant to Treshala Fallowbrook in Darnassus.",{rl=25,rm=4294967373,tg="ELITE",oc=1}},
    {1221,"Blueleaf Tubers",26,2,{"Mebok Mizzyrix","The Barrens",62.4,37.6},{"Mebok Mizzyrix","The Barrens",62.4,37.6},{{"The Barrens",62.3,37.6}},"Grab a Crate with Holes.; Grab a Snufflenose Command Stick.; Grab and read the Snufflenose Owner's Manual.; In Razorfen Kraul, ...",{rl=20,si=6684,oc=4}},
    {1101,"The Crone of the Kraul",34,3,{"Falfindel Waywarder","Feralas",89.6,46.6},{"Falfindel Waywarder","Feralas",89.6,46.6},nil,"Bring Razorflank's Medallion to Falfindel Waywarder in Thalanaar.",{rl=29,rm=4294967373,pq=1100,pz="Lonebrow's Journal (Thousand Needles)",tg="ELITE",oc=1}},
  },
})

SLG:RegisterCompletionistZone({
  id = "comp_a_z_scarlet_monastery", name = "Scarlet Monastery", faction = "Alliance",
  subgroup = "Classic Dungeons", category = "dungeon", zone = "Scarlet Monastery",
  minLevel = 38, maxLevel = 40,
  quests = {
    {1050,"Mythology of the Titans",38,1,{"Librarian Mae Paledust","Ironforge",75.0,12.5},{"Librarian Mae Paledust","Ironforge",75.0,12.5},nil,"Retrieve Mythology of the Titans from the Monastery and bring it to Librarian Mae Paledust in Ironforge.",{rl=32,rm=4294967373,oc=1}},
    {1053,"In the Name of the Light",40,2,{"Raleigh the Devout","Hillsbrad Foothills",51.5,58.4},{"Raleigh the Devout","Hillsbrad Foothills",51.5,58.4},nil,"Kill High Inquisitor Whitemane, Scarlet Commander Mograine, Herod, the Scarlet Champion and Houndmaster Loksey and then report ...",{rl=34,rm=4294967373,pq=1052,pz="Down the Scarlet Path (Desolace)",tg="ELITE",oc=4}},
    {96800,"Past Due",38,3,{"Magus Olvek","Alterac Mountains",9.5,62.2},{"Magus Olvek","Alterac Mountains",9.5,62.2},nil,"Retrieve the book The Lost Magic of the Runemasters from the Scarlet Monastery.",{rl=32,rm=4294967373,oc=1}},
  },
})

SLG:RegisterCompletionistZone({
  id = "comp_a_z_razorfen_downs", name = "Razorfen Downs", faction = "Alliance",
  subgroup = "Classic Dungeons", category = "dungeon", zone = "Razorfen Downs",
  minLevel = 35, maxLevel = 45,
  quests = {
    {3523,"Scourge of the Downs",37,1,{"Belnistrasz",nil,0,0},{"Belnistrasz",nil,0,0},nil,"If you agree to aid Belnistrasz, speak with him again and hand the Oathstone he gave you back to him.",{rl=32,si=10682}},
    {3525,"Extinguishing the Idol",37,2,{"Belnistrasz",nil,0,0},{"Belnistrasz's Brazier",nil,0,0,"obj"},{{"The Barrens",50.9,92.9}},"Escort Belnistrasz to the Quilboar's idol in Razorfen Downs.; Protect Belnistrasz while he performs the ritual to shut down the...",{rl=32,oc=1}},
    {6626,"A Host of Evil",35,3,{"Myriam Moonsinger","The Barrens",49.0,94.9},{"Myriam Moonsinger","The Barrens",49.0,94.9},{{"The Barrens",47.9,90.7},{"The Barrens",48.6,95.6}},"Kill 8 Razorfen Battleguard, 8 Razorfen Thornweavers, and 8 Death's Head Cultists and return to Myriam Moonsinger near the entr...",{rl=29,tg="ELITE",oc=3}},
    {96773,"The Coldbringer's Eye",41,4,{"Archmage Lan'dalock","Alterac Mountains",15.3,73.9},{"Archmage Lan'dalock","Alterac Mountains",15.3,73.9},nil,"Recover The Coldbringer's Eye from Razorfen Downs.",{rl=35,rm=4294967373,oc=1}},
    {3636,"Bring the Light",42,5,{"Archbishop Benedictus","Stormwind City",50.3,45.5},{"Archbishop Benedictus","Stormwind City",50.3,45.5},nil,"Archbishop Bendictus wants you to slay Amnennar the Coldbringer in Razorfen Downs.",{rl=39,rm=4294967373,tg="ELITE",oc=1}},
    {93604,"Agamaggan's Blood",45,6,{"Kog'thug the Brave","Shen'dralas",72.7,31.2},{"Kog'thug the Brave","Shen'dralas",72.7,31.2},{{"The Barrens",48.9,93.4}},"Venture to Razorfen Downs and acquire Virulent Blood of Agamaggan, then return it to Kog'thug the Brave at Bristleback Retreat ...",{rl=39,pq=93601,pz="Passing the Blame (Shen'dralas)",tg="ELITE",oc=1}},
  },
})

SLG:RegisterCompletionistZone({
  id = "comp_a_z_uldaman", name = "Uldaman", faction = "Alliance",
  subgroup = "Classic Dungeons", category = "dungeon", zone = "Uldaman",
  minLevel = 35, maxLevel = 45,
  quests = {
    {2240,"The Hidden Chamber",40,1,{"Baelog",nil,0,0},{"Prospector Stormpike","Ironforge",74.6,11.7},nil,"Read Baelog's Journal, explore the hidden chamber, then report to Prospector Stormpike.",{rl=35,rm=4294967373,oc=1}},
    {2398,"The Lost Dwarves",40,2,{"Prospector Stormpike","Ironforge",74.6,11.7},{"Baelog",nil,0,0},nil,"Find Baelog in Uldaman.",{rl=35,rm=4294967373,ex={2240}}},
    {721,"A Sign of Hope",35,3,{"Prospector Ryedol","Badlands",53.4,43.4},{"Hammertoe Grez","Badlands",37.9,10.6},nil,"Find Hammertoe Grez in Uldaman.",{rl=35,rm=4294967373,pq=720,pz="A Sign of Hope (Badlands)"}},
    {2418,"Power Stones",36,4,{"Rigglefuzz","Badlands",42.4,52.9},{"Rigglefuzz","Badlands",42.4,52.9},{{"Badlands",48.0,12.4},{"Badlands",50.2,33.4}},"Bring 8 Dentrium Power Stones and 8 An'Alleum Power Stones to Rigglefuzz in the Badlands.",{rl=30,tg="ELITE",oc=2}},
    {709,"Solution to Doom",40,5,{"Theldurin the Lost","Badlands",51.2,76.8},{"Theldurin the Lost","Badlands",51.2,76.8},{{"Badlands",39.3,18.8}},"Bring the Tablet of Ryun'eh to Theldurin the Lost.",{rl=34,oc=1}},
    {722,"Amulet of Secrets",40,6,{"Hammertoe Grez","Badlands",37.9,10.6},{"Hammertoe Grez","Badlands",37.9,10.6},{{"Badlands",39.0,19.7}},"Find Hammertoe's Amulet and return it to him in Uldaman.",{rl=35,rm=4294967373,tg="ELITE",oc=1}},
    {2198,"The Shattered Necklace",41,6,{"Shattered Necklace","Badlands",50.4,15.0,"item"},{"Talvash del Kissel","Ironforge",36.4,3.6},nil,"Search for the original creator of the shattered necklace to learn of its potential value.",{rl=37,rm=4294967373,tg="ITEM DROP",si=7666}},
    {2199,"Lore for a Price",41,7,{"Talvash del Kissel","Ironforge",36.4,3.6},{"Talvash del Kissel","Ironforge",36.4,3.6},{{"Hillsbrad Foothills",36.6,39.7},{"Hillsbrad Foothills",29.9,41.6}},"Bring five silver bars to Talvash del Kissel in Ironforge.",{rl=37,rm=4294967373,oc=1}},
    {2200,"Back to Uldaman",42,8,{"Talvash del Kissel","Ironforge",36.4,3.6},{"Remains of a Paladin",nil,0,0},nil,"Search for clues as to the current disposition of Talvash's necklace within Uldaman. The slain paladin he mentioned was the per...",{rl=37,rm=4294967373,si=7667}},
    {2201,"Find the Gems",43,9,{"Remains of a Paladin",nil,0,0},{"Talvash's Scrying Bowl",nil,0,0,"obj"},nil,"Find the ruby, sapphire, and topaz that are scattered throughout Uldaman. Once acquired, contact Talvash del Kissel remotely by...",{rl=37,rm=4294967373,tg="ELITE",si=7668,oc=3}},
    {704,"Agmond's Fate",38,10,{"Prospector Ironband","Loch Modan",65.9,65.6},{"Prospector Ironband","Loch Modan",65.9,65.6},{{"Badlands",41.0,16.0},{"Badlands",42.8,9.9},{"Badlands",33.2,13.8},{"Badlands",34.1,18.5}},"Bring 4 Carved Stone Urns to Prospector Ironband in Loch Modan.",{rl=32,rm=4294967373,pq=739,pz="Murdaloc (Badlands)",oc=1}},
    {17,"Uldaman Reagent Run",42,11,{"Ghak Healtouch","Loch Modan",37.1,49.4},{"Ghak Healtouch","Loch Modan",37.1,49.4},{{"Loch Modan",37.0,90.0}},"Bring 12 Magenta Fungus Caps to Ghak Healtouch in Thelsamar.",{rl=38,rm=4294967373,pq=2500,pz="Badlands Reagent Run (Loch Modan)",oc=1}},
    {2278,"The Platinum Discs",47,12,{"The Discs of Norgannon",nil,0,0,"obj"},{"The Discs of Norgannon",nil,0,0,"obj"},nil,"Speak with stone watcher and learn what ancient lore it keeps. Once you have learned what lore it has to offer, activate the Di...",{rl=41,oc=1}},
    {2204,"Restoring the Necklace",44,12,{"Talvash's Scrying Bowl",nil,0,0,"obj"},{"Talvash del Kissel","Ironforge",36.4,3.6},nil,"Obtain a power source from the most powerful construct you can find in Uldaman, and deliver it to Talvash del Kissel in Ironforge.",{rl=38,rm=4294967373,tg="ELITE",oc=1}},
    {2361,"Restoring the Necklace",44,13,{"Talvash del Kissel","Ironforge",36.4,3.6},{"Talvash del Kissel","Ironforge",36.4,3.6},nil,nil,{rl=38,rm=4294967373}},
    {1139,"The Lost Tablets of Will",45,14,{"Advisor Belgrum","Ironforge",77.3,9.7},{"Advisor Belgrum","Ironforge",77.3,9.7},nil,"Find the Tablet of Will, and return them to Advisor Belgrum in Ironforge.",{rl=39,rm=4294967373,pq=762,pz="An Ambassador of Evil (Badlands)",oc=1}},
    {1360,"Reclaimed Treasures",43,14,{"Krom Stoutarm","Ironforge",74.2,9.4},{"Krom Stoutarm","Ironforge",74.2,9.4},{{"Badlands",35.6,23.5}},"Get Krom Stoutarm's treasured possession from his chest in the North Common Hall of Uldaman, and bring it to him in Ironforge.",{rl=37,rm=4294967373,oc=1}},
    {2279,"The Platinum Discs",47,15,{"The Discs of Norgannon",nil,0,0,"obj"},{"High Explorer Magellas","Ironforge",69.9,18.6},nil,"Take the miniature version of the Discs of Norgannon to the Explorers' League in Ironforge.",{rl=41,rm=4294967373,si=6064}},
  },
})

SLG:RegisterCompletionistZone({
  id = "comp_a_z_zul_farrak", name = "Zul'Farrak", faction = "Alliance",
  subgroup = "Classic Dungeons", category = "dungeon", zone = "Zul'Farrak",
  minLevel = 45, maxLevel = 47,
  quests = {
    {2864,"Tran'rek",45,1,{"Krazek","Stranglethorn Vale",26.9,77.2},{"Tran'rek","Tanaris",51.6,26.8},nil,"Speak with Tran'rek in Gadgetzan.",{rl=40,ex={2865}}},
    {3042,"Troll Temper",45,2,{"Trenton Lighthammer","Tanaris",51.4,28.8},{"Trenton Lighthammer","Tanaris",51.4,28.8},nil,"Bring 20 Vials of Troll Temper to Trenton Lighthammer in Gadgetzan.",{rl=40,tg="ELITE",oc=1}},
    {2768,"Divino-matic Rod",47,2,{"Chief Engineer Bilgewhizzle","Tanaris",52.5,28.5},{"Chief Engineer Bilgewhizzle","Tanaris",52.5,28.5},nil,"Bring the Divino-matic Rod to Chief Engineer Bilgewhizzle in Gadgetzan.",{rl=41,tg="ELITE",oc=1}},
    {2865,"Scarab Shells",45,2,{"Tran'rek","Tanaris",51.6,26.8},{"Tran'rek","Tanaris",51.6,26.8},nil,"Bring 5 Uncracked Scarab Shells to Tran'rek in Gadgetzan.",{rl=40,oc=1}},
    {3527,"The Prophecy of Mosh'aru",47,3,{"Yeh'kinya","Tanaris",67.0,22.4},{"Yeh'kinya","Tanaris",67.0,22.4},nil,"Bring the First and Second Mosh'aru Tablets to Yeh'kinya in Tanaris.",{rl=41,pq=3520,pz="Screecher Spirits (Tanaris)",tg="ELITE",oc=2}},
    {2991,"Nekrum's Medallion",47,4,{"Thadius Grimshade","Blasted Lands",66.9,19.5},{"Thadius Grimshade","Blasted Lands",66.9,19.5},nil,"Bring Nekrum's Medallion to Thadius Grimshade in the Blasted Lands.",{rl=41,rm=4294967373,pq=2990,pz="Thadius Grimshade (The Hinterlands)",tg="ELITE",oc=1}},
    {2861,"Tabetha's Task",46,5,{"Anastasia Hartwell","Undercity",85.1,10.0},{"Tabetha","Dustwallow Marsh",46.1,57.1},nil,"Speak with Tabetha in Dustwallow Marsh.",{rl=40,ex={2846}}},
    {2846,"Tiara of the Deep",46,6,{"Tabetha","Dustwallow Marsh",46.1,57.1},{"Tabetha","Dustwallow Marsh",46.1,57.1},nil,"Bring the Tiara of the Deep to Tabetha in Dustwallow Marsh.",{rl=40,tg="ELITE",oc=1}},
    {96770,"The Witch Doctor's Head",46,7,{"Archmage Lan'dalock","Alterac Mountains",15.3,73.9},{"Archmage Lan'dalock","Alterac Mountains",15.3,73.9},nil,"Slay Witch Doctor Zum'rah and bring Zum'rah's Head to Archmage Lan'dalock in Dalaran.",{rl=40,rm=4294967373,tg="ELITE",oc=1}},
    {2770,"Gahz'rilla",50,8,{"Wizzle Brassbolts","Thousand Needles",78.1,77.1},{"Wizzle Brassbolts","Thousand Needles",78.1,77.1},nil,"Bring Gahz'rilla's Electrified Scale to Wizzle Brassbolts in the Shimmering Flats.",{rl=44,tg="ELITE",oc=1}},
  },
})

SLG:RegisterCompletionistZone({
  id = "comp_a_z_maraudon", name = "Maraudon", faction = "Alliance",
  subgroup = "Classic Dungeons", category = "dungeon", zone = "Maraudon",
  minLevel = 42, maxLevel = 51,
  quests = {
    {7070,"Shadowshard Fragments",42,1,{"Archmage Tervosh","Dustwallow Marsh",66.4,49.3},{"Archmage Tervosh","Dustwallow Marsh",66.4,49.3},{{"Desolace",28.1,55.6}},"Collect 10 Shadowshard Fragments from Maraudon and return them to Archmage Tervosh in Theramore on the coast of Dustwallow Marsh.",{rl=39,rm=4294967373,ex={7068},tg="ELITE",oc=1}},
    {7066,"Seed of Life",51,2,{"Zaetar's Spirit",nil,0,0},{"Keeper Remulos","Moonglade",36.2,41.8},nil,"Seek out Remulos in Moonglade and give him the Seed of Life.",{rl=45,si=17760}},
    {7028,"Twisted Evils",47,3,{"Willow","Desolace",62.2,39.6},{"Willow","Desolace",62.2,39.6},{{"Desolace",30.4,60.2}},"Collect 15 Theradric Crystal Carvings for Willow in Desolace.",{rl=41,tg="ELITE",oc=1}},
    {7065,"Corruption of Earth and Seed",51,4,{"Keeper Marandis","Desolace",63.8,10.7},{"Keeper Marandis","Desolace",63.8,10.7},nil,"Slay Princess Theradras and return to Keeper Marandis at Nijel's Point in Desolace.",{rl=45,rm=4294967373,ex={7064},tg="ELITE",oc=1}},
    {7041,"Vyletongue Corruption",47,4,{"Talendria","Desolace",68.5,8.9},{"Talendria","Desolace",68.5,8.9},{{"Desolace",33.2,65.7}},"Fill the Coated Cerulean Vial at the orange crystal pool in Maraudon.; Use the Filled Cerulean Vial on the Vylestem Vines to fo...",{rl=41,rm=4294967373,ex={7029},si=17693,oc=2}},
    {7044,"Legends of Maraudon",49,5,{"Cavindra","Desolace",31.9,63.8},{"Celebras the Redeemed",nil,0,0},nil,"Recover the two parts of the Scepter of Celebras: the Celebrian Rod and the Celebrian Diamond.; Find a way to speak with Celebras.",{rl=43,tg="ELITE",oc=2}},
    {7046,"The Scepter of Celebras",49,6,{"Celebras the Redeemed",nil,0,0},{"Celebras the Redeemed",nil,0,0},nil,"Assist Celebras the Redeemed while he creates the Scepter of Celebras.; Speak with him when the ritual is complete.",{rl=43,oc=1}},
    {7067,"The Pariah's Instructions",48,7,{"Centaur Pariah","Desolace",50.4,86.7},{"Centaur Pariah","Desolace",50.4,86.7},nil,"Read the Pariah's Instructions. Afterwards, obtain the Amulet of Union from Maraudon and return it to the Centaur Pariah in sou...",{rl=42,si=17781,oc=1}},
    {93404,"Rot and Regret",49,8,{"Woodwyrd","Shen'dralas",69.7,71.8},{"Woodwyrd","Shen'dralas",69.7,71.8},{{"Shen'dralas",69.7,71.8}},"Venture to Maraudon and recover a Vial of Earth Song Water and return it to Woodwyrd at the Forlorn Gardens in Desolace.",{rl=43,pq=93594,pz="Word of the Woods (Shen'dralas)",tg="ELITE",oc=2}},
  },
})

SLG:RegisterCompletionistZone({
  id = "comp_a_z_sunken_temple", name = "Sunken Temple", faction = "Alliance",
  subgroup = "Classic Dungeons", category = "dungeon", zone = "Sunken Temple",
  minLevel = 50, maxLevel = 60,
  quests = {
    {3373,"The Essence of Eranikus",55,1,{"Essence of Eranikus",nil,0,0,"item"},{"Essence Font",nil,0,0,"obj"},nil,"Place the Essence of Eranikus in the Essence Font located in this lair in the Sunken Temple.",{rl=49,tg="ITEM DROP",si=10454}},
    {3446,"Into the Depths",51,2,{"Marvon Rivetseeker","Tanaris",52.7,45.9},{"Altar of Hakkar",nil,0,0,"obj"},nil,"Find the Altar of Hakkar in the Sunken Temple in Swamp of Sorrows.",{rl=46,pq=3444,pz="The Stone Circle (Tanaris)",si=10466}},
    {3447,"Secret of the Circle",51,2,{"Marvon Rivetseeker","Tanaris",52.7,45.9},{"Idol of Hakkar",nil,0,0,"obj"},nil,"Travel into the Sunken Temple and discover the secret hidden in the circle of statues.",{rl=46,pq=3444,pz="The Stone Circle (Tanaris)"}},
    {1475,"Into The Temple of Atal'Hakkar",50,3,{"Brohann Caskbelly","Stormwind City",69.5,40.4},{"Brohann Caskbelly","Stormwind City",69.5,40.4},{{"Swamp of Sorrows",74.8,46.7}},"Gather 10 Atal'ai Tablets for Brohann Caskbelly in Stormwind.",{rl=44,rm=4294967373,pq=1469,pz="Rhapsody's Tale (The Hinterlands)",oc=1}},
    {3528,"The God Hakkar",53,4,{"Yeh'kinya","Tanaris",67.0,22.4},{"Yeh'kinya","Tanaris",67.0,22.4},nil,"Bring the Filled Egg of Hakkar to Yeh'kinya in Tanaris.",{rl=47,pq=4787,pz="The Ancient Egg (The Hinterlands)",si=10465,oc=1}},
    {1446,"Jammal'an the Prophet",53,5,{"Atal'ai Exile","The Hinterlands",33.8,75.2},{"Atal'ai Exile","The Hinterlands",33.8,75.2},nil,"The Atal'ai Exile in The Hinterlands wants the Head of Jammal'an.",{rl=47,tg="ELITE",oc=1}},
    {8733,"Eranikus, Tyrant of the Dream",60,6,{"Malfurion Stormrage",nil,0,0},{"Forest Wisp","Teldrassil",37.5,47.9},nil,"Travel to the continent of Teldrassil and find Malfurion's agent somewhere outside the walls of Darnassus.",{rl=60,pq=8555,pz="The Charge of the Dragonflights (Tanaris)",tg="RAID"}},
  },
})

SLG:RegisterCompletionistZone({
  id = "comp_a_z_blackrock_mountain", name = "Blackrock Mountain", faction = "Alliance",
  subgroup = "Classic Dungeons", category = "dungeon", zone = "Blackrock Mountain",
  minLevel = 52, maxLevel = 60,
  quests = {
    {4262,"Overmaster Pyron",52,1,{"Jalinda Sprig","Burning Steppes",85.4,70.1},{"Jalinda Sprig","Burning Steppes",85.4,70.1},nil,"Slay Overmaster Pyron and return to Jalinda Sprig.; You recall Jalinda talking about Pyron guarding the quarry. Perhaps you sho...",{rl=48,rm=4294967373,tg="ELITE",oc=1}},
    {8994,"Final Preparations",60,2,{"Bodley",nil,0,0},{"Bodley",nil,0,0},nil,"Gather 40 Blackrock Bracers and acquire a Flask of Supreme Power. Return them to Bodley inside Blackrock Mountain.",{rl=58,pq=8989,pz="The Right Piece of Lord Valthalak's Amulet (Blackrock Spire)",tg="RAID",si=22048,oc=2}},
    {8996,"Return to Bodley",60,2,{"Spirit of Lord Valthalak",nil,0,0},{"Bodley",nil,0,0},nil,"Return to Bodley inside Blackrock Mountain and give him the Brazier of Beckoning.",{rl=58,pq=8995,pz="Mea Culpa, Lord Valthalak (Blackrock Spire)",oc=1}},
    {8987,"More Components of Importance",60,2,{"Bodley",nil,0,0},{"Bodley",nil,0,0},{{"Eastern Plaguelands",76.1,72.5}},"Retrieve a Brilliant Sword of Zealotry and return it to Bodley inside Blackrock Mountain.",{rl=58,ex={8986,8988,8989},pq=8970,pz="I See Alcaz Island In Your Future... (Dustwallow Marsh)",tg="ELITE",oc=1}},
    {8986,"More Components of Importance",60,2,{"Bodley",nil,0,0},{"Bodley",nil,0,0},{{"Silithus",61.4,75.2},{"Silithus",53.2,77.6},{"Silithus",58.1,86.9},{"Silithus",52.5,95.1}},"Acquire Druidical Remains and return them to Bodley inside Blackrock Mountain.",{rl=58,ex={8985,8987,8988},pq=8970,pz="I See Alcaz Island In Your Future... (Dustwallow Marsh)",tg="ELITE",oc=1}},
    {8985,"More Components of Importance",60,2,{"Bodley",nil,0,0},{"Bodley",nil,0,0},{{"Winterspring",61.9,68.5},{"Winterspring",58.2,67.3}},"Acquire a Starbreeze Village Relic and return it to Bodley inside Blackrock Mountain.",{rl=58,ex={8986,8987,8988},pq=8970,pz="I See Alcaz Island In Your Future... (Dustwallow Marsh)",tg="ELITE",oc=1}},
    {8988,"More Components of Importance",60,2,{"Bodley",nil,0,0},{"Bodley",nil,0,0},{{"Hillsbrad Foothills",17.1,80.7},{"Hillsbrad Foothills",13.6,83.4}},"Obtain Soul Ashes of the Banished and return them to Bodley inside Blackrock Mountain.",{rl=58,ex={8986,8987,8989},pq=8970,pz="I See Alcaz Island In Your Future... (Dustwallow Marsh)",tg="ELITE",oc=1}},
    {8960,"Bodley's Unfortunate Fate",60,3,{"Deliana","Ironforge",43.5,52.6},{"Bodley",nil,0,0},nil,"Travel to Blackrock Mountain and use the Extra-Dimensional Ghost Revealer to find Bodley near Blackrock Spire.",{rl=58,rm=4294967373,pq=8951,pz="Anthion's Parting Words (Druid Quests)"}},
    {8961,"Three Kings of Flame",60,4,{"Bodley",nil,0,0},{"Bodley",nil,0,0},{{"Silithus",37.6,44.8},{"Silithus",24.7,32.6},{"Silithus",17.2,84.8}},"Gather the Incendicite of Incendius, the Ember of Emberseer and the Cinder of Cynders, along with a Hallowed Brazier, and retur...",{rl=58,tg="RAID",oc=4}},
    {8964,"Components of Importance",60,5,{"Bodley",nil,0,0},{"Bodley",nil,0,0},{{"Eastern Plaguelands",76.1,72.5}},"Retrieve a Brilliant Sword of Zealotry and return it to Bodley inside Blackrock Mountain.",{rl=58,ex={8962,8963,8965},tg="ELITE",oc=1}},
    {8962,"Components of Importance",60,5,{"Bodley",nil,0,0},{"Bodley",nil,0,0},{{"Silithus",61.4,75.2},{"Silithus",53.2,77.6},{"Silithus",58.1,86.9},{"Silithus",52.5,95.1}},"Acquire Druidical Remains and return them to Bodley inside Blackrock Mountain.",{rl=58,ex={8963,8964,8965},tg="ELITE",oc=1}},
    {8963,"Components of Importance",60,5,{"Bodley",nil,0,0},{"Bodley",nil,0,0},{{"Winterspring",61.9,68.5},{"Winterspring",58.2,67.3}},"Acquire a Starbreeze Village Relic and return it to Bodley inside Blackrock Mountain.",{rl=58,ex={8962,8964,8965},tg="ELITE",oc=1}},
    {8965,"Components of Importance",60,5,{"Bodley",nil,0,0},{"Bodley",nil,0,0},{{"Hillsbrad Foothills",17.1,80.7},{"Hillsbrad Foothills",13.6,83.4}},"Obtain Soul Ashes of the Banished and return them to Bodley inside Blackrock Mountain.",{rl=58,ex={8962,8963,8964},tg="ELITE",oc=1}},
  },
})

SLG:RegisterCompletionistZone({
  id = "comp_a_z_blackrock_depths", name = "Blackrock Depths", faction = "Alliance",
  subgroup = "Classic Dungeons", category = "dungeon", zone = "Blackrock Depths",
  minLevel = 52, maxLevel = 59,
  quests = {
    {4201,"The Love Potion",54,1,{"Mistress Nagmara",nil,0,0},{"Mistress Nagmara",nil,0,0},{{"Azshara",47.3,73.8},{"Azshara",47.5,81.7},{"Azshara",56.5,83.1},{"Azshara",75.7,16.2}},"Bring 4 Gromsblood, 10 Giant Silver Veins and Nagmara's Filled Vial to Mistress Nagmara in Blackrock Depths.",{rl=50,tg="ELITE",si=11412,oc=3}},
    {4083,"The Spectral Chalice",55,1,{"Spectral Chalice",nil,0,0,"obj"},{"Spectral Chalice",nil,0,0,"obj"},{{"Feralas",76.8,62.9}},nil,{rl=49,oc=3,sk={"Mining",230}}},
    {3801,"Dark Iron Legacy",52,2,{"Franclorn Forgewright","Burning Steppes",29.0,28.9},{"Franclorn Forgewright","Burning Steppes",29.0,28.9},nil,"Speak with Franclorn Forgewright if you are interested in obtaining a key to the city major.",{rl=48}},
    {3802,"Dark Iron Legacy",52,3,{"Franclorn Forgewright","Burning Steppes",29.0,28.9},{"Monument of Franclorn Forgewright",nil,0,0,"obj"},nil,"Slay Fineous Darkvire and recover the great hammer, Ironfel. Take Ironfel to the Shrine of Thaurissan and place it on the statu...",{rl=48,tg="ELITE",oc=1}},
    {4126,"Hurley Blackbreath",55,4,{"Ragnar Thunderbrew","Dun Morogh",46.8,52.4},{"Ragnar Thunderbrew","Dun Morogh",46.8,52.4},nil,"Bring the Lost Thunderbrew Recipe to Ragnar Thunderbrew in Kharanos.",{rl=50,rm=4294967373,tg="ELITE",oc=1}},
    {4324,"Yuka Screwspigot",53,5,{"Yorba Screwspigot","Tanaris",67.0,24.0},{"Yuka Screwspigot","Burning Steppes",66.1,21.9},nil,"Speak with Yuka Screwspigot in the Burning Steppes.",{rl=48,ex={4136}}},
    {4136,"Ribbly Screwspigot",53,6,{"Yuka Screwspigot","Burning Steppes",66.1,21.9},{"Yuka Screwspigot","Burning Steppes",66.1,21.9},nil,"Bring Ribbly's Head to Yuka Screwspigot in the Burning Steppes.",{rl=48,tg="ELITE",oc=1}},
    {4123,"The Heart of the Mountain",55,6,{"Maxwort Uberglint","Burning Steppes",65.2,23.9},{"Maxwort Uberglint","Burning Steppes",65.2,23.9},nil,"Bring the Heart of the Mountain to Maxwort Uberglint in the Burning Steppes.",{rl=50,oc=1}},
    {4263,"Incendius!",56,7,{"Jalinda Sprig","Burning Steppes",85.4,70.1},{"Jalinda Sprig","Burning Steppes",85.4,70.1},nil,"Find Lord Incendius in Blackrock Depths and destroy him!",{rl=50,rm=4294967373,pq=4262,pz="Overmaster Pyron (Blackrock Mountain)",tg="ELITE",oc=1}},
    {4286,"The Good Stuff",56,7,{"Oralius","Burning Steppes",84.6,68.7},{"Oralius","Burning Steppes",84.6,68.7},nil,"Travel to Blackrock Depths and recover 20 Dark Iron Fanny Packs. Return to Oralius when you have completed this task. You assum...",{rl=50,rm=4294967373,tg="ELITE",oc=1}},
    {4241,"Marshal Windsor",54,7,{"Marshal Maxwell","Burning Steppes",84.7,69.0},{"Marshal Windsor",nil,0,0},nil,"Travel to Blackrock Mountain in the northwest and enter Blackrock Depths. Find out what became of Marshal Windsor.; You recall ...",{rl=48,rm=4294967373,pq=4224,pz="The True Masters (Burning Steppes)"}},
    {4242,"Abandoned Hope",54,8,{"Marshal Windsor",nil,0,0},{"Marshal Maxwell","Burning Steppes",84.7,69.0},nil,"Give Marshal Maxwell the bad news.",{rl=48,rm=4294967373}},
    {4024,"A Taste of Flame",58,9,{"Cyrus Therepentous","Burning Steppes",95.1,31.6},{"Cyrus Therepentous","Burning Steppes",95.1,31.6},nil,"Travel to Blackrock Depths and slay Bael'Gar.; You only know that the giant resides inside Blackrock Depths. Remember to use th...",{rl=52,pq=4022,pz="A Taste of Flame (Burning Steppes)",tg="ELITE",si=11231,oc=1}},
    {4264,"A Crumpled Up Note",58,10,{"A Crumpled Up Note",nil,0,0,"item"},{"Marshal Windsor",nil,0,0},nil,"You may have just stumbled on to something that Marshal Windsor would be interested in seeing. There may be hope, after all.",{rl=52,rm=4294967373,tg="ITEM DROP",si=11446}},
    {7604,"A Binding Contract",60,11,{"Thorium Brotherhood Contract",nil,0,0,"item"},{"Lokhtos Darkbargainer",nil,0,0},nil,"Turn the Thorium Brotherhood Contract in to Lokhtos Darkbargainer if you would like to receive the plans for Sulfuron.",{rl=60,tg="ELITE/ITEM DROP",si=18628,oc=1}},
    {4282,"A Shred of Hope",58,11,{"Marshal Windsor",nil,0,0},{"Marshal Windsor",nil,0,0},nil,"Return Marshal Windsor's Lost Information.; Marshal Windsor believes that the information is being held by Golem Lord Argelmach...",{rl=52,rm=4294967373,tg="ELITE",oc=2}},
    {9015,"The Challenge",60,11,{"Falrin Treeshaper",nil,0,0},{"Anthion Harmon","Eastern Plaguelands",26.1,11.3},nil,"Travel to the Ring of the Law in Blackrock Depths and place the Banner of Provocation in its center as you are sentenced by Hig...",{rl=58,pq=8950,pz="The Instigator's Enchantment (Dire Maul)",tg="ELITE",si=21986,oc=2}},
    {4322,"Jail Break!",58,12,{"Marshal Windsor",nil,0,0},{"Marshal Maxwell","Burning Steppes",84.7,69.0},nil,"Help Marshal Windsor get his gear back and free his friends. Return to Marshal Maxwell if you succeed.",{rl=52,rm=4294967373,oc=1}},
    {4128,"Ragnar Thunderbrew",55,13,{"Enohar Thunderbrew","Blasted Lands",63.6,20.6},{"Ragnar Thunderbrew","Dun Morogh",46.8,52.4},nil,"Speak with Ragnar Thunderbrew.",{rl=50,rm=4294967373,ex={4126}}},
    {4341,"Kharan Mighthammer",59,14,{"King Magni Bronzebeard","Ironforge",39.1,56.2},{"Kharan Mighthammer",nil,0,0},nil,"Travel to Blackrock Depths and find Kharan Mighthammer.; The King mentioned that Kharan was being held prisoner there - perhaps...",{rl=53,rm=4294967373,pq=3701,pz="The Smoldering Ruins of Thaurissan (Ironforge)"}},
    {4342,"Kharan's Tale",59,15,{"Kharan Mighthammer",nil,0,0},{"Kharan Mighthammer",nil,0,0},nil,"Listen as Kharan Mighthammer tells his story.",{rl=53,rm=4294967373,tg="ELITE",oc=1}},
    {4361,"The Bearer of Bad News",59,16,{"Kharan Mighthammer",nil,0,0},{"King Magni Bronzebeard","Ironforge",39.1,56.2},nil,"Return to Ironforge and deliver the bad news to King Magni Bronzebeard.",{rl=53,rm=4294967373}},
    {4362,"The Fate of the Kingdom",59,17,{"King Magni Bronzebeard","Ironforge",39.1,56.2},{"Princess Moira Bronzebeard",nil,0,0},nil,"Return to Blackrock Depths and rescue Princess Moira Bronzebeard from the evil clutches of Emperor Dagran Thaurissan.",{rl=53,rm=4294967373,tg="ELITE",oc=1}},
    {4363,"The Princess's Surprise",59,18,{"Princess Moira Bronzebeard",nil,0,0},{"King Magni Bronzebeard","Ironforge",39.1,56.2},nil,"Return to Ironforge and speak with King Magni Bronzebeard.",{rl=53,rm=4294967373}},
  },
})

SLG:RegisterCompletionistZone({
  id = "comp_a_z_blackrock_spire", name = "Blackrock Spire", faction = "Alliance",
  subgroup = "Classic Dungeons", category = "dungeon", zone = "Blackrock Spire",
  minLevel = 58, maxLevel = 60,
  quests = {
    {5001,"Bijou's Belongings",59,1,{"Bijou",nil,0,0},{"Bijou",nil,0,0},nil,"Find Bijou's Belongings and return them to her. Good luck!",{rl=55,rm=4294967373,oc=1}},
    {4867,"Urok Doomhowl",60,1,{"Warosh",nil,0,0},{"Warosh",nil,0,0},nil,"Read Warosh's Scroll. Bring Warosh's Mojo to Warosh.",{rl=55,tg="ELITE",si=12730,oc=1}},
    {4742,"Seal of Ascension",60,1,{"Scarshield Infiltrator",nil,0,0},{"Scarshield Infiltrator",nil,0,0},nil,"Find the three gemstones of command: The Gemstone of Smolderthorn, Gemstone of Spirestone, and Gemstone of Bloodaxe. Return the...",{rl=57,tg="ELITE",oc=4}},
    {8966,"The Left Piece of Lord Valthalak's Amulet",60,1,{"Bodley",nil,0,0},{"Bodley",nil,0,0},nil,"Use the Brazier of Beckoning to summon forth the spirit of Mor Grayhoof and slay him. Return to Bodley inside Blackrock Mountai...",{rl=58,ex={8967,8968,8969},pq=8962,pz="Components of Importance (Blackrock Mountain)",tg="ELITE",si=22049,oc=2}},
    {8989,"The Right Piece of Lord Valthalak's Amulet",60,1,{"Bodley",nil,0,0},{"Bodley",nil,0,0},nil,"Use the Brazier of Beckoning to summon forth the spirit of Mor Grayhoof and slay him. Return to Bodley inside Blackrock Mountai...",{rl=58,ex={8990,8991,8992},pq=8985,pz="More Components of Importance (Blackrock Mountain)",tg="ELITE",si=22049,oc=2}},
    {8995,"Mea Culpa, Lord Valthalak",60,1,{"Bodley",nil,0,0},{"Spirit of Lord Valthalak",nil,0,0},nil,"Use the Brazier of Beckoning to summon Lord Valthalak. Dispatch him, and use Lord Valthalak's Amulet on the corpse. Then, retur...",{rl=58,pq=8994,pz="Final Preparations (Blackrock Mountain)",tg="RAID",si=22056,oc=2}},
    {7761,"Blackhand's Command",60,1,{"Blackhand's Command",nil,0,0,"item"},{"Drakkisath's Brand",nil,0,0,"obj"},nil,"That is one stupid orc. It would appear as if you need to find this brand and gain the Mark of Drakkisath in order to access th...",{rl=55,tg="RAID/ITEM DROP"}},
    {5160,"The Matron Protectorate",60,1,{"Awbee",nil,0,0},{"Haleh","Winterspring",54.5,51.2},nil,"Travel to Winterspring and find Haleh. Give her Awbee's scale.",{rl=57,si=12923}},
    {6502,"Drakefire Amulet",60,2,{"Haleh","Winterspring",54.5,51.2},{"Haleh","Winterspring",54.5,51.2},nil,"You must retrieve the Blood of the Black Dragon Champion from General Drakkisath. Drakkisath can be found in his throne room be...",{rl=54,rm=4294967373,pq=6501,pz="The Dragon's Eye (Stormwind City)",tg="RAID",oc=1}},
    {4907,"Tinkee Steamboil",60,3,{"Felnok Steelspring","Winterspring",61.6,38.6},{"Tinkee Steamboil","Burning Steppes",65.2,24.0},nil,"Speak with Tinkee Steamboil.",{rl=57,ex={4734},pq=4810,pz="Return to Tinkee (Winterspring)",tg="RAID"}},
    {4866,"Mother's Milk",60,4,{"Ragged John","Burning Steppes",65.0,23.8},{"Ragged John","Burning Steppes",65.0,23.8},{{"Burning Steppes",65.0,23.8}},"In the heart of Blackrock Spire you will find Mother Smolderweb. Engage her and get her to poison you. Chances are good that yo...",{rl=55,oc=1}},
    {4734,"Egg Freezing",60,4,{"Tinkee Steamboil","Burning Steppes",65.2,24.0},{"Tinkee Steamboil","Burning Steppes",65.2,24.0},nil,"Use the Eggscilloscope Prototype on an egg in the Rookery.",{rl=57,pq=4810,pz="Return to Tinkee (Winterspring)",tg="RAID",si=12286,oc=1}},
    {4729,"Kibler's Exotic Pets",59,4,{"Kibler","Burning Steppes",65.9,21.9},{"Kibler","Burning Steppes",65.9,21.9},nil,"Travel to Blackrock Spire and find Bloodaxe Worg Pups. Use the cage to carry the ferocious little beasts. Bring back a Caged Wo...",{rl=55,si=12262,oc=1}},
    {4862,"En-Ay-Es-Tee-Why",59,4,{"Kibler","Burning Steppes",65.9,21.9},{"Kibler","Burning Steppes",65.9,21.9},nil,"Travel to Blackrock Spire and collect 15 Spire Spider Eggs for Kibler.; By the sound of it, these eggs could be found near spid...",{rl=55,oc=1}},
    {4735,"Egg Collection",60,5,{"Tinkee Steamboil","Burning Steppes",65.2,24.0},{"Tinkee Steamboil","Burning Steppes",65.2,24.0},nil,"Bring 8 Collected Dragon Eggs and the Collectronic Module to Tinkee Steamboil at Flame Crest in the Burning Steppes.",{rl=57,tg="RAID",si=12287,oc=1}},
    {4764,"Doomrigger's Clasp",60,6,{"Mayara Brightwing","Burning Steppes",84.8,69.1},{"Mayara Brightwing","Burning Steppes",84.8,69.1},nil,"Bring Doomrigger's Clasp to Mayara Brightwing in the Burning Steppes.",{rl=57,rm=4294967373,tg="RAID",oc=1}},
    {4701,"Put Her Down",59,6,{"Helendis Riverhorn","Burning Steppes",85.8,69.0},{"Helendis Riverhorn","Burning Steppes",85.8,69.0},nil,"Travel to Blackrock Spire and destroy the source of the worg menace. As you left Helendis, he shouted a name: Halycon. It is wh...",{rl=55,rm=4294967373,tg="ELITE",oc=1}},
    {4765,"Delivery to Ridgewell",60,7,{"Mayara Brightwing","Burning Steppes",84.8,69.1},{"Count Remington Ridgewell","Stormwind City",76.9,47.8},nil,"Bring Ridgewell's Crate to Remington Ridgewell in Stormwind.",{rl=57,rm=4294967373,tg="RAID",si=12437}},
    {4766,"Mayara Brightwing",60,8,{"Count Remington Ridgewell","Stormwind City",76.9,47.8},{"Mayara Brightwing","Burning Steppes",84.8,69.1},nil,"Speak with Mayara Brightwing in the Burning Steppes.",{rl=57,rm=4294967373,ex={4764},tg="RAID"}},
    {5047,"Pip Quickwit, At Your Service!",60,9,{"Pip Quickwit",nil,0,0},{"Malyfous Darkhammer","Winterspring",61.0,38.8},nil,"Talk to Malyfous Darkhammer in Everlook.",{rl=55,si=12710}},
    {5002,"Message to Maxwell",59,9,{"Bijou",nil,0,0},{"Marshal Maxwell","Burning Steppes",84.7,69.0},nil,"Travel to the Burning Steppes and give Bijou's Information to Marshal Maxwell.",{rl=55,rm=4294967373,si=12770}},
    {5089,"General Drakkisath's Command",60,9,{"General Drakkisath's Command",nil,0,0,"item"},{"Marshal Maxwell","Burning Steppes",84.7,69.0},nil,"Take General Drakkisath's Command to Marshal Maxwell in Burning Steppes.",{rl=55,rm=4294967373,tg="ITEM DROP",si=12780}},
    {4743,"Seal of Ascension",60,9,{"Scarshield Infiltrator",nil,0,0},{"Scarshield Infiltrator",nil,0,0},{{"Dustwallow Marsh",56.4,87.8}},"Travel to the Wyrmbog in Dustwallow Marsh. Find the ancient drake, Emberstrife and beat him without mercy until his will is bro...",{rl=57,si=12339,oc=1}},
    {4788,"The Final Tablets",58,10,{"Prospector Ironboot","Tanaris",66.9,24.0},{"Prospector Ironboot","Tanaris",66.9,24.0},nil,"Bring the Fifth and Sixth Mosh'aru Tablets to Prospector Ironboot in Tanaris.",{rl=52,pq=5065,pz="The Lost Tablets of Mosh'aru (Eastern Plaguelands)",oc=2}},
    {5081,"Maxwell's Mission",60,11,{"Marshal Maxwell","Burning Steppes",84.7,69.0},{"Marshal Maxwell","Burning Steppes",84.7,69.0},nil,"Travel to Blackrock Spire and destroy War Master Voone, Highlord Omokk, and Overlord Wyrmthalak. Return to Marshal Maxwell when...",{rl=55,rm=4294967373,tg="ELITE",oc=3}},
    {5102,"General Drakkisath's Demise",60,11,{"Marshal Maxwell","Burning Steppes",84.7,69.0},{"Marshal Maxwell","Burning Steppes",84.7,69.0},nil,"Travel to Blackrock Spire and destroy General Drakkisath. Return to Marshal Maxwell when the job is done.",{rl=55,rm=4294967373,tg="RAID",oc=1}},
    {5127,"The Demon Forge",60,12,{"Lorax","Winterspring",63.8,73.8},{"Lorax","Winterspring",63.8,73.8},nil,"Travel to Blackrock Spire and find Goraluk Anvilcrack. Slay him and then use the Blood Stained Pike upon his corpse. After his ...",{rl=55,pq=5126,pz="Lorax's Tale (Warrior Quests)",tg="RAID",si=12848,oc=2,sk={"Blacksmithing",270}}},
  },
})

SLG:RegisterCompletionistZone({
  id = "comp_a_z_dire_maul", name = "Dire Maul", faction = "Alliance",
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
    {7462,"The Treasure of the Shen'dralar",60,2,{"Shen'dralar Ancient",nil,0,0},{"Treasure of the Shen'dralar",nil,0,0,"obj"},nil,"Return to the Athenaeum and find the Treasure of the Shen'dralar. Claim your reward!",{rl=56,rm=4294967373}},
    {7877,"The Treasure of the Shen'dralar",60,2,{"Shen'dralar Ancient",nil,0,0},{"Treasure of the Shen'dralar",nil,0,0,"obj"},nil,"Return to the Athenaeum and find the Treasure of the Shen'dralar. Claim your reward!",{rl=56}},
    {7488,"Lethtendris's Web",57,3,{"Latronicus Moonspear","Feralas",30.4,46.2},{"Latronicus Moonspear","Feralas",30.4,46.2},nil,"Bring Lethtendris' Web to Latronicus Moonspear at the Feathermoon Stronghold in Feralas.",{rl=54,rm=4294967373,tg="ELITE",oc=1}},
    {7482,"Elven Legends",60,3,{"Scholar Runethorn","Feralas",31.6,43.5},{"Scholar Runethorn","Feralas",31.6,43.5},nil,"Search Dire Maul for Telmius Dreamseeker. Report back to Scholar Runethorn at Feathermoon with whatever information that you ma...",{rl=54,rm=4294967373,oc=1}},
    {7441,"Pusillin and the Elder Azj'Tordin",58,4,{"Azj'Tordin","Feralas",76.9,37.4},{"Azj'Tordin","Feralas",76.9,37.4},nil,"Travel to Dire Maul and locate the Imp, Pusillin. Convince Pusillin to give you Azj'Tordin's Book of Incantations through any m...",{rl=54,tg="ELITE",oc=1}},
    {7494,"Feathermoon Stronghold",57,5,{"Crier Goodman","Stormwind City",56.4,74.1},{"Latronicus Moonspear","Feralas",30.4,46.2},nil,"Speak with Latronicus Moonspear at the Feathermoon Stronghold in Feralas.",{rl=54,rm=4294967373,ex={7488}}},
    {8948,"Anthion's Old Friend",60,6,{"Anthion Harmon","Eastern Plaguelands",26.1,11.3},{"Falrin Treeshaper",nil,0,0},nil,"Take the incomplete Banner of Provocation to Falrin Treeshaper at the library in Dire Maul.",{rl=58,pq=8947,pz="Anthion's Strange Request (Eastern Plaguelands)",si=21983}},
    {8949,"Falrin's Vendetta",60,7,{"Falrin Treeshaper",nil,0,0},{"Falrin Treeshaper",nil,0,0},nil,"Collect 25 Ogre Warbeads from Ogres inside Dire Maul or Blackrock Spire and return to Falrin Treeshaper inside the Athenaeum in...",{rl=58,tg="ELITE",oc=1}},
    {8950,"The Instigator's Enchantment",60,8,{"Falrin Treeshaper",nil,0,0},{"Falrin Treeshaper",nil,0,0},nil,"Bring the following to Falrin Treeshaper inside Dire Maul: 1 Jeering Spectre's Essence, 4 Dark Runes and 8 Large Brilliant Shards.",{rl=58,tg="ELITE",oc=3}},
  },
})

SLG:RegisterCompletionistZone({
  id = "comp_a_z_scholomance", name = "Scholomance", faction = "Alliance",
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
    {5343,"Barov Family Fortune",60,7,{"Weldon Barov","Western Plaguelands",43.5,83.7},{"Weldon Barov","Western Plaguelands",43.5,83.7},nil,"Venture to the Scholomance and recover the Barov family fortune. Four deeds make up this fortune: The Deed to Caer Darrow; The ...",{rl=54,rm=4294967373,oc=4}},
  },
})

SLG:RegisterCompletionistZone({
  id = "comp_a_z_stratholme", name = "Stratholme", faction = "Alliance",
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
    {8945,"Dead Man's Plea",60,5,{"Anthion Harmon","Eastern Plaguelands",26.1,11.3},{"Ysida Harmon",nil,0,0},nil,"Go into Stratholme and rescue Ysida Harmon from Baron Rivendare.",{rl=58,pq=8929,pz="In Search of Anthion (Eastern Plaguelands)",oc=1}},
    {5848,"Of Love and Family",60,6,{"Artist Renfray","Western Plaguelands",65.8,75.4},{"Tirion Fordring","Eastern Plaguelands",5.2,35.6},nil,"Travel to Stratholme, in the northern part of the Plaguelands. It is in the Scarlet Bastion that you will find the painting 'Of...",{rl=54,pq=5846,pz="Of Love and Family (Eastern Plaguelands)",oc=1}},
    {5282,"The Restless Souls",60,7,{"Egan","Eastern Plaguelands",11.4,26.6},{"Egan","Eastern Plaguelands",11.4,26.6},nil,"Use Egan's Blaster on the ghostly and spectral citizens of Stratholme. When the restless souls break free from their ghostly sh...",{rl=55,pq=5281,pz="The Restless Souls (Eastern Plaguelands)",si=13289,oc=1}},
  },
})

SLG:RegisterCompletionistZone({
  id = "comp_a_z_molten_core", name = "Molten Core", faction = "Alliance",
  subgroup = "Raids & Legendary", category = "dungeon", zone = "Molten Core",
  minLevel = 60, maxLevel = 60,
  quests = {
    {7848,"Attunement to the Core",60,1,{"Lothos Riftwaker","Searing Gorge",32.1,94.7},{"Lothos Riftwaker","Searing Gorge",32.1,94.7},nil,"Venture to the Molten Core entry portal in Blackrock Depths and recover a Core Fragment. Return to Lothos Riftwaker in Blackroc...",{rl=55,tg="RAID",oc=1}},
    {8578,"Scrying Goggles? No Problem!",60,2,{"Inconspicuous Crate","Silverpine Forest",46.2,86.7,"obj"},{"Narain Soothfancy","Tanaris",65.2,18.6},nil,"Find Narain's Scrying Goggles and return them to Narain Soothfancy in Tanaris.",{rl=60,pq=8577,pz="Stewvul, Ex-B.F.F. (Tanaris)",tg="RAID",oc=1}},
  },
})

SLG:RegisterCompletionistZone({
  id = "comp_a_z_blackwing_lair", name = "Blackwing Lair", faction = "Alliance",
  subgroup = "Raids & Legendary", category = "dungeon", zone = "Blackwing Lair",
  minLevel = 60, maxLevel = 60,
  quests = {
    {8730,"Nefarius's Corruption",60,1,{"Vaelastrasz the Corrupt",nil,0,0},{"Anachronos","Tanaris",65.3,50.0},nil,"Slay Nefarian and recover the Red Scepter Shard. Return the Red Scepter Shard to Anachronos at the Caverns of Time in Tanaris. ...",{rl=60,pq=8555,pz="The Charge of the Dragonflights (Tanaris)",tg="RAID",oc=1}},
    {8288,"Only One May Rise",60,2,{"Baristolth of the Shifting Sands","Silithus",49.5,36.5},{"Baristolth of the Shifting Sands","Silithus",49.5,36.5},nil,"Return the Head of the Broodlord Lashlayer to Baristolth of the Shifting Sands at Cenarion Hold in Silithus.",{rl=60,pq=8286,pz="What Tomorrow Brings (Silithus)",tg="RAID",oc=1}},
  },
})

SLG:RegisterCompletionistZone({
  id = "comp_a_z_zul_gurub", name = "Zul'Gurub", faction = "Alliance",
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
  id = "comp_a_z_ruins_of_ahn_qiraj", name = "Ruins of Ahn'Qiraj", faction = "Alliance",
  subgroup = "Raids & Legendary", category = "dungeon", zone = "Ruins of Ahn'Qiraj",
  minLevel = 60, maxLevel = 60,
  quests = {
    {8791,"The Fall of Ossirian",60,1,{"Head of Ossirian the Unscarred",nil,0,0,"item"},{"Commander Mar'alith","Silithus",49.2,34.2},nil,"Deliver the Head of Ossirian the Unscarred to Commander Mar'alith at Cenarion Hold in Silithus.",{rl=60,tg="RAID/ITEM DROP",si=21220}},
  },
})

SLG:RegisterCompletionistZone({
  id = "comp_a_z_temple_of_ahn_qiraj", name = "Temple of Ahn'Qiraj", faction = "Alliance",
  subgroup = "Raids & Legendary", category = "dungeon", zone = "Temple of Ahn'Qiraj",
  minLevel = 60, maxLevel = 60,
  quests = {
    {8801,"C'Thun's Legacy",60,1,{"Eye of C'Thun",nil,0,0,"item"},{"Caelestrasz",nil,0,0},nil,"Take the Eye of C'Thun to Caelastrasz in the Temple of Ahn'Qiraj.",{rl=60,tg="RAID/ITEM DROP",si=21221}},
    {8579,"Mortal Champions",60,2,{"Kandrostrasz",nil,0,0},{"Kandrostrasz",nil,0,0},nil,nil,{rl=60,tg="ELITE",oc=1}},
    {8802,"The Savior of Kalimdor",60,2,{"Caelestrasz",nil,0,0},{"Anachronos","Tanaris",65.3,50.0},nil,"Take the Eye of C'Thun to Anachronos at the Caverns of Time.",{rl=60,tg="RAID",si=21221}},
  },
})

SLG:RegisterCompletionistZone({
  id = "comp_a_z_naxxramas", name = "Naxxramas", faction = "Alliance",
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
  id = "comp_a_neg_344", name = "Legendary Quests", faction = "Alliance",
  subgroup = "Raids & Legendary", category = "dungeon", zone = "Legendary Quests",
  minLevel = 60, maxLevel = 60,
  quests = {
    {7785,"Examine the Vessel",60,1,{"Vessel of Rebirth","Silithus",21.7,8.6,"item"},{"Highlord Demitrian","Silithus",21.7,8.6},nil,"Examine the Vessel of Rebirth and return it to Highlord Demitrian.",{rl=60,tg="ITEM DROP",si=19016}},
    {7786,"Thunderaan the Windseeker",60,2,{"Highlord Demitrian","Silithus",21.7,8.6},{"Highlord Demitrian","Silithus",21.7,8.6},nil,"To free Thunderaan the Windseeker from his prison, you must present the right and left halves of the Bindings of the Windseeker...",{rl=60,tg="RAID",oc=4}},
    {7787,"Rise, Thunderfury!",60,3,{"Dormant Wind Kissed Blade",nil,0,0,"item"},{"Highlord Demitrian","Silithus",21.7,8.6},nil,"Present the Dormant Wind Kissed Blade to Highlord Demitrian.",{rl=60,tg="ITEM DROP",si=19018}},
  },
})

SLG:RegisterCompletionistZone({
  id = "comp_a_neg_1", name = "Epic & Nightmare Quests", faction = "Alliance",
  subgroup = "Raids & Legendary", category = "dungeon", zone = "Epic & Nightmare Quests",
  minLevel = 60, maxLevel = 60,
  quests = {
    {8446,"Shrouded in Nightmare",60,1,{"Nightmare Engulfed Object","Duskwood",46.5,39.6,"item"},{"Keeper Remulos","Moonglade",36.2,41.8},nil,"Find someone capable of deciphering the meaning behind the Nightmare Engulfed Object.; Perhaps a druid of great power could ass...",{rl=60,tg="RAID/ITEM DROP",si=20644}},
    {8447,"Waking Legends",60,2,{"Keeper Remulos","Moonglade",36.2,41.8},{"Keeper Remulos","Moonglade",36.2,41.8},{{"Moonglade",40.0,48.6}},"Wait for Keeper Remulos at the Moonglade to cleanse the Nightmare Engulfed Object.",{rl=60,tg="RAID",oc=1}},
  },
})

SLG:RegisterCompletionistZone({
  id = "comp_a_z_city_of_dalaran", name = "City of Dalaran", faction = "Alliance",
  subgroup = "Forever Dungeons", category = "dungeon", zone = "City of Dalaran",
  minLevel = 33, maxLevel = 33,
  quests = {
    {92456,"A Green Sample",33,1,{"Shylamiir","Stormwind City",31.5,62.6},{"Shylamiir","Stormwind City",31.5,62.6},nil,"Collect a Fel Infused Blossom from the City of Dalaran for Shylamiir in Stormwind City.",{rl=27,rm=4294967373,oc=1}},
    {92489,"Power Overwhelming",33,2,{"High Sorcerer Andromath","Stormwind City",48.7,87.6},{"High Sorcerer Andromath","Stormwind City",48.7,87.6},{{"Alterac Mountains",21.2,63.0}},"Slay the Mana Elemental in the City of Dalaran for High Sorcerer Andromath in Stormwind City.",{rl=27,rm=4294967373,tg="ELITE",oc=1}},
    {92458,"Heart of Disruption",33,3,{"Image of Archmage Modera","Silverpine Forest",68.6,45.1},{"Image of Archmage Modera","Silverpine Forest",68.6,45.1},nil,"Collect the Arcane Mote for the Image of Archmage Modera near the City of Dalaran.",{rl=27,rm=4294967373,ex={96984},pq=92432,pz="An Alarming Request (Alterac Mountains)",tg="ELITE",si=277507,oc=1}},
    {92457,"Starving Arcane",33,3,{"Image of Archmage Modera","Silverpine Forest",68.6,45.1},{"Image of Archmage Modera","Silverpine Forest",68.6,45.1},{{"Alterac Mountains",17.1,74.1},{"Alterac Mountains",15.3,66.5},{"Alterac Mountains",14.4,57.5}},"Defeat 8 Seeking Remnants, 8 Saturated Remnants, and 8 Mana Echoes inside the City of Dalaran for Archmage Modera outside of Da...",{rl=27,rm=4294967373,pq=92432,pz="An Alarming Request (Alterac Mountains)",tg="ELITE",oc=3}},
  },
})

SLG:RegisterCompletionistZone({
  id = "comp_a_z_ruins_of_lordaeron", name = "Ruins of Lordaeron", faction = "Alliance",
  subgroup = "Forever Dungeons", category = "dungeon", zone = "Ruins of Lordaeron",
  minLevel = 22, maxLevel = 22,
  quests = {
    {95189,"Crest of Lordaeron",22,1,{"Crest of Lordaeron",nil,0,0,"item"},{"Lady Dena Kennedy","Stormwind City",68.0,28.9},nil,"Return the Crest of Lordaeron to Lady Dena Kennedy in Stormwind City.",{rl=16,rm=4294967373,ex={95204},tg="ITEM DROP",si=268579}},
    {92415,"Remember That I Love You",22,1,{"Blood-Stained Parchment",nil,0,0,"item"},{"Orphan Matron Nightingale","Stormwind City",56.3,54.0},nil,"Bring the Blood-Stained Letter to Orphan Matron Nightingale in Stormwind City.",{rl=16,rm=4294967373,tg="ITEM DROP",si=251522}},
    {95195,"Bloodied Insignia",22,1,{"Bloodied Insignia",nil,0,0,"item"},{"General Marcus Jonathan","Stormwind City",69.2,82.7},nil,"Collect 10 Bloodied Insignias and take them to General Marcus Jonathan in Stormwind City.",{rl=16,rm=4294967373,tg="ELITE/ITEM DROP",si=268540,oc=1}},
  },
})

SLG:RegisterCompletionistZone({
  id = "comp_a_z_excavation_site_wetlands", name = "Excavation Site: Wetlands", faction = "Alliance",
  subgroup = "Forever Dungeons", category = "dungeon", zone = "Excavation Site: Wetlands",
  minLevel = 28, maxLevel = 31,
  quests = {
    {95810,"Lost Relic Carry",31,1,{"Titan Relic",nil,0,0,"item"},{"Prospector Whelgar","Wetlands",38.8,52.4},nil,"Bring the Titan Relic to Prospector Whelgar in the Wetlands excavation site.",{rl=25,rm=4294967373,tg="ELITE/ITEM DROP",oc=1}},
    {98824,"Prehistoric Prism",31,2,{"Prospector Whelgar","Wetlands",38.8,52.4},{"High Explorer Magellas","Ironforge",69.9,18.6},nil,"Bring the Titan Relic to High Explorer Magellas in Ironforge's Hall of Explorers.",{rl=25,rm=4294967373,si=287959}},
    {95646,"Horrors in the Highland",31,3,{"Rethiel the Greenwarden","Wetlands",56.4,40.4},{"Rethiel the Greenwarden","Wetlands",56.4,40.4},{{"Wetlands",49.3,60.6},{"Wetlands",10.9,55.7}},"Kill a Highland Horror within Excavation Sites and bring its root core to Rethiel the Greenwarden in the Wetlands.",{rl=25,rm=4294967373,pq=275,pz="Blisters on The Land (Wetlands)",tg="ELITE",oc=1}},
    {98815,"Highland Hides",28,4,{"James Halloran","Wetlands",8.6,55.7},{"James Halloran","Wetlands",8.6,55.7},nil,"Return 4 Thicket Raptor Hides to James Halloran, the tanner, in Menethil Harbor.",{rl=24,rm=4294967373,pq=484,pz="Young Crocolisk Skins (Wetlands)",tg="ELITE",oc=1}},
    {95737,"Seeking Caitlin",31,5,{"Llana","Ashenvale",35.0,48.5},{"Caitlin Grassman","Wetlands",11.9,58.8},nil,"Speak with Caitlin Grassman in Menethil Harbor.",{rl=25,rm=4294967373}},
  },
})

SLG:RegisterCompletionistZone({
  id = "comp_a_z_the_hall_of_thanes", name = "The Hall of Thanes", faction = "Alliance",
  subgroup = "Forever Dungeons", category = "dungeon", zone = "The Hall of Thanes",
  minLevel = 15, maxLevel = 16,
  quests = {
    {96395,"An Ancient Grudge",15,1,{"Ghostly Attendant",nil,0,0},{"Ghostly Attendant",nil,0,0},nil,"Put the spirit of Faldrim Anvilmar to rest and then return to the Ghostly Attendant in the Hall of Thanes.",{rl=10,tg="ELITE",oc=1}},
    {96394,"The Restless Dead",15,2,{"Afadra Dunwall","Ironforge",33.0,48.2},{"Afadra Dunwall","Ironforge",33.0,48.2},nil,"Kill 15 Enraged Apparitions, 10 Tormented Souls and put the spirit of Anvilmar to rest.",{rl=10,rm=4294967373,tg="ELITE",oc=2}},
    {96403,"Important Heirlooms",15,2,{"Thom Filch","Ironforge",32.2,44.5},{"Thom Filch","Ironforge",32.2,44.5},nil,"Collect 8 Dwarven Heirlooms from the Hall of Thanes.",{rl=10,rm=4294967373,oc=1}},
    {96393,"Old Ironforge Incursion",16,3,{"Earthseer Farsen","Dun Morogh",64.9,58.5},{"King Magni Bronzebeard","Ironforge",39.1,56.2},nil,"Enter the Hall of Thanes beneath Old Ironforge and claim the Head of Durgen Dirgehammer.",{rl=10,rm=4294967373,pq=96391,pz="Underground Map (Dun Morogh)",tg="ELITE",oc=1}},
  },
})

SLG:RegisterCompletionistZone({
  id = "comp_a_z_the_drowned_city", name = "The Drowned City", faction = "Alliance",
  subgroup = "Forever Dungeons", category = "dungeon", zone = "The Drowned City",
  minLevel = 40, maxLevel = 40,
  quests = {
    {95787,"Take Two With Water",40,1,{"Loremaster Dibbs","Hillsbrad Foothills",50.6,57.1},{"Loremaster Dibbs","Hillsbrad Foothills",50.6,57.1},nil,"Use the hide and charcoal to create rubbings of the tablets found in the Drowned City.",{rl=34,rm=4294967373,pq=95786,pz="An Acquaintance in Southshore (Stranglethorn Vale)",oc=4}},
    {95788,"Magics of the Drowned City",40,1,{"Loremaster Dibbs","Hillsbrad Foothills",50.6,57.1},{"Loremaster Dibbs","Hillsbrad Foothills",50.6,57.1},nil,"Collect 5 I'lalai Fetishes from trolls in the Drowned City.",{rl=34,rm=4294967373,pq=95786,pz="An Acquaintance in Southshore (Stranglethorn Vale)",tg="ELITE",oc=1}},
    {95789,"Shady Saltseers",40,2,{"Krazek","Stranglethorn Vale",26.9,77.2},{"Krazek","Stranglethorn Vale",26.9,77.2},nil,"Collect 10 Voodoo Infused Artifacts from Saltseer pirates in the Drowned City.",{rl=34,tg="ELITE",oc=1}},
    {95791,"The Saltseer Captain",40,2,{"Krazek","Stranglethorn Vale",26.9,77.2},{"Krazek","Stranglethorn Vale",26.9,77.2},nil,"Slay 3 Saltseer Coroners and Captain Dreadrise in the Drowned City.",{rl=34,tg="ELITE",oc=2}},
    {97130,"Ancient Gurubashi Secrets",40,3,{"Archmage Timear","Alterac Mountains",15.4,74.1},{"Archmage Timear","Alterac Mountains",15.4,74.1},nil,"Recover an Ancient Gurubashi Idol from the Drowned City.",{rl=34,rm=4294967373,tg="ELITE",oc=1}},
  },
})

SLG:RegisterCompletionistZone({
  id = "comp_a_z_blackmaw_hold", name = "Blackmaw Hold", faction = "Alliance",
  subgroup = "Forever Dungeons", category = "dungeon", zone = "Blackmaw Hold",
  minLevel = 55, maxLevel = 60,
  quests = {
    {92070,"A Lost Memento",55,1,{"Feathered Charm Necklace","Azshara",35.1,24.1,"item"},{"Unele","Azshara",43.2,18.1},{{"Azshara",35.9,26.7},{"Azshara",39.2,34.0}},"Find the owner of the Feathered Charm Necklace.",{rl=49,tg="ELITE/ITEM DROP",oc=1}},
    {92066,"The Twin Bears",55,1,{"Lorekeeper Nok","Azshara",41.3,20.1},{"Lorekeeper Nok","Azshara",41.3,20.1},nil,"Find the Totem of Ursoc and the Totem of Ursol inside Blackmaw Hold. Then, return them to Lorekeeper Nok at Ursolan.",{rl=49,oc=2}},
    {92065,"Blackmaw Reclamation",60,1,{"Gatekeeper Rageroar","Azshara",42.3,20.1},{"Gatekeeper Rageroar","Azshara",42.3,20.1},nil,"Bring Varrox Bleakhoof's Head to Gatekeeper Rageroar at Ursolan.",{rl=54,tg="ELITE",oc=1}},
    {92069,"Claws That Rend, Tusks that Gore",58,2,{"Ogtinc","Azshara",42.4,42.6},{"Ogtinc","Azshara",42.4,42.6},nil,"Bring the Claws of the Great Bear and the Tusks of the Unbroken to Ogtinc, in Azshara.",{rl=52,tg="ELITE",oc=2}},
    {97327,"Blackmaw Pouches",60,2,{"Ekkal","Azshara",42.0,38.9},{"Ekkal","Azshara",42.0,38.9},{{"Azshara",35.3,24.5}},"Enter Blackmaw Hold and recover 5 Blackmaw Pouches for Ekkal at the Ruins of Eldarath in Azshara.",{rl=55,tg="ELITE",oc=1}},
    {96246,"Blackmaw Pouches",60,3,{"Ekkal","Azshara",42.0,38.9},{"Ekkal","Azshara",42.0,38.9},{{"Azshara",35.3,24.5}},nil,{rl=55,tg="ELITE",oc=1}},
    {92344,"Get to the Roots of It",55,4,{"Mathrengyl Bearwalker","Darnassus",35.4,8.4},{"Mathrengyl Bearwalker","Darnassus",35.4,8.4},nil,"Gather 10 Nordrassil Root Caps inside Blackmaw Hold for Mathrengyl Bearwalker in Darnassus.",{rl=49,rm=4294967373,pq=92345,pz="Beneath Nordrassil (Azshara)",oc=1}},
    {97173,"Blackmaw Magic",59,5,{"Archmage Timear","Alterac Mountains",15.4,74.1},{"Archmage Timear","Alterac Mountains",15.4,74.1},nil,"Recover a Blackmaw Ritual Totem from Blackmaw Hold.",{rl=53,rm=4294967373,tg="ELITE",oc=1}},
  },
})

SLG:RegisterCompletionistZone({
  id = "comp_a_z_alcaz_prison", name = "Alcaz Prison", faction = "Alliance",
  subgroup = "Forever Dungeons", category = "dungeon", zone = "Alcaz Prison",
  minLevel = 53, maxLevel = 53,
  quests = {
    {96772,"The Dragon's Journal",53,1,{"Archmage Lan'dalock","Alterac Mountains",15.3,73.9},{"Archmage Lan'dalock","Alterac Mountains",15.3,73.9},nil,"Recover Zarla's Journal from the depths of Alcaz Prison.",{rl=47,rm=4294967373,tg="ELITE",oc=1}},
    {96379,"State Secrets",53,2,{"Rix Xizzix","Stranglethorn Vale",28.5,75.8},{"Rix Xizzix","Stranglethorn Vale",28.5,75.8},nil,nil,{rl=48,ex={96376,96377}}},
    {96381,"A Bit of Wet Work",53,3,{"Sully McCleary","Dustwallow Marsh",63.5,42.3},{"Sully McCleary","Dustwallow Marsh",63.5,42.3},nil,"Enter the Alcaz Prison and slay 15 Strashasz Soldiers, 8 Strashaz Enchantresses, and bring the head of Tidemistress Ca'zass to ...",{rl=48,rm=4294967373,pq=95198,pz="The Return of the King? (Dustwallow Marsh)"}},
    {96377,"State Secrets",53,4,{"Renzik \"The Shiv\"","Stormwind City",78.3,71.1},{"Renzik \"The Shiv\"","Stormwind City",78.3,71.1},nil,nil,{rl=48,rm=4294967373,ex={96376,96379},oc=1}},
  },
})

SLG:RegisterCompletionistZone({
  id = "comp_a_z_krol_dok_stronghold", name = "Krol'dok Stronghold", faction = "Alliance",
  subgroup = "Forever Dungeons", category = "dungeon", zone = "Krol'dok Stronghold",
  minLevel = 41, maxLevel = 45,
  quests = {
    {94980,"Krol'dok Moulding",41,1,{"Krol'dok Moulding",nil,0,0,"item"},{"Alphonse Dumas","Riverglades",64.5,82.0},nil,"Find someone in Farholde Keep who may know about the mould.",{rl=38,rm=4294967373,tg="ITEM DROP",si=267138}},
    {94984,"Tome of Twilight",44,2,{"Ashe Amberhall","Riverglades",66.8,81.1},{"Ashe Amberhall","Riverglades",66.8,81.1},nil,"Kill Nar'gurk within Krol'dok Stronghold and recover any valuable information.",{rl=39,rm=4294967373,pq=94907,pz="A Small Favor (Riverglades)",tg="ELITE",oc=1}},
    {94982,"Eye of Mugg",45,2,{"Demar Brant","Riverglades",66.7,81.0},{"Demar Brant","Riverglades",66.7,81.0},nil,"Infiltrate Krol'dok Stronghold and return to Commander Brant with proof of their leader's demise.",{rl=40,rm=4294967373,tg="ELITE",oc=1}},
    {94981,"Key Ingredients",41,2,{"Alphonse Dumas","Riverglades",64.5,82.0},{"Alphonse Dumas","Riverglades",64.5,82.0},{{"Elwynn Forest",41.2,69.9}},"Bring 4 Thick Leather and 12 Iron Bars to Alphonse Dumas.",{rl=38,rm=4294967373,oc=2}},
    {94983,"Twilight Mementos",42,3,{"Sergeant Riftan","Riverglades",30.7,49.1},{"Sergeant Riftan","Riverglades",30.7,49.1},nil,"Collect 8 Cultist Bangles from the Twilight's Hammer in Krol'dok Stronghold.",{rl=38,rm=4294967373,pq=94890,pz="Bring Me His Head (Riverglades)",tg="ELITE",oc=1}},
    {94997,"Lingering Essence",42,4,{"Sergeant Riftan","Riverglades",30.7,49.1},{"Ashe Amberhall","Riverglades",66.8,81.1},nil,"Bring the Satchel of Cursed Mementos to Ashe Amberhall in Farholde Keep.",{rl=38,rm=4294967373,si=268035}},
    {94998,"Curios of Curiosity",42,5,{"Ashe Amberhall","Riverglades",66.8,81.1},{"Melanie Sable","Riverglades",66.2,83.4},nil,"Bring the Satchel of Mementos to Melanie Sable.",{rl=38,rm=4294967373,si=268036}},
    {96771,"Vengeance of the Highborne",45,6,{"Ranath Nightstride","Alterac Mountains",17.8,66.0},{"Ranath Nightstride","Alterac Mountains",17.8,66.0},nil,"Travel to Krol'dok Stronghold and slay Zalfan Moonshadow.",{rl=39,rm=4294967373,tg="ELITE",oc=1}},
  },
})

SLG:RegisterCompletionistZone({
  id = "comp_a_z_the_shaper_s_terrace", name = "The Shaper's Terrace", faction = "Alliance",
  subgroup = "Forever Dungeons", category = "dungeon", zone = "The Shaper's Terrace",
  minLevel = 60, maxLevel = 60,
  quests = {
    {95924,"Panic at the Digsite",60,1,{"Curator Thorius","Ironforge",71.5,15.7},{"Curator Thorius","Ironforge",71.5,15.7},nil,"Slay 6 Ravasaur Matriarchs, 9 Ironhide Ravasaurs and Venomridge in Shaper's Terrace.",{rl=55,rm=4294967373,tg="ELITE",oc=3}},
    {95925,"Mapping the Way Forward",60,1,{"Curator Thorius","Ironforge",71.5,15.7},{"Curator Thorius","Ironforge",71.5,15.7},nil,"Find Interesting Landmarks in Shaper's Terrace and fill out the explorer's map at each.",{rl=55,rm=4294967373,si=271770}},
  },
})
end)
