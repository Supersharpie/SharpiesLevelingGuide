-- ============================================================================
-- Sharpie's Leveling Guide — FishPools.lua
-- Saves the spot of every fishing pool you fish (schools, wreckage, oil spills)
-- for the whole account, and turns a zone's saved pools into a looping route
-- for the Fishing guide.
-- Copyright (c) 2026 SuperSharpie. All Rights Reserved.
-- ============================================================================

local _, SLG = ...
local FishPools = {}
SLG.FishPools = FishPools

local BOBBER_IDS = { [35591] = true }  -- open water: loot comes from the bobber
local CAST_YARDS = 15                  -- pools sit about a cast in front of you
local MERGE_YARDS = 25                 -- a catch this close to a saved spot is the same spot
local MAX_PER_ZONE = 150
local MIN_ROUTE = 2                    -- saved pools a zone needs before it gets a route
local MAX_ROUTE = 20

-- Account-wide store, outside the per-profile proxy: SLG_DB.fishPools[mapID] = { pool, ... }
local function Store()
    if type(SLG_DB) ~= "table" then return nil end
    local s = rawget(SLG_DB, "fishPools")
    if type(s) ~= "table" then
        s = {}
        rawset(SLG_DB, "fishPools", s)
    end
    return s
end

local function ParseGUID(guid)
    if type(guid) ~= "string" then return nil end
    local kind, _, _, _, _, id = strsplit("-", guid)
    return kind, tonumber(id)
end

local function ZoneName(mapID)
    local info = C_Map and C_Map.GetMapInfo and C_Map.GetMapInfo(mapID)
    return info and info.name or nil
end

-- the spot about one cast in front of the player, as zone % and world yards
local function PoolPosition()
    local MD = SLG.MapData
    if not MD then return nil end
    local cont, wx, wy, mapID, mx, my = MD:GetPlayerWorldPos()
    if not mapID or not mx then return nil end
    local facing = GetPlayerFacing and GetPlayerFacing()
    if cont and wx and facing and C_Map.GetMapPosFromWorldPos and CreateVector2D then
        -- world +X is north and +Y is west; facing 0 = north, pi/2 = west
        local tx = wx + math.cos(facing) * CAST_YARDS
        local ty = wy + math.sin(facing) * CAST_YARDS
        local ok, _, pos = pcall(C_Map.GetMapPosFromWorldPos, cont, CreateVector2D(tx, ty), mapID)
        if ok and pos and pos.x and pos.x > 0 and pos.x < 1 and pos.y > 0 and pos.y < 1 then
            return mapID, pos.x * 100, pos.y * 100, cont, tx, ty
        end
    end
    return mapID, mx, my, cont, wx, wy
end

local function MainCatch(pool)
    local bestId, bestN = nil, 0
    for id, n in pairs(pool.catch or {}) do
        if n > bestN then bestId, bestN = id, n end
    end
    return bestId
end

function FishPools:PoolLabel(pool)
    if pool.name then return pool.name end
    local id = MainCatch(pool)
    local name = id and SLG.GetItemInfo and SLG.GetItemInfo(id)
    if name then
        name = name:gsub("^Raw ", ""):gsub("^Large Raw ", "")
        return name .. " pool"
    end
    return "Fishing pool"
end

