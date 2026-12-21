-- ============================================================================
-- Sharpie's Leveling Guide — MapData.lua
-- Native WoW Forever C_Map world-yard distance, bearing & dynamic proximity!
-- Copyright (c) 2026 SuperSharpie. All Rights Reserved.
-- ============================================================================

local _, SLG = ...
local MapData = {}
SLG.MapData = MapData
local atan2 = math.atan2 or math.atan

-- Standard Classic Era / Forever UiMapIDs (auto-augmented from C_Map at login!)
local ZONE_TO_MAPID = {
    -- Eastern Kingdoms
    ["Elwynn Forest"] = 1429,
    ["Stormwind City"] = 1453,
    ["Westfall"] = 1436,
    ["Redridge Mountains"] = 1433,
    ["Duskwood"] = 1431,
    ["Dun Morogh"] = 1426,
    ["Ironforge"] = 1455,
    ["Loch Modan"] = 1432,
    ["Wetlands"] = 1437,
    ["Hillsbrad Foothills"] = 1424,
    ["Alterac Mountains"] = 1416,
    ["Arathi Highlands"] = 1417,
    ["The Hinterlands"] = 1425,
    ["Badlands"] = 1418,
    ["Searing Gorge"] = 1427,
    ["Burning Steppes"] = 1428,
    ["Swamp of Sorrows"] = 1435,
    ["Blasted Lands"] = 1419,
    ["Stranglethorn Vale"] = 1434,
    ["Deadwind Pass"] = 1430,
    ["Western Plaguelands"] = 1422,
    ["Eastern Plaguelands"] = 1423,
    ["Tirisfal Glades"] = 1420,
    ["Silverpine Forest"] = 1421,
    ["Undercity"] = 1458,
    ["Deeprun Tram"] = 1453,
    -- Kalimdor
    ["Darkshore"] = 1439,
    ["Teldrassil"] = 1438,
    ["Darnassus"] = 1457,
    ["Ashenvale"] = 1440,
    ["Stonetalon Mountains"] = 1442,
    ["The Barrens"] = 1413,
    ["Dustwallow Marsh"] = 1445,
    ["Thousand Needles"] = 1441,
    ["Desolace"] = 1443,
    ["Feralas"] = 1444,
    ["Tanaris"] = 1446,
    ["Azshara"] = 1447,
    ["Felwood"] = 1448,
    ["Un'Goro Crater"] = 1449,
    ["Winterspring"] = 1452,
    ["Silithus"] = 1451,
    ["Moonglade"] = 1450,
    ["Durotar"] = 1411,
    ["Mulgore"] = 1412,
    ["Orgrimmar"] = 1454,
    ["Thunder Bluff"] = 1456,
    -- WoW Forever Custom Open-World Zones
    ["Mount Hyjal"] = 2482,
    ["Riverglades"] = 2548,
    ["Zephras Isle"] = 2521,
    ["Darkspear Islands"] = 2524,
    ["Shen'dralas"] = 2652,
    -- Battlegrounds
    ["Alterac Valley"] = 1459,
    ["Warsong Gulch"] = 1460,
    ["Arathi Basin"] = 1461,
}

local LOWER_TO_MAPID = {}
local MAPID_TO_NAME = {}

function MapData:Init()
    for name, id in pairs(ZONE_TO_MAPID) do
        LOWER_TO_MAPID[string.lower(name)] = id
        MAPID_TO_NAME[id] = name
    end
    -- Dynamically discover all Forever zones (including custom zones like Mount Hyjal!)
    if C_Map and C_Map.GetMapChildrenInfo then
        local roots = { 947, 1415, 1414 } -- Azeroth, Eastern Kingdoms, Kalimdor
        for _, rootId in ipairs(roots) do
            local ok, children = pcall(C_Map.GetMapChildrenInfo, rootId, nil, true)
            if ok and children then
                for _, info in ipairs(children) do
                    if info.name and info.mapID then
                        local low = string.lower(info.name)
                        if not LOWER_TO_MAPID[low] then
                            LOWER_TO_MAPID[low] = info.mapID
                        end
                        if not MAPID_TO_NAME[info.mapID] then
                            MAPID_TO_NAME[info.mapID] = info.name
                        end
                    end
                end
            end
        end
    end
