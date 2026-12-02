# Sharpie's Leveling Guide - Version History

## v1.1.0

### Added
- **Professions (1–300)** (`/slg prof`): dedicated Chapters tab with live skill-tracking routes (`GetProfessions` / `SKILL_LINES_CHANGED`) for all 12 WoW Forever professions — **Secondary** (First Aid, Cooking, Fishing), **Gathering** (Herbalism, Mining, Skinning), and **Primary Crafting** (Tailoring, Enchanting, Alchemy, Leatherworking, Blacksmithing, Engineering) — including faction-filtered trainers, book vendors, Artisan unlock quests, and gathering zone loops.
  - **Live AH-Smart Pricing:** dynamically evaluates candidate recipes per bracket across Cooking and all 6 Primary Crafting professions against your live **TSM** or **Auctionator** AH prices (crediting mats already in bags/bank as `0c` and scaling craft counts to your exact current skill), auto-refreshing after AH visits or via `/slg prof refresh`. Built for WoW Forever (including Alchemy without Healing Potions, which moved to First Aid).
  - **1-Click Profession Shopping List** (`Shopping List` button in the HUD footer on any profession guide, or `/slg shop`): aggregates remaining mats across **Current Bracket** or **All to 300**, splits **Auction House** vs **Vendor / Recipes**, tracks live bags+bank inventory with a **Hide Owned** toggle, clicks directly into the Auction House search bar when open (Blizzard AH / Auctionator), and includes **Refresh Prices** + **Copy List**.
- **UP NEXT Under-Box** (`/slg upcoming`): collapsible panel tucked below the main HUD previewing the next 1–6 upcoming steps (plus next-chapter preview), with hover tooltips, click-to-jump, and Display options.
- **1-Click Leveling ↔ Professions Swap** (`/slg swap`): clickable quick-swap link in the HUD footer left (plus per-pack last-chapter memory in Chapters) to bounce back and forth between your exact leveling step and your profession guide without losing your place.

### Fixed
- **Loch Modan Timed Quests (AoE Mage):** separated *A Hunter's Boast* (`257`) and *A Hunter's Challenge* (`258`) from *Crocolisk Hunting* / *Twisting the Knife* so you never carry a 15-minute timer while hunting Crocolisks & Daggerfang.
- The boats from Auberdine to Stormwind, Menethil Harbor and Southshore now send you to the right pier, not the Teldrassil one.
- Stormwind: routes from the harbor follow the streets, instead of a straight line under the city.

### Performance & Memory
- **Eliminated quest turn-in & map-line FPS spikes (`Nav.lua` & `Pins.lua`):**
  - Replaced fixed `3,000`-cell A* slices and `400`-check string-pulling bursts with wall-clock time-budgeted slicing (`debugprofilestop`, capped at `2.0 ms/frame` for active routes and `0.8 ms/frame` for background upcoming grey legs), including mid-tile yields while decoding dense city layers, combat-pausing for background legs, deferred continent preloads, 1-slot tile/layer caching, `bit.band` wall checks, O(1) remaining-distance tracking, and reusable position tables.
  - Added full state dirty-checking to `Pins:LayoutMinimap()` and `Pins:LayoutWorld()` (0 widget calls while standing still), replaced per-point `atan2`/`sin`/`cos` minimap projection with a single-frame rotation matrix, pooled route-chain/point tables and reusable `Vector2D`, removed per-tick clip closures and table allocations, and cached polyline layer/thickness/color attributes.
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
