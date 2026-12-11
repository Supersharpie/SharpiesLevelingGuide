# Sharpie's Leveling Guide - Version History

## v1.5.0

### Added
- **Route Setup (`/slg setup`):** opens once on each character below 60 to pick your 1-60 route, Solo Speedrun or + Weave In Dungeons, and the automation options. Also in Options.
- **Dungeon weaving (`/slg dungeons`):** the Alliance and Horde 1-60 routes can now weave in 17 Classic and WoW Forever dungeons per faction, such as The Hall of Thanes, Ruins of Lordaeron and Blackmaw Hold. Switch back to Solo any time; dungeon quests already in your log stay on the route.
- **Horde AoE Mage 1-60:** a full Frost Blizzard route for Undead, Orc and Troll Mages, with optional BiS gear and Zul'Farrak graveyard chapters.
- **Skips old travel steps:** starting a chapter part-way on an existing character skips flights, hearthstones and other travel to a zone whose steps you've already done.

### Improved
- **Alliance and Horde 1-60 routes:** shorter and better ordered for WoW Forever's XP, with smarter hearthstone and flight use, for every race and class (Alliance Shamans included).
- **Alliance AoE Mage 1-60:** the chapter links work again, a Tanaris pirates stretch at 44-45, fewer repeat camps, and safer pull sizes at 20-22 and 46+ from live testing.
- **Completionist:** "Next for Level X" now suggests your lowest unfinished zones first.

### Fixed
- **Completionist:** quests you can't get (the old Gift Voucher quests) and repeatable quests no longer count against a zone's total, so zones can reach 100%. 38 profession quests only show if you have the profession or the quest.
- **AoE Mage:** the Frostbolt rank 7 and Horse Riding trainer steps are right; level 60 spells you can't train are gone, and riding steps complete if you already ride.
- **Quest turn-ins:** steps move on as soon as a quest is ready or turned in, without waiting on the server.
- **Race and class steps:** Night Elf Druid Aquatic Form and the Wetlands class quests show for the right characters, and a Tailoring-only quest is gone from the Horde route.

## v1.4.0

### Added
- **AoE Mage camp check:** a banner on each AoE camp and farm step checks your level, Mana, Health, Frost Spell Power, gear, key spells, talents and mount. Hover for details; click to open Gear Judge.
- **Upgrade runs:** click a quest in Gear Judge Roadmap's Quests tab and the guide walks its chain to the reward, then back to your chapter. Also `/slg run <questID>` and `/slg run stop`.
- **Fishing (1-300, Gold + Cooking):** rebuilt with live Auction House fish prices, the closest spot picked for you, pole and lure tips, and `[GOLD]` / `[COOK]` pins.
- **Fishing pool routes:** pools you fish are saved for all your characters. With two or more in a zone, a `[POOLS]` pin loops them nearest first. Mark a pool with the new key binding or `/slg markpool`.
- **Saved pools on your maps:** teal dots on the world map and minimap. Hover for what a pool gives. Toggle in Options or with `/slg pools`.

### Changed
- **Human AoE Mage:** quest turn-ins now ding 21 and 23 (camps show the XP to stop at), camps show their mob levels, the Wetlands loop runs Thelgen Rock before Rethiel, Mage spells are trained in Stormwind at 23 and Frostbolt Rank 5 at 26, and the Tailoring notes cover Spidersilk Boots, Azure Silk and Robe of Power.

### Fixed
- **Flights:** known flight paths are checked against the real walking route, so walks around mountains (Ironforge to south Wetlands) fly when quicker.
- **Off-route:** straying from a long route rejoins the road ahead at once instead of recalculating the zone.
- **Map lines:** no walking line back to the flight master while flying, and no grey line across zones to distant pins.
- **Starting zones:** your class letter comes as soon as it unlocks; in Elwynn Forest and Dun Morogh the first trainer visit is at level 4.
- **Auto-train:** now works. It trains every class spell you can afford and moves on when you close the trainer.
- **Class quest chains:** Paladin, Rogue, Druid and Warlock chains include their earlier quests. Horde Warlocks get one city's level 20 chain; High Elf Druids get Trial of the Lake.
- **Human, Dwarf and Gnome route:** goes to Darkshore after the starting zone, like Night Elves (skipping it left you 2-3 levels behind). Hunters still go straight to Westfall.
- **Quest levels:** quests you couldn't take yet now come later, and short grind steps get you to the level you need. Two Horde quests that needed a long grind were removed.
- **Linen Cloth class quests:** Gathering Materials (Mage) and the Paladin Tome quests no longer send you to Alterac Mountains.
- **HUD:** tall profession steps no longer overlap the target button. Section labels and objective counts no longer show on target buttons.
- **Crafting 1-300:** all professions match Forever's skill levels. Recipes Forever's trainers teach are no longer listed as drops or vendor buys.