end

function MapData:GetMapID(zoneName)
    if not zoneName then return nil end
    if type(zoneName) == "number" then return zoneName end
    return ZONE_TO_MAPID[zoneName] or LOWER_TO_MAPID[string.lower(zoneName)]
end

-- The arrow, the minimap and the map ask several times a frame; the player doesn't move within
-- one, so the answer is kept for the frame (each ask made two tables).
local posAt, pc, px, py, pm, pmx, pmy = -1
local function ReadPlayerWorldPos()
    if not C_Map or not C_Map.GetBestMapForUnit then return nil end
    local mapID = C_Map.GetBestMapForUnit("player")
    if not mapID then return nil end
    local pos = C_Map.GetPlayerMapPosition(mapID, "player")
    if not pos then return nil end
    if C_Map.GetWorldPosFromMapPos then
        local contID, worldPos = C_Map.GetWorldPosFromMapPos(mapID, pos)
        if contID and worldPos then
            return contID, worldPos.x, worldPos.y, mapID, pos.x * 100, pos.y * 100
        end
    end
    return nil, nil, nil, mapID, pos.x * 100, pos.y * 100
end

function MapData:GetPlayerWorldPos()
    local now = GetTime()
    if now ~= posAt then
        posAt = now
        pc, px, py, pm, pmx, pmy = ReadPlayerWorldPos()
    end
    return pc, px, py, pm, pmx, pmy
end

-- Active corpse location while the player is a ghost (supports same-zone AND cross-zone graveyards).
function MapData:GetCorpseWaypoint()
    if not (UnitIsGhost and UnitIsGhost("player")) then return nil end
    if not (C_DeathInfo and C_DeathInfo.GetCorpseMapPosition and C_Map and C_Map.GetBestMapForUnit) then
        return nil
    end
    local pMapID = C_Map.GetBestMapForUnit("player")
    local targetMapID, pos = pMapID, pMapID and C_DeathInfo.GetCorpseMapPosition(pMapID)
    if not pos and pMapID and C_Map.GetMapInfo then
        local cur = pMapID
        for _ = 1, 4 do
            local info = C_Map.GetMapInfo(cur)
            if not info or not info.parentMapID or info.parentMapID == 0 then break end
            cur = info.parentMapID
            local cpos = C_DeathInfo.GetCorpseMapPosition(cur)
            if cpos then
                targetMapID, pos = cur, cpos
                if C_Map.GetMapInfoAtPosition then
                    local zinfo = C_Map.GetMapInfoAtPosition(cur, cpos.x, cpos.y)
                    if zinfo and zinfo.mapID then
                        local zpos = C_DeathInfo.GetCorpseMapPosition(zinfo.mapID)
                        if zpos then
                            targetMapID, pos = zinfo.mapID, zpos
                        end
                    end
                end
                break
            end
        end
    end
    if not (targetMapID and pos and pos.x and pos.y) then return nil end
    local info = C_Map.GetMapInfo and C_Map.GetMapInfo(targetMapID)
    local zoneName = MAPID_TO_NAME[targetMapID] or (info and info.name) or targetMapID
    if type(zoneName) == "string" then
        MAPID_TO_NAME[targetMapID] = zoneName
        LOWER_TO_MAPID[string.lower(zoneName)] = targetMapID
    end
    return {
        zone = zoneName,
        mapID = targetMapID,
        x = math.floor(pos.x * 1000 + 0.5) / 10,
        y = math.floor(pos.y * 1000 + 0.5) / 10,
        isCorpse = true,
    }
end

local worldPosCache = {}
local worldPosCacheCount = 0
local scratchVec = nil

