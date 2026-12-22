# Sharpie's Leveling Guide

A 1-60 leveling guide for **WoW Forever**, with its own walking routes.

**Version 1.5.5** · WoW Forever only · English

## What it does

- **Leveling guides from 1 to 60** for both factions: every race's starting zone, then optimized routes through Classic & Forever's custom zones (Zephras Isle, Riverglades, Shen'dralas, Azshara, Mount Hyjal) — with a live **Solo Speedrun vs. + Weave In Dungeons** toggle (17 Classic & Forever dungeons per faction) and a first-run **Route Setup** panel (`/slg setup`).
- **Alliance & Horde AoE Mage routes** from 1 to 60 (pure solo Frost Blizzard routes for Human/Gnome/Skyborne and Undead/Orc/Troll/Skyborne Mages, each from their own starting zone, with optional BiS gear chapters).
- **Completionist**: every quest in a zone in True Loremaster order, with automatic profession gating and level-following zone recommendations.
- **Professions (1–300)**: live skill-tracking routes for all 12 WoW Forever professions (First Aid, Cooking, Fishing, Herbalism, Mining, Skinning, Tailoring, Enchanting, Alchemy, Leatherworking, Blacksmithing and Engineering) with live TSM/Auctionator AH-smart recipe picking.
- **Fishing pool routes**: every pool you fish is saved for all your characters, and the Fishing guide loops a zone's saved pools nearest first.
- **Arrow** to the next step. It names the next unfinished objective, and for a single chest, tool or named mob it leads to the exact spot.
- **Walking routes** on the world map and the minimap. They follow roads and go around hills, water, buildings and trees, and they work through caves and multi-floor cities (Ironforge, Undercity), with the Undercity, Thunder Bluff and Great Lift lifts.
- **Flights, boats, zeppelins, the tram and portals** when they beat walking. Only flight paths you know are used, and the guide picks your flight at the flight master.
- **Map pins** for the current step's camps and the next steps.
- **Auto accept, turn-in and training**. At the guide's class trainer stops it trains your class spells, the most useful ones for your talents first, and keeps 100 gold for riding from level 30. Rarely needed spells are skipped and named in chat. The AoE Mage routes train only the spells the route needs. Hold **Shift** to do it yourself.
- **Quest Item Bar** for usable quest items, plus a **HUD opacity slider** and a **keybind to target the current step's NPC or mob** (in Options or ESC → Key Bindings → Sharpie's Leveling Guide).
- **Works with Sharpie's Gear Judge**: it picks the quest reward that is your best upgrade, and a click on a quest in its Roadmap starts an upgrade run through that quest's chain.

## Install

Install it with the CurseForge app, or unzip it into `World of Warcraft\_forever_\Interface\AddOns`. You need all four folders:

- `SharpiesLevelingGuide`: the guide.
- `SharpiesLevelingGuide_Nav_EasternKingdoms`, `_Nav_Kalimdor` and `_Nav_ZephrasIsle`: the walking maps. Each one loads only when a route there is needed.

## Commands

| Command | What it does |
|---|---|
| `/slg` | Show or hide the guide |
| `/slg setup` | Open the Route Setup onboarding wizard |
| `/slg dungeons` (`on`, `off`) | Toggle Solo Speedrun vs. + Weave In Dungeons |
| `/slg options` | Options and profiles |
| `/slg opacity 20-100` | Set HUD transparency |
| `/slg comp` | Completionist chapters |
| `/slg prof` (`refresh`, `mode`) | Profession guides (re-price AH routes / toggle As You Go vs AH Power) |
| `/slg shop` | Toggle the 1-click Profession Shopping List |
| `/slg swap` | Swap between your leveling guide and profession guide |
| `/slg upcoming` | Toggle the UP NEXT upcoming-steps box |
| `/slg skip`, `/slg back` | Next or previous step |
| `/slg arrow`, `/slg pins`, `/slg minimap`, `/slg route` | Arrow and map display |
| `/slg pools` | Show or hide your saved fishing pools on the maps |
| `/slg run <questID>`, `/slg run stop` | Start or leave an upgrade run through a quest's chain |
| `/slg markpool` | Mark the pool you're fishing (also a key binding, for controller players) |
| `/slg nav`, `/slg travel`, `/slg marker` | Walking routes, flights and boats, the game's waypoint marker |
| `/slg roads 0.5-1` | How much routes stick to roads (0.8 by default) |
| `/slg itembar` | Quest Item Bar |
| `/slg lock` | Lock the windows |

## License

Copyright (c) 2026 SuperSharpie. All Rights Reserved. See `LICENSE.txt`.