function FishPools:Record(objectId, itemIds, poolName)
    local s = Store()
    if not s then return end
    local mapID, x, y, cont, wx, wy = PoolPosition()
    if not mapID then return end
    local list = s[mapID]
    if not list then
        list = {}
        s[mapID] = list
    end

    local now = time and time() or 0
    for _, p in ipairs(list) do
        if p.cont == cont and p.wx and wx then
            local dx, dy = p.wx - wx, p.wy - wy
            if dx * dx + dy * dy <= MERGE_YARDS * MERGE_YARDS then
                -- the same spawn spot: nudge it toward the new reading and count the catch
                local n = p.n or 1
                local w = 1 / (n + 1)
                p.x = p.x + (x - p.x) * w
                p.y = p.y + (y - p.y) * w
                p.wx = p.wx + (wx - p.wx) * w
                p.wy = p.wy + (wy - p.wy) * w
                p.n = n + 1
                p.last = now
                p.obj = objectId or p.obj
                p.name = poolName or p.name
                p.catch = p.catch or {}
                for _, id in ipairs(itemIds) do p.catch[id] = (p.catch[id] or 0) + 1 end
                self:Changed()
                return false
            end
        end
    end

    local pool = { x = x, y = y, cont = cont, wx = wx, wy = wy, n = 1, last = now, obj = objectId, name = poolName, catch = {} }
    for _, id in ipairs(itemIds) do pool.catch[id] = (pool.catch[id] or 0) + 1 end
    if #list >= MAX_PER_ZONE then
        -- forget the spot fished longest ago
        local oldIdx, oldT = 1, math.huge
        for i, p in ipairs(list) do
            if (p.last or 0) < oldT then oldIdx, oldT = i, p.last or 0 end
        end
        table.remove(list, oldIdx)
    end
    list[#list + 1] = pool
    self:Changed()
    self:OnNewPool(mapID)
    return true
end

local function Debug(fmt, ...)
    if FishPools.debug then SLG:Print("|cff44ddffPool debug:|r " .. string.format(fmt, ...)) end
end

-- ----------------------------------------------------------------------------
-- Forever credits pool loot to the bobber, so a pool is known from its tooltip:
-- hovering the pool shows e.g. "Oily Blackmouth School". A catch soon after,
-- from about the same spot, is that pool's.
-- ----------------------------------------------------------------------------
local HOVER_SECONDS = 30   -- hover, cast, wait for the bite, loot
local HOVER_YARDS = 10     -- you can't have walked off to other water
local POOL_PATTERNS = {
    " School$", " Swarm$", "Wreckage", "Debris", "Oil Spill", "Elemental Water", " Shoal$", "Fishing Pool",
}

local function IsSecret(v)
    return issecretvalue and issecretvalue(v) or false
end

local function IsPoolName(name)
    -- some tooltips (action buttons, units) carry secret text: never compare it
    if IsSecret(name) or type(name) ~= "string" or name == "" then return false end
    for _, pat in ipairs(POOL_PATTERNS) do
        if name:find(pat) then return true end
    end
    return false
end

local lastHover  -- { name, t, cont, wx, wy }

local function CheckTooltip()
    local fs = _G.GameTooltipTextLeft1
    local ok, name = pcall(function() return fs and fs:GetText() end)
    if not ok or not IsPoolName(name) then return end
    local cont, wx, wy = SLG.MapData and SLG.MapData:GetPlayerWorldPos()
    local now = GetTime()
    if FishPools.debug and not (lastHover and lastHover.name == name and now - lastHover.t < 5) then
        Debug("hovered %s", name)
    end
    lastHover = { name = name, t = now, cont = cont, wx = wx, wy = wy }
end

-- the pool hovered (or marked) just before this catch, if you are still where you were then.
-- Returns found, poolName (the name is nil for a marked pool you never hovered).
local function RecentPool()
    local h = lastHover
    if not h or GetTime() - h.t > HOVER_SECONDS then return false end
    local cont, wx, wy = SLG.MapData:GetPlayerWorldPos()
    if h.wx and wx then
        if h.cont ~= cont then return false end
        local dx, dy = h.wx - wx, h.wy - wy
        if dx * dx + dy * dy > HOVER_YARDS * HOVER_YARDS then return false end
    end
    return true, h.name
end

-- Controller and keybind players never hover the pool: the "Mark fishing pool" binding
-- (or /slg markpool) does the same job. Catches in the next 30 s from here save the pool.
function FishPools:MarkPool()
    local cont, wx, wy = SLG.MapData:GetPlayerWorldPos()
    local keepName = lastHover and lastHover.name and GetTime() - lastHover.t <= HOVER_SECONDS and lastHover.name or nil
    lastHover = { name = keepName, t = GetTime(), cont = cont, wx = wx, wy = wy, marked = true }
    SLG:Print("|cff44ddffPool marked.|r Your catches here in the next 30 seconds save it.")
end

if GameTooltip then
    GameTooltip:HookScript("OnShow", function()
        CheckTooltip()
        -- world-object tooltips can fill their text a frame after showing
        if C_Timer and C_Timer.After then C_Timer.After(0, CheckTooltip) end
    end)
end
-- A tooltip already on screen (say, the bobber's) can switch to the pool without a new OnShow:
-- the tooltip data callback sees every refill. Read-only: nothing is added to the tooltip.
-- Only world-object tooltips (pools): item, spell and action tooltips are left alone.
local OBJECT_TIP = Enum and Enum.TooltipDataType and Enum.TooltipDataType.Object
if OBJECT_TIP and TooltipDataProcessor and TooltipDataProcessor.AddTooltipPostCall then
    TooltipDataProcessor.AddTooltipPostCall(OBJECT_TIP, function(tt)
        if tt == GameTooltip then pcall(CheckTooltip) end
    end)
end

function FishPools:OnLootOpened()
    local fishing = IsFishingLoot and IsFishingLoot()
    Debug("loot ready, fishing loot = %s, slots = %s", tostring(fishing), tostring(GetNumLootItems and GetNumLootItems()))
    if not fishing then return end
    if not GetLootSourceInfo then return end
    local objectId, isPool
    local items = {}
    for slot = 1, (GetNumLootItems and GetNumLootItems() or 0) do
        local guid = GetLootSourceInfo(slot)
        local kind, id = ParseGUID(guid)
        Debug("slot %d source %s (type %s, id %s)", slot, tostring(guid), tostring(kind), tostring(id))
        if kind == "GameObject" and id and not BOBBER_IDS[id] then
            isPool, objectId = true, id
        end
        local link = GetLootSlotLink and GetLootSlotLink(slot)
        local itemId = link and tonumber(link:match("item:(%d+)"))
        if itemId then items[#items + 1] = itemId end
    end
    local recent, poolName = RecentPool()
    if isPool or recent then
        local mapID, x, y = PoolPosition()
        Debug("%s at map %s (%.1f, %.1f)", poolName or (isPool and ("pool object " .. tostring(objectId)) or "marked pool"), tostring(mapID), x or 0, y or 0)
        self:Record(objectId, items, poolName)
        if lastHover then lastHover.t = GetTime() end  -- fishing the same pool again keeps it live
    else
        Debug("no pool hovered or marked in the last %d s here, nothing saved (open water?)", HOVER_SECONDS)
    end
end

-- ----------------------------------------------------------------------------
-- Map layer data: saved pools per zone map and per continent, rebuilt only after a save
-- ----------------------------------------------------------------------------
FishPools.rev = 0
local contCache, contCacheRev = {}, -1

function FishPools:Changed()
    self.rev = self.rev + 1
    if SLG.Pins and SLG.Pins.RefreshVisibility then SLG.Pins:RefreshVisibility() end
end

-- every saved pool on one continent (any zone), for the minimap
function FishPools:ContinentPools(cont)
    if contCacheRev ~= self.rev then
        contCache, contCacheRev = {}, self.rev
        for _, list in pairs(Store() or {}) do
            for _, p in ipairs(list) do
                if p.cont and p.wx then
                    local c = contCache[p.cont]
                    if not c then c = {}; contCache[p.cont] = c end
                    c[#c + 1] = p
                end
            end
        end
    end
    return contCache[cont]
end

-- saved pools stored under exactly this map (zone maps only), for the world map
function FishPools:MapPools(mapID)
    local s = Store()
    return s and mapID and s[mapID]
end

-- saved pools of one zone (by name or map ID)
function FishPools:GetZonePools(zone)
    local s = Store()
    local mapID = SLG.MapData and SLG.MapData:GetMapID(zone)
    return (s and mapID and s[mapID]) or {}, mapID
end

function FishPools:CountZone(zone)
    return #(self:GetZonePools(zone))
end

-- A nearest-first loop through a zone's saved pools, starting from the one closest to you.
-- Returns a waypoint list the guide's multi-camp stepping already understands.
function FishPools:BuildRoute(zone)
    local pools, mapID = self:GetZonePools(zone)
    if #pools < MIN_ROUTE then return nil end
    local zoneName = ZoneName(mapID) or (type(zone) == "string" and zone) or tostring(mapID)

    local pCont, px, py = SLG.MapData:GetPlayerWorldPos()
    local left = {}
    for i, p in ipairs(pools) do left[i] = p end
    local cx, cy
    if pCont and px and left[1].cont == pCont then cx, cy = px, py end

    local route = {}
    while #left > 0 and #route < MAX_ROUTE do
        local bestI, bestD = 1, math.huge
        if cx then
            for i, p in ipairs(left) do
                if p.wx then
                    local dx, dy = p.wx - cx, p.wy - cy
                    local d = dx * dx + dy * dy
                    if d < bestD then bestI, bestD = i, d end
                end
            end
        else
            -- not in this zone: start from the most-fished spot
            local most = -1
            for i, p in ipairs(left) do
                if (p.n or 0) > most then bestI, most = i, p.n or 0 end
            end
        end
        local p = table.remove(left, bestI)
        cx, cy = p.wx, p.wy
        route[#route + 1] = {
            zone = zoneName, x = math.floor(p.x * 10 + 0.5) / 10, y = math.floor(p.y * 10 + 0.5) / 10,
            radius = 25, pool = true, label = self:PoolLabel(p),
        }
    end
    return route, zoneName, #pools
end

-- First zone in `zones` (names, in order of preference) with enough saved pools for a route.
function FishPools:BestRouteFor(zones)
    local seen = {}
    for _, z in ipairs(zones) do
        if z and not seen[z] then
            seen[z] = true
            if self:CountZone(z) >= MIN_ROUTE then
                local route, zoneName, n = self:BuildRoute(z)
                if route then return route, zoneName, n end
            end
        end
    end
end

-- A new spot was saved: if the Fishing step on screen routes through this zone, redraw it.
function FishPools:OnNewPool(mapID)
    local E = SLG.Engine
    local g = E and E.currentGuide
    local st = g and g.steps and g.steps[E.stepIdx]
    if not st or not st._fishZones then return end
    local match
    for z in pairs(st._fishZones) do
        if SLG.MapData:GetMapID(z) == mapID then match = z; break end
    end
    if not match then return end
    -- the loop is re-ordered, so the old visited marks no longer line up
    if SLG_CharDB.visitedCamps and SLG_CharDB.visitedCamps[g.id] then
        SLG_CharDB.visitedCamps[g.id][E.stepIdx] = nil
    end
    if g.isDynamicProf and SLG.Professions and SLG.Professions.RefreshAll then
        SLG.Professions:RefreshAll(false)
    end
    local zn = ZoneName(mapID) or match
    SLG:Print(string.format("Saved a new fishing pool in |cff00ccff%s|r (%d saved there).", zn, self:CountZone(mapID)))
end

-- Fast-loot addons (DaylightUI, Leatrix Plus) take the loot on LOOT_READY, before LOOT_OPENED
-- ever fires, so read the catch on whichever comes first, once per loot.
local ev = CreateFrame("Frame")
ev:RegisterEvent("LOOT_READY")
ev:RegisterEvent("LOOT_OPENED")
ev:RegisterEvent("LOOT_CLOSED")
local handled = false
ev:SetScript("OnEvent", function(_, event)
    if event == "LOOT_CLOSED" then handled = false; return end
    if handled then return end
    handled = true
    if C_Timer and C_Timer.After then C_Timer.After(1, function() handled = false end) end
    local ok, err = pcall(FishPools.OnLootOpened, FishPools)
    if not ok and (FishPools.debug or not FishPools._errShown) then
        FishPools._errShown = true
        SLG:Print("|cffff5555Fishing pool save failed:|r " .. tostring(err))
    end
end)