function MapData:GetWaypointWorldPos(zoneName, x, y)
    local mapID = self:GetMapID(zoneName)
    if not mapID or not x or not y then return nil end
    local key = mapID .. ":" .. x .. ":" .. y
    local cached = worldPosCache[key]
    if cached then
        return cached[1], cached[2], cached[3], mapID
    end
    if C_Map and C_Map.GetWorldPosFromMapPos and CreateVector2D then
        if not scratchVec then
            scratchVec = CreateVector2D(x / 100, y / 100)
        elseif scratchVec.SetXY then
            scratchVec:SetXY(x / 100, y / 100)
        else
            scratchVec.x = x / 100
            scratchVec.y = y / 100
        end
        local contID, worldPos = C_Map.GetWorldPosFromMapPos(mapID, scratchVec)
        if contID and worldPos then
            if worldPosCacheCount > 1500 then
                worldPosCache = {}
                worldPosCacheCount = 0
            end
            worldPosCache[key] = { contID, worldPos.x, worldPos.y }
            worldPosCacheCount = worldPosCacheCount + 1
            return contID, worldPos.x, worldPos.y, mapID
        end
    end
    return nil, nil, nil, mapID
end

-- Returns distance (yards), angle (radians from north, counter-clockwise like GetPlayerFacing),
-- sameContinent (bool), targetMapID
function MapData:GetVectorToWaypoint(zoneName, x, y)
    local pCont, px, py, pMapID, pmx, pmy = self:GetPlayerWorldPos()
    local tCont, tx, ty, tMapID = self:GetWaypointWorldPos(zoneName, x, y)

    if pCont and tCont then
        if pCont ~= tCont then
            return nil, nil, false, tMapID
        end
        -- WoW World coords: +X is North, +Y is West!
        local dx = tx - px -- north delta
        local dy = ty - py -- west delta
        local dist = math.sqrt(dx * dx + dy * dy)
        -- GetPlayerFacing(): 0 = North, pi/2 = West, pi = South, 3pi/2 = East
        local angle = atan2(dy, dx)
        if angle < 0 then angle = angle + (math.pi * 2) end
        return dist, angle, true, tMapID
    end

    -- Fallback: same mapID percentage math (approx ~25 yd per 1% in average zone)
    if pMapID and tMapID and pMapID == tMapID and pmx and pmy then
        local dx = (y - pmy) * -25 -- north is -Y on map
        local dy = (x - pmx) * -25 -- west is -X on map
        local dist = math.sqrt(dx * dx + dy * dy)
        local angle = atan2(dy, dx)
        if angle < 0 then angle = angle + (math.pi * 2) end
        return dist, angle, true, tMapID
    end
    return nil, nil, false, tMapID
end

-- distance (yd) and angle (like GetVectorToWaypoint) from the player to a world point
function MapData:GetVectorToWorld(cont, X, Y)
    local pCont, px, py = self:GetPlayerWorldPos()
    if not pCont or pCont ~= cont or not px then return nil end
    local dx, dy = X - px, Y - py
    local angle = atan2(dy, dx)
    if angle < 0 then angle = angle + (math.pi * 2) end
    return math.sqrt(dx * dx + dy * dy), angle
end