## v1.3.0

### Added
- **HUD opacity slider:** adjust the guide's transparency (`20%–100%`) from Options or `/slg opacity <20-100>`.
- **Target current step keybind:** bind a key in Options or **ESC -> Key Bindings -> Sharpie's Leveling Guide** to target the NPC or mob for your current step (with optional bindings for the step action button and Next / Skip Step). The HUD target button displays your bound key.
- **Closest farm spots with mob levels:** Tailoring, Leatherworking, Blacksmithing, Engineering, Alchemy and Cooking now include multiple farming spots across both continents, picking the closest camp to where you are with color-coded mob levels and clickable pins to switch spots.

### Fixed
- **Farm pins on dry land:** moved farm spots across both continents off water, cliffs and zone borders onto real camps and shorelines (including Redridge Gnolls, Lake Everstill, The Loch, Azshara, Duskwood and Tyr's Hand).
- **Stormwind bridges & lakes:** walking routes from Stormwind canal bridges stay on the bridge and streets instead of dropping into the water, and routes strongly prefer roads and bridges over swimming across lakes.
- **Minimap tracking in indoor cities:** minimap route lines stay locked to the terrain while moving in Ironforge and Undercity instead of drifting.
- **World Map waypoint sync:** clicking a pin while the World Map is open moves the game's gold waypoint right away instead of leaving the previous one behind.
- **Nearby step alert:** no longer shows a duplicate nearby notice for the same NPC you are already heading to.

## v1.2.0

### Added
- **All 12 professions to 300:** Tailoring, Enchanting, Alchemy, Leatherworking, Blacksmithing and Engineering guides (`/slg prof`). Alchemy follows Forever's changes (Healing Potions moved to First Aid).
- **As You Go or AH Power:** level a profession alongside your character from what you have, or buy everything at the Auction House. One click in the guide's footer switches (`/slg prof mode`). As You Go shows whether you're on pace for your level, what you can craft now from your bags and bank, and the next gear you can make.
- **Shopping list** (`/slg shop`): the mats you still need for the current bracket or all the way to 300, split into Auction House and vendor, with the parts you already have taken off. At the Auction House, one click searches for a mat in TSM, Auctionator or the game's Auction House.
- **Auction House prices** are captured while you search the Auction House, and TSM's current prices are used before its older averages.
- **Closest trainer and vendor:** the guide sends you to the nearest one, and clickable pins in the guide switch city or lead you to a recipe seller.
- **Recipes from vendors and drops** are listed in each crafting guide, and the guide tells you when one is already in your bags.
- **Free cloth:** Tailoring and First Aid show camps where you can farm cloth yourself.
- **Flights, boats, zeppelins, the tram and portals** show as dashed gold lines, and flights follow their real paths. New flights are recorded as you take them.

### Improved
- **Faster 1-60 routes:** about 6 hours less for Alliance and about 7 hours less for Horde, with less running back and forth between hubs.
- **AoE Mage route:** every camp checked. Camps with casters, nets or the wrong faction's mobs are replaced, warnings added where needed, and Hearthstone binds at Lakeshire and Menethil Harbor.

### Fixed
- **Enchanting:** the brackets and recipes now match Forever's trainers, and the recipe names match your spellbook.
- **Flight paths:** only the flight paths you've actually learned are used.
- **Stormwind:** routes from small courtyards, lawns and the harbor follow the streets instead of a straight line across canals and buildings.
- **Auto training** works with Forever's trainer window, including stops with several spells to learn.
- **Mountains:** routes such as Menethil Harbor to Ironforge take the flight instead of a straight walk through the mountains.
- The boats from Auberdine to Stormwind, Menethil Harbor and Southshore send you to the right pier.

### Performance
- No more frame drops at quest turn-ins or while the map lines update, and less work while you stand still.

## v1.1.0

### Added
- **Professions (1–300)** (`/slg prof`): dedicated Chapters tab with live skill-tracking routes (`GetProfessions` / `SKILL_LINES_CHANGED`) for **First Aid**, **Cooking**, **Fishing**, **Herbalism**, **Mining** (hybrid smelting + ore loops), and **Skinning**, with faction-filtered trainers, book vendors, Artisan unlock quests, and gathering zone loops.
  - **Live AH-Smart Pricing:** **Cooking (1–300)** dynamically evaluates Fish, Meat, and Clam options per bracket against your live **TSM** or **Auctionator** AH prices (crediting mats already in bags/bank as `0c` and scaling craft counts to your exact current skill), auto-refreshing after AH visits or via `/slg prof refresh`.
- **UP NEXT Under-Box** (`/slg upcoming`): collapsible panel tucked below the main HUD previewing the next 1–6 upcoming steps (plus next-chapter preview), with hover tooltips, click-to-jump, and Display options.
- **1-Click Leveling ↔ Professions Swap** (`/slg swap`): clickable quick-swap link in the HUD footer left (plus per-pack last-chapter memory in Chapters) to bounce back and forth between your exact leveling step and your profession guide without losing your place.

### Performance & Memory
- Restricted `UNIT_SPELLCAST_SUCCEEDED` to `"player"` only (eliminating full HUD/pin rebuilds triggered by nearby city and combat spellcasts).
- Decoupled dynamic waypoint/camp checks in `Arrow.lua` from 20 Hz to 2 Hz while keeping smooth 20 Hz rotation, pre-computed hex colors, dirty-checked arrow text/rotation updates, and cached static waypoint world coordinates in `MapData.lua`.
- Coalesced burst events (`C_Timer.After(0.05)`), added a mob-kill `PLAYER_XP_UPDATE` fast path, cached sticky label lookups, skipped redundant `Pins:Rebuild()` calls when on the same step/objective, removed per-refresh UI row closures, gated `ItemBar`'s proximity heartbeat on player movement (with slot signature caching), and deferred the 5 AoE Mage guide files to Alliance-only.

## v1.0.0

First public release, for **WoW Forever**.

### Guides
- **Alliance & Horde 1–60 leveling routes** covering every race's starting zone (including **Zephras Isle**) and WoW Forever's custom zones (**Riverglades**, **Shen'dralas**, **Azshara**, **Mount Hyjal**).
  - **Class-aware:** essential class quests and class trainers are woven directly into the route for each class, while other classes' and races' steps stay hidden.
  - **XP-paced:** routes track cumulative 1–60 XP and include optional dense-camp grind checkpoints where needed (auto-skipped whenever you are already on level).
- **1–60 Frost AoE Mage route** (Alliance), with safe-level camp warnings, multi-camp rotations, and optional BiS gear and Zul'Farrak solo chapters.
- **Completionist (Loremaster) mode** for both factions: every quest in every zone ordered into clean hub loops, with live `[Done/Total]` progress, **Follow Player Level** gating (always keeps uncompleted lower-level quests visible and unlocks higher-level quests as you level up), and toggles for **World**, **Dungeons**, **Class**, **Professions**, **Events/PvP**, **Repeatables**, and **Hide 100%**.

### Navigation & Map
- **Directional Arrow** that names the next unfinished objective and points to its exact spawn spot when it has one, plus nearby-step alerts.
- **Terrain-aware walking routes** on the world map and minimap that follow roads and route around hills, water, buildings, and trees — including caves, multi-floor cities (Ironforge, Undercity, Thunder Bluff), and elevators (Undercity, Thunder Bluff, Great Lift).
- **Travel routing** across known flight paths, boats, zeppelins, the Deeprun Tram, and portals whenever they beat walking.
- **World map & minimap pins** for all camps on the current step and upcoming steps, plus optional Blizzard waypoint marker and TomTom sync.

### HUD, Quest Item Bar & Automation
- **Drag-anywhere HUD** with clickable objective checkboxes (check or uncheck individual actions, sticky goals, and note steps), 1-click target/use/cast action button, live **XP/hr** tracking, and smart step-back (`<` stays live on missed quests; `Shift+>` resumes the next uncompleted step).
- **Floating Quest Item Bar** (`/slg itembar`, `/slg itembar test`): movable 1-click secure bar that automatically appears in a usable quest item's step area (backed by 1,356 WoW Forever quest-item mappings) and hides once the objective finishes.
- **Automation:** auto quest accept, auto turn-in, exact spell auto-training, auto hearthstone binding, auto flight selection, and first-click flight path discovery tracking (hold **Shift** to interact manually).
- **Options & Profiles** (`/slg options`, `/slg profiles`): Gear-Judge-themed settings panel with Display, Map & Routes, Auto & Completionist, and multi-character profile support.
- **Sharpie's Gear Judge integration:** automatically picks the quest reward that scores as your best upgrade when Sharpie's Gear Judge is installed.