-- ============================================================================
-- Sequential Choke-Point Breadcrumbs + Dynamic Nearest-Camp Auto-Cycler
-- 1. If step.path exists, routes through each tunnel/gate/lift/pass IN ORDER
--    (automatically skipping earlier breadcrumbs if player is already past them!).
-- 2. Otherwise (or after clearing all path breadcrumbs), picks the NEAREST
--    unvisited camp on multi-camp AoE steps and loops cleanly!
-- Returns: wp, campIdx, campTotal, unvisitedCount, viaLabel
-- ============================================================================
function MapData:SelectBestWaypoint(guideId, stepIdx, step)
    if not step then
        return nil, nil, 0, 0, nil
    end

    -- 1. Sequential Choke-Point Path Breadcrumbs (tunnels, passes, lifts, gates)
    if step.path and #step.path > 0 then
        SLG_CharDB.visitedPath = SLG_CharDB.visitedPath or {}
        SLG_CharDB.visitedPath[guideId] = SLG_CharDB.visitedPath[guideId] or {}
        local cleared = SLG_CharDB.visitedPath[guideId][stepIdx] or 0
        local pCount = #step.path
        local finalWp = step.waypoints and step.waypoints[1]

        -- Compute distance to final destination (to skip stale earlier breadcrumbs if already close!)
        local finalDist, _, finalSameCont = nil, nil, false
        if finalWp then
            finalDist, _, finalSameCont = self:GetVectorToWaypoint(finalWp.zone, finalWp.x, finalWp.y)
        end

        -- Advance past any breadcrumb the player has reached OR is already past!
        while cleared < pCount do
            local nextIdx = cleared + 1
            local bc = step.path[nextIdx]
            local dist, _, sameCont = self:GetVectorToWaypoint(bc.zone, bc.x, bc.y)
            local arriveR = bc.radius or 45

            local arrived = sameCont and dist and dist <= arriveR
            local alreadyCloserToFinal = finalSameCont and finalDist and sameCont and dist
                and (finalDist + 60 < dist) and (finalDist < 450)
            local alreadyCloserToLater = false
            if not arrived and nextIdx < pCount and sameCont and dist then
                local later = step.path[nextIdx + 1]
                local lDist, _, lSame = self:GetVectorToWaypoint(later.zone, later.x, later.y)
                if lSame and lDist and (lDist + 80 < dist) then
                    alreadyCloserToLater = true
                end
            end

            if arrived or alreadyCloserToFinal or alreadyCloserToLater then
                cleared = nextIdx
                SLG_CharDB.visitedPath[guideId][stepIdx] = cleared
            else
                local bcLabel = bc.label or (bc.zone .. " Pass")
                local via = string.format("Via: %s [%d/%d]", bcLabel, nextIdx, pCount)
                return bc, 1, 1, 1, via
            end
        end
    end

    if not step.waypoints or #step.waypoints == 0 then
        return nil, nil, 0, 0, nil
    end

    local wps = step.waypoints
    -- Deduplicate loop-closing waypoint (e.g. [A, B, C, A] -> 3 unique camps)
    local count = #wps
    if count >= 2 then
        local first, last = wps[1], wps[count]
        if first.zone == last.zone and math.abs(first.x - last.x) < 0.2 and math.abs(first.y - last.y) < 0.2 then
            count = count - 1
        end
    end

    if count == 1 then
        return wps[1], 1, 1, 1, nil
    end

    SLG_CharDB.visitedCamps[guideId] = SLG_CharDB.visitedCamps[guideId] or {}
    local visited = SLG_CharDB.visitedCamps[guideId][stepIdx]
    if not visited then
        visited = {}
        SLG_CharDB.visitedCamps[guideId][stepIdx] = visited
    end

    -- First check if player arrived at ANY unvisited camp -> mark visited
    local unvisitedCount = 0
    for i = 1, count do
        if not visited[i] then
            local wp = wps[i]
            local dist, _, sameCont = self:GetVectorToWaypoint(wp.zone, wp.x, wp.y)
            local arriveR = math.max(25, math.min(60, wp.radius or 40))
            if sameCont and dist and dist <= arriveR then
                visited[i] = true
            else
                unvisitedCount = unvisitedCount + 1
            end
        end
    end

    -- All camps cleared -> loop cleanly!
    if unvisitedCount == 0 then
        for i = 1, count do visited[i] = nil end
    end

    -- Pick the NEAREST unvisited camp, but keep the one you're heading to until you reach it,
    -- unless another is much closer (walking around a camp used to flip the arrow between camps)
    local bestIdx, bestDist = nil, 1e9
    local cur, curDist = visited.cur, nil
    for i = 1, count do
        if not visited[i] then
            local wp = wps[i]
            local dist, _, sameCont = self:GetVectorToWaypoint(wp.zone, wp.x, wp.y)
            if sameCont and dist then
                if i == cur then curDist = dist end
                if dist < bestDist then
                    bestDist = dist
                    bestIdx = i
                end
            elseif not bestIdx then
                bestIdx = i
            end
        end
    end

    if curDist and bestIdx ~= cur and not (bestDist + 40 < curDist and bestDist < curDist * 0.6) then
        bestIdx = cur
    end
    bestIdx = bestIdx or 1
    visited.cur = bestIdx
    return wps[bestIdx], bestIdx, count, unvisitedCount, nil
end
