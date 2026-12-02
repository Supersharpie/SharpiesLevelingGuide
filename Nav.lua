-- ============================================================================
-- Sharpie's Leveling Guide — Nav.lua
-- Walking routes on a terrain grid built from the game's own map files
-- (SharpiesLevelingGuide_Nav_<continent>, each loaded the first time a route there is needed). Cells are 4.17 yd:
-- 0 blocked, 1 walk, 2 wade, 3 swim, 4 road, 5 steep, 6 wall (crossed only when there is
-- no other way: an NPC inside a building), 7 stacked surfaces (ground + building floors,
-- each with its height: cities, bridges, upper floors). Weighted A* runs a slice per
-- frame, then the path is pulled straight where that costs no more (roads stay roads).
-- Copyright (c) 2026 SuperSharpie. All Rights Reserved.
-- ============================================================================

local _, SLG = ...
local Nav = {}
SLG.Nav = Nav

local TILE = 1600 / 3
local UNIT = TILE / 128
local ORIGIN = 32 * TILE
local W = 8192                   -- cells per continent row (64 tiles x 128)
local COST = { [1] = 1.0, [2] = 1.3, [3] = 2.0, [4] = 0.8, [5] = 2.0, [6] = 40 }
local MIN_COST = 0.8
local DEFAULT_ROAD = 0.8    -- road cost vs open ground 1.0: a route walks up to 25% further to stay on a road

-- how much routes favour roads (SLG_DB.roadCost, 0.5 strong .. 1.0 none)
local function UseRoadCost()
    local rc = tonumber(SLG_DB and SLG_DB.roadCost) or DEFAULT_ROAD
    rc = math.max(0.5, math.min(1.0, rc))
    COST[4] = rc
    MIN_COST = rc
end
local HW = 1.2                   -- heuristic weight: slightly longer routes, far fewer cells searched
local PER_FRAME = 3000           -- cells expanded per frame
local MAX_EXPAND = 400000        -- give up past this (falls back to the straight line)
local SQ2 = math.sqrt(2)

local floor, abs, max, min, byte = math.floor, math.abs, math.max, math.min, string.byte

-- ----------------------------------------------------------------------------
-- Data
-- ----------------------------------------------------------------------------
local B52 = {}
do
    local s = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz"
    for i = 1, #s do B52[byte(s, i)] = i - 1 end
end

local decoded = {}      -- [cont][tileIndex] = 16384-char string of "0".."7"
local layerCache = {}   -- [cont][tileIndex] = { [cellInTile] = { z1, class1, z2, class2, ... } }
local EMPTY = {}

-- Each continent's walking map is its own load-on-demand addon: only the one a route needs is ever loaded.
local NAV_ADDON = {
    [0] = "SharpiesLevelingGuide_Nav_EasternKingdoms",
    [1] = "SharpiesLevelingGuide_Nav_Kalimdor",
    [2991] = "SharpiesLevelingGuide_Nav_ZephrasIsle",
}
local loadTried = {}

local function LoadData(name)
    if loadTried[name] then return end
    loadTried[name] = true
    local load = (C_AddOns and C_AddOns.LoadAddOn) or _G.LoadAddOn
    if load then pcall(load, name) end
end

-- the flight network (small, TravelData.lua in the guide itself): needed to plan any trip
function Nav:DataLoaded()
    return _G.SLG_NAV_TRAVEL ~= nil
end

local function DecodeTile(s)
    local parts, n = {}, 0
    for v, len in s:gmatch("([0-7])([A-Za-z]+)") do
        local count = 0
        for i = 1, #len do count = count * 52 + B52[byte(len, i)] end
        n = n + 1
        parts[n] = string.rep(v, count)
    end
    return table.concat(parts)
end

local function Fixed(s, i, w)
    local v = 0
    for k = i, i + w - 1 do v = v * 52 + B52[byte(s, k)] end
    return v
end

local function DecodeLayers(s)
    local out, i, n = {}, 1, #s
    while i <= n do
        local idx = Fixed(s, i, 3)
        local cnt = byte(s, i + 3) - 48
        i = i + 4
        local S = { m = {} }
        for k = 1, cnt do
            S[2 * k - 1] = (Fixed(s, i, 3) - 60000) / 2
            local b = byte(s, i + 3)
            if b >= 97 then
                -- a letter: this surface is the open ground (terrain)
                S[2 * k] = b - 97
                S.ground = k
            else
                S[2 * k] = b - 48
            end
            S.m[k] = Fixed(s, i + 4, 2)   -- steps blocked by a wall (bit per direction)
            i = i + 6
        end
        out[idx] = S
    end
    return out
end

local function Tile(cont, ti)
    local dc = decoded[cont]
    if not dc then dc = {}; decoded[cont] = dc end
    local t = dc[ti]
    if t == nil then
        local raw = _G.SLG_NAV_DATA and _G.SLG_NAV_DATA[cont] and _G.SLG_NAV_DATA[cont][ti]
        t = raw and DecodeTile(raw) or EMPTY
        dc[ti] = t
    end
    return t
end

-- cell value at global row, col
local function Cell(cont, r, c)
    if r < 0 or c < 0 or r >= W or c >= W then return 0 end
    local t = Tile(cont, floor(r / 128) * 64 + floor(c / 128))
    if t == EMPTY then return 0 end
    return byte(t, (r % 128) * 128 + (c % 128) + 1) - 48
end

-- the stacked surfaces of a layered cell (class 7): { z1, class1, z2, class2, ... }
local function Surfaces(cont, r, c)
    local lc = layerCache[cont]
    if not lc then lc = {}; layerCache[cont] = lc end
    local ti = floor(r / 128) * 64 + floor(c / 128)
    local t = lc[ti]
    if t == nil then
        local L = _G.SLG_NAV_DATA and _G.SLG_NAV_DATA.layers and _G.SLG_NAV_DATA.layers[cont]
        local raw = L and L[ti]
        t = raw and DecodeLayers(raw) or EMPTY
        lc[ti] = t
    end
    return t[(r % 128) * 128 + (c % 128)] or EMPTY
end

-- Load the walking maps for these continents ahead of time (the guide's upcoming steps), so a route is
-- ready the moment you arrive. Loading a continent can take a moment: never in combat, it waits.
local pendingPreload = {}
local preloadFrame = CreateFrame("Frame")
preloadFrame:SetScript("OnEvent", function(self)
    self:UnregisterEvent("PLAYER_REGEN_ENABLED")
    local list = {}
    for cont in pairs(pendingPreload) do list[#list + 1] = cont end
    pendingPreload = {}
    Nav:Preload(list)
end)

function Nav:Preload(conts)
    if not SLG_DB.useNav then return end
    for _, cont in ipairs(conts) do
        if NAV_ADDON[cont] and not (_G.SLG_NAV_DATA and _G.SLG_NAV_DATA[cont]) then
            if InCombatLockdown and InCombatLockdown() then
                pendingPreload[cont] = true
                preloadFrame:RegisterEvent("PLAYER_REGEN_ENABLED")
            else
                self:HasContinent(cont)
            end
        end
    end
end

function Nav:HasContinent(cont)
    local D = _G.SLG_NAV_DATA
    if not (D and D[cont]) and NAV_ADDON[cont] then
        LoadData(NAV_ADDON[cont])
        D = _G.SLG_NAV_DATA
    end
    return D ~= nil and D[cont] ~= nil
end

-- world (X north, Y west) <-> cell
local function ToCell(X, Y) return floor((ORIGIN - X) / UNIT), floor((ORIGIN - Y) / UNIT) end
local function ToWorld(r, c) return ORIGIN - (r + 0.5) * UNIT, ORIGIN - (c + 0.5) * UNIT end
Nav.ToCell, Nav.ToWorld = ToCell, ToWorld

-- ----------------------------------------------------------------------------
-- Search. A node is a cell and one of its surfaces: id = cell * 4 + surface (0 on plain ground).
-- Between stacked surfaces a step is walkable when the height change is at most DZ (stairs, ramps).
-- ----------------------------------------------------------------------------
local NB = { { -1, 0, 1 }, { 1, 0, 1 }, { 0, -1, 1 }, { 0, 1, 1 },
    { -1, -1, SQ2 }, { -1, 1, SQ2 }, { 1, -1, SQ2 }, { 1, 1, SQ2 } }
local DZ = { [1] = 3.0, [SQ2] = 4.2 }
-- on stacked floors a wall across a step costs what crossing a wall costs (never impossible: enclosed NPCs)
local STEP_WALL = 40
local REV = { 2, 1, 4, 3, 8, 7, 6, 5 }   -- the opposite of each of the eight steps
local function Blocked(mask, k)
    return mask and mask > 0 and floor(mask / 2 ^ (k - 1)) % 2 == 1
end

-- Lifts join every surface of their shaft (the lift cars are server objects, not in the map files).
-- World X, Y per lift; add one with /slg navcheck standing on it.
Nav.LIFTS = {
    [0] = {   -- Eastern Kingdoms
        { 1596, 292 }, { 1544, 241 }, { 1595, 189 },   -- Undercity (warcraftmaps.com)
    },
    [1] = {   -- Kalimdor
        { -1044, -34 }, { -1295, 177 },                -- Thunder Bluff (found in the map files: ground and mesa top in one shaft)
        { -4660, -1833 }, { -4667, -1852 },            -- The Great Lift, Barrens / Thousand Needles (two cars, found the same way)
    },
}
local LIFT_COST = 30            -- about 20 s of waiting and riding, in cell steps
local liftCells = {}

local function LiftCells(cont)
    if liftCells[cont] then return liftCells[cont] end
    local set = {}
    for _, L in ipairs(Nav.LIFTS[cont] or {}) do
        local r, c = floor((ORIGIN - L[1]) / UNIT), floor((ORIGIN - L[2]) / UNIT)
        for dr = -1, 1 do
            for dc = -1, 1 do set[(r + dr) * W + c + dc] = true end
        end
    end
    liftCells[cont] = set
    return set
end
local LAYERED = 7
local MAXS = 4

-- can you stand in this cell (at about height z, when it has stacked surfaces)?
local function Passable(cont, r, c, z, dz)
    local v = Cell(cont, r, c)
    if v ~= LAYERED then return COST[v] ~= nil end
    local S = Surfaces(cont, r, c)
    for k = 1, #S, 2 do
        if COST[S[k + 1]] and (not z or abs(S[k] - z) <= dz) then return true end
    end
    return false
end

local function Snap(cont, r, c)
    if Passable(cont, r, c) then return r, c end
    for rad = 1, 12 do
        for dr = -rad, rad do
            for dc = -rad, rad do
                if (abs(dr) == rad or abs(dc) == rad) and Passable(cont, r + dr, c + dc) then
                    return r + dr, c + dc
                end
            end
        end
    end
end

-- cost of walking straight from one cell to another (nil when blocked, or when it crosses stacked surfaces)
local function LineCost(cont, r1, c1, r2, c2)
    local dr, dc = r2 - r1, c2 - c1
    local L = math.sqrt(dr * dr + dc * dc)
    local n = floor(L * 2) + 1
    local tot = 0
    for i = 0, n - 1 do
        local t = (i + 0.5) / n
        local r, c = r1 + dr * t, c1 + dc * t
        local rf, rc, cf, cc = floor(r), math.ceil(r), floor(c), math.ceil(c)
        local a, b, d, e = COST[Cell(cont, rf, cf)], COST[Cell(cont, rf, cc)], COST[Cell(cont, rc, cf)], COST[Cell(cont, rc, cc)]
        if not (a and b and d and e) then return nil end
        tot = tot + max(a, b, d, e)
    end
    return tot * L / n
end

-- starts: list of node ids; goalCell: the cell to reach; goalSurf: that surface only (nil: any surface)
-- goalRadius (cells): when the target spot itself can't be stood on (a cliff, rock), any cell this close will do.
-- When the target can't be reached at all, the path to the closest cell reached comes back (partial = true).
local CLOSE_ENOUGH = 20          -- cells (~83 yd): a partial route is only worth showing this close
local function Search(cont, starts, goalCell, goalSurf, goalRadius)
    local tr, tc = floor(goalCell / W), goalCell % W
    local gr2 = (goalRadius or 0) ^ 2
    local bestId, bestD
    local lifts = LiftCells(cont)
    local g, parent, closed = {}, {}, {}
    local heapK, heapF, hn = {}, {}, 0

    local function h(id)
        local cell = floor(id / MAXS)
        local r, c = floor(cell / W), cell % W
        local dr, dc = abs(r - tr), abs(c - tc)
        return (max(dr, dc) + (SQ2 - 1) * min(dr, dc)) * HW * MIN_COST
    end
    local function push(id, f)
        hn = hn + 1
        local i = hn
        while i > 1 do
            local p = floor(i / 2)
            if heapF[p] <= f then break end
            heapK[i], heapF[i] = heapK[p], heapF[p]
            i = p
        end
        heapK[i], heapF[i] = id, f
    end
    local function pop()
        local topK = heapK[1]
        local lastK, lastF = heapK[hn], heapF[hn]
        heapK[hn], heapF[hn] = nil, nil
        hn = hn - 1
        if hn > 0 then
            local i = 1
            while true do
                local l = i * 2
                if l > hn then break end
                if l + 1 <= hn and heapF[l + 1] < heapF[l] then l = l + 1 end
                if heapF[l] >= lastF then break end
                heapK[i], heapF[i] = heapK[l], heapF[l]
                i = l
            end
            heapK[i], heapF[i] = lastK, lastF
        end
        return topK
    end
    local function relax(id, gc, nid, cost)
        if closed[nid] then return end
        local ng = gc + cost
        local og = g[nid]
        if not og or ng < og then
            g[nid] = ng
            parent[nid] = id
            push(nid, ng + h(nid))
        end
    end

    for _, s in ipairs(starts) do
        g[s] = 0
        push(s, h(s))
    end
    local expanded, slice = 0, 0
    while hn > 0 do
        local id = pop()
        local cell = floor(id / MAXS)
        local cr, cc = floor(cell / W), cell % W
        local d2 = (cr - tr) ^ 2 + (cc - tc) ^ 2
        if (cell == goalCell and (not goalSurf or id % MAXS == goalSurf)) or (gr2 > 0 and d2 <= gr2) then
            local path, n = {}, 0
            while id do
                n = n + 1
                path[n] = id
                id = parent[id]
            end
            return path, n, g
        end
        if not bestD or d2 < bestD then bestId, bestD = id, d2 end
        if not closed[id] then
            closed[id] = true
            expanded = expanded + 1
            slice = slice + 1
            if expanded > MAX_EXPAND then break end
            if slice >= PER_FRAME then slice = 0; coroutine.yield() end
            local r, c = floor(cell / W), cell % W
            local gc = g[id]
            -- height of the surface we stand on (nil on plain ground), and its blocked steps
            local zf, mf
            if Cell(cont, r, c) == LAYERED then
                local S = Surfaces(cont, r, c)
                zf = S[2 * (id % MAXS) + 1]
                mf = S.m and S.m[id % MAXS + 1]
            end
            -- on a lift: up or down to every other surface of the shaft
            if zf and lifts[cell] then
                local S = Surfaces(cont, r, c)
                for s = 1, min(#S / 2, MAXS) do
                    if s - 1 ~= id % MAXS and COST[S[2 * s]] then relax(id, gc, cell * MAXS + s - 1, LIFT_COST) end
                end
            end
            for k = 1, 8 do
                local d = NB[k]
                local nr, nc = r + d[1], c + d[2]
                local dz = DZ[d[3]]
                local diagOk = d[3] == 1 or (Passable(cont, r + d[1], c, zf, dz) and Passable(cont, r, c + d[2], zf, dz))
                if diagOk then
                    local v = Cell(cont, nr, nc)
                    local ncell = nr * W + nc
                    local wallOut = Blocked(mf, k) and STEP_WALL or 0
                    if v ~= LAYERED then
                        local cost = COST[v]
                        if cost then relax(id, gc, ncell * MAXS, d[3] * cost + wallOut) end
                    else
                        local S = Surfaces(cont, nr, nc)
                        local ns = #S / 2
                        for s = 1, min(ns, MAXS) do
                            local cost = COST[S[2 * s]]
                            -- from plain ground only onto a single (ground) surface; otherwise by height
                            if cost and ((zf == nil and ns == 1) or (zf and abs(S[2 * s - 1] - zf) <= dz)) then
                                local wallIn = Blocked(S.m and S.m[s], REV[k]) and STEP_WALL or 0
                                relax(id, gc, ncell * MAXS + s - 1, d[3] * cost + max(wallOut, wallIn))
                            end
                        end
                    end
                end
            end
        end
    end
    if bestId and bestD <= CLOSE_ENOUGH * CLOSE_ENOUGH then
        local path, n, id = {}, 0, bestId
        while id do
            n = n + 1
            path[n] = id
            id = parent[id]
        end
        return path, n, g, true
    end
    return nil
end

-- path is goal -> start; returns world points start -> goal at the corners only. A shortcut is
-- kept only when it costs no more than the stretch of path it replaces, so a road is not cut off.
-- Through stacked surfaces every step is kept, then straight runs are thinned.
local function Pull(cont, path, n, g)
    local pts = {}
    local function rc(i)
        local cell = floor(path[i] / MAXS)
        return floor(cell / W), cell % W
    end
    local i = n
    local ar, ac = rc(i)
    pts[1] = { ToWorld(ar, ac) }
    local cells = { { ar, ac } }
    local checks = 0
    while i > 1 do
        local j = i - 1
        -- go as far as the straight line stays clear
        while j > 1 do
            local br, bc = rc(j - 1)
            checks = checks + 1
            if checks % 400 == 0 then coroutine.yield() end
            local lc = LineCost(cont, ar, ac, br, bc)
            if not lc or lc > (g[path[j - 1]] - g[path[i]]) * 1.03 + 0.5 then break end
            j = j - 1
        end
        ar, ac = rc(j)
        cells[#cells + 1] = { ar, ac }
        i = j
    end
    -- drop points in the middle of a straight run (one-cell steps through buildings)
    for k = 2, #cells do
        local a, b, cnext = cells[k - 1], cells[k], cells[k + 1]
        local keep = true
        if cnext then
            local d1r, d1c = b[1] - a[1], b[2] - a[2]
            local d2r, d2c = cnext[1] - b[1], cnext[2] - b[2]
            keep = (d1r * d2c - d1c * d2r) ~= 0 or (d1r * d2r + d1c * d2c) < 0
            if abs(d1r) > 1 or abs(d1c) > 1 then keep = true end
        end
        if keep then pts[#pts + 1] = { ToWorld(b[1], b[2]) } end
    end
    return pts
end

-- ----------------------------------------------------------------------------
-- Jobs: one at a time, a newer request replaces an older one
-- ----------------------------------------------------------------------------
local runner = CreateFrame("Frame")
runner:Hide()
runner:SetScript("OnUpdate", function()
    local job = Nav.job
    if not job then runner:Hide(); return end
    local ok, res = coroutine.resume(job.co)
    if not ok then
        Nav.job = nil
        runner:Hide()
        if job.cb then job.cb(nil) end
        return
    end
    if coroutine.status(job.co) == "dead" then
        Nav.job = nil
        runner:Hide()
        if job.cb then job.cb(res) end
    end
end)

-- the work of one route, as a coroutine: points { {X, Y}, ... } from start to goal, or nil
local function RouteJob(cont, sx, sy, tx, ty, sz)
    UseRoadCost()
    return coroutine.create(function()
        local r1, c1 = ToCell(sx, sy)
        local r2, c2 = ToCell(tx, ty)
        -- a start on ground you can't stand on (a leg from a cliffside camp): every walkable cell around it is a start
        local nearStarts
        if not Passable(cont, r1, c1) then
            nearStarts = {}
            for dr = -8, 8 do
                for dc = -8, 8 do
                    if dr * dr + dc * dc <= 64 and Passable(cont, r1 + dr, c1 + dc) then
                        nearStarts[#nearStarts + 1] = { r1 + dr, c1 + dc }
                    end
                end
            end
        end
        r1, c1 = Snap(cont, r1, c1)
        -- a target on ground you can't stand on (a cliff, rock): aim for the closest walkable spot around it instead
        -- of the first one a fixed search finds (which can be a ledge with no way up)
        local goalRadius
        if not Passable(cont, r2, c2) then goalRadius = 8 end
        if not r1 then return nil end
        -- start on every surface of the start cell, or only the one at your height when the game says it
        local cell = r1 * W + c1
        local starts = {}
        if Cell(cont, r1, c1) == LAYERED then
            local S = Surfaces(cont, r1, c1)
            local best, bd = nil, math.huge
            for k = 1, min(#S / 2, MAXS) do
                if COST[S[2 * k]] then
                    starts[#starts + 1] = cell * MAXS + k - 1
                    if sz and abs(S[2 * k - 1] - sz) < bd then best, bd = cell * MAXS + k - 1, abs(S[2 * k - 1] - sz) end
                end
            end
            if best and bd < 6 then starts = { best } end
        else
            starts[1] = cell * MAXS
        end
        if nearStarts then
            starts = {}
            for _, rc in ipairs(nearStarts) do
                local cl = rc[1] * W + rc[2]
                if Cell(cont, rc[1], rc[2]) == LAYERED then
                    local S = Surfaces(cont, rc[1], rc[2])
                    for k = 1, min(#S / 2, MAXS) do
                        if COST[S[2 * k]] then starts[#starts + 1] = cl * MAXS + k - 1 end
                    end
                else
                    starts[#starts + 1] = cl * MAXS
                end
            end
        end
        if #starts == 0 then return nil end
        -- a target with floors under the open ground (a mine under a hill, a city in a mountain) is on the highest of
        -- them, not on the hillside above; when that can't be reached, any surface will do
        local goalSurf
        if Cell(cont, r2, c2) == LAYERED then
            local S = Surfaces(cont, r2, c2)
            local gi = S.ground
            if gi then
                local gz, best = S[2 * gi - 1], nil
                for k = 1, min(#S / 2, MAXS) do
                    if k ~= gi and COST[S[2 * k]] and S[2 * k - 1] < gz - 3 and (not best or S[2 * k - 1] > S[2 * best - 1]) then
                        best = k
                    end
                end
                if best then goalSurf = best - 1 end
            end
        end
        local path, n, g = Search(cont, starts, r2 * W + c2, goalSurf, goalRadius)
        if not path and goalSurf then path, n, g = Search(cont, starts, r2 * W + c2, nil, goalRadius) end
        if not path then return nil end
        local pts = Pull(cont, path, n, g)
        -- end on the real spots, not the cell centres
        pts[1] = { sx, sy }
        pts[#pts + 1] = { tx, ty }
        return pts
    end)
end

-- cb(points) with points = { {X, Y}, ... } from start to goal, or nil
function Nav:Request(cont, sx, sy, tx, ty, cb, sz)
    if not self:HasContinent(cont) then cb(nil); return end
    self.job = { co = RouteJob(cont, sx, sy, tx, ty, sz), cb = cb }
    runner:Show()
end

-- ----------------------------------------------------------------------------
-- Legs between upcoming steps (drawn grey on the maps): worked out in the background while no
-- route of yours is being planned, one at a time, and kept.
-- ----------------------------------------------------------------------------
local legs, legCount, legQueue, legJob = {}, 0, {}, nil
local legRunner = CreateFrame("Frame")
legRunner:Hide()
legRunner:SetScript("OnUpdate", function()
    if Nav.job then return end   -- your own route first
    if not legJob then
        local nxt = table.remove(legQueue, 1)
        if not nxt then legRunner:Hide(); return end
        legJob = { key = nxt.key, co = RouteJob(nxt.cont, nxt.ax, nxt.ay, nxt.bx, nxt.by) }
    end
    local ok, res = coroutine.resume(legJob.co)
    if not ok or coroutine.status(legJob.co) == "dead" then
        legs[legJob.key] = (ok and res) or false
        legJob = nil
        if SLG.Pins then SLG.Pins:Layout() end
    end
end)

-- forget the upcoming legs (after the road setting changes)
function Nav:ClearLegs()
    legs, legCount, legQueue = {}, 0, {}
end

-- the walking route between two upcoming spots, or nil while it is still being worked out / when there is none
function Nav:Leg(cont, ax, ay, bx, by)
    if not SLG_DB.useNav then return nil end
    local key = string.format("%d:%d:%d>%d:%d", cont, floor(ax), floor(ay), floor(bx), floor(by))
    local L = legs[key]
    if L ~= nil then return L or nil end
    if not (_G.SLG_NAV_DATA and _G.SLG_NAV_DATA[cont]) then return nil end   -- loaded by the step preload
    legs[key] = false   -- queued; false until done
    legCount = legCount + 1
    if legCount > 60 then legs, legCount = { [key] = false }, 1 end
    table.insert(legQueue, { key = key, cont = cont, ax = ax, ay = ay, bx = bx, by = by })
    legRunner:Show()
    return nil
end

-- ----------------------------------------------------------------------------
-- The route to the arrow's target, kept up to date as you move
-- ----------------------------------------------------------------------------
local STRAY = 45        -- yd off the route before it is planned again
local REACH = 12        -- yd from a corner counts as reached
local REPLAN_GAP = 3    -- s between plans

Nav.route = nil         -- { wp, cont, pts, idx }

local function SegDist(px, py, ax, ay, bx, by)
    local dx, dy = bx - ax, by - ay
    local L = dx * dx + dy * dy
    local t = L > 0 and max(0, min(1, ((px - ax) * dx + (py - ay) * dy) / L)) or 0
    local qx, qy = ax + dx * t - px, ay + dy * t - py
    return math.sqrt(qx * qx + qy * qy)
end

function Nav:Plan(wp)
    self.wantWp = wp
    self.lastPlan = GetTime()
    if not (wp and SLG_DB.useNav) then self.route, self.journey = nil, nil; return end
    local pCont, px, py = SLG.MapData:GetPlayerWorldPos()
    local tCont, tx, ty = SLG.MapData:GetWaypointWorldPos(wp.zone, wp.x, wp.y)
    if not (pCont and tCont and px and tx) then self.route, self.journey = nil, nil; return end
    self.lastPos = { pCont, px, py }
    -- a flight, boat or portal first when that beats walking: walk to where it leaves from
    self:DataLoaded()
    self.journey = nil
    local gx, gy, gCont = tx, ty, tCont
    if SLG.Travel then
        local J = SLG.Travel:Plan(pCont, px, py, tCont, tx, ty)
        if J then
            J.wp = wp
            self.journey = J
            gx, gy, gCont = J.first.x, J.first.y, J.first.cont
        end
    end
    if gCont ~= pCont then self.route = nil; return end
    -- keep the old route on screen while the new one is worked out
    if self.route and self.route.wp ~= wp then self.route = nil end
    local pz
    if UnitPosition then
        local ok, _, _, z = pcall(UnitPosition, "player")
        if ok and type(z) == "number" then pz = z end
    end
    self:Request(pCont, px, py, gx, gy, function(pts)
        if self.wantWp ~= wp then return end
        if pts then
            self.route = { wp = wp, cont = pCont, pts = pts, idx = 2 }
            self.failed = nil
        else
            -- no walking way there (a portal, a boat, an island): straight line until you move a good way
            self.route = nil
            self.failed = { wp = wp, x = px, y = py }
        end
        if SLG.Pins then SLG.Pins:Layout() end
    end, pz)
end

-- called by the arrow ~20 times a second: moves along the route, replans when off it.
-- Returns the route when it is good to follow.
function Nav:Update(wp)
    if not SLG_DB.useNav then self.route, self.journey = nil, nil; return nil end
    if wp ~= self.wantWp then self:Plan(wp); return nil end
    -- on a flight: wait. Landed, through a portal, off a boat on another continent: plan again from here
    if UnitOnTaxi and UnitOnTaxi("player") then
        if not self.onTaxi then
            self.onTaxi = true
            if SLG.Travel then SLG.Travel:TookOff(self.journey) end
        end
        return nil
    end
    if self.onTaxi then
        self.onTaxi = false
        if SLG.Travel then SLG.Travel:Landed() end
        self:Plan(wp)
        return nil
    end
    do
        local c, x, y = SLG.MapData:GetPlayerWorldPos()
        local L = self.lastPos
        if c and L and (c ~= L[1] or (x - L[2]) ^ 2 + (y - L[3]) ^ 2 > 150 * 150) then
            self:Plan(wp)
            return nil
        end
        if c then self.lastPos = { c, x, y } end
    end
    local R = self.route
    if not R or R.wp ~= wp then
        if wp and not self.job and GetTime() - (self.lastPlan or 0) > REPLAN_GAP * 3 then
            local F = self.failed
            local moved = true
            if F and F.wp == wp then
                local _, fx, fy = SLG.MapData:GetPlayerWorldPos()
                moved = fx and ((fx - F.x) ^ 2 + (fy - F.y) ^ 2) > 80 * 80
            end
            if moved then self:Plan(wp) end
        end
        return nil
    end
    local pCont, px, py = SLG.MapData:GetPlayerWorldPos()
    if pCont ~= R.cont or not px then return nil end
    local pts = R.pts
    -- reached corners drop off
    while R.idx < #pts do
        local c = pts[R.idx]
        local dx, dy = c[1] - px, c[2] - py
        if dx * dx + dy * dy > REACH * REACH then break end
        R.idx = R.idx + 1
    end
    local a, b = pts[R.idx - 1], pts[R.idx]
    if SegDist(px, py, a[1], a[2], b[1], b[2]) > STRAY and GetTime() - (self.lastPlan or 0) > REPLAN_GAP and not self.job then
        self:Plan(wp)
    end
    return R, px, py
end

-- the travel step to show under the arrow ("Fly: Rut'theran Village to Auberdine")
function Nav:JourneyHint(wp)
    local J = self.journey
    if J and J.wp == wp then return J.hint end
end

-- /slg navcheck: what the grid says about where you stand (to check it lines up with the game)
function Nav:Check()
    local pCont, px, py = SLG.MapData:GetPlayerWorldPos()
    if not pCont then SLG:Print("Nav: no world position here."); return end
    if not self:HasContinent(pCont) then SLG:Print("Nav: no walking map for continent " .. tostring(pCont)); return end
    local r, c = ToCell(px, py)
    local names = { [0] = "blocked", "walk", "wade", "swim", "road", "steep", "wall", "floors" }
    local around = {}
    for dr = -1, 1 do
        local row = {}
        for dc = -1, 1 do row[#row + 1] = tostring(Cell(pCont, r + dr, c + dc)) end
        around[#around + 1] = table.concat(row)
    end
    SLG:Print(string.format("Nav: continent %d, world %.1f, %.1f, cell %d/%d = %s (around: %s)",
        pCont, px, py, r, c, names[Cell(pCont, r, c)] or "?", table.concat(around, " ")))
    local R = self.route
    if R then SLG:Print(string.format("Nav: route %d corners, at corner %d", #R.pts, R.idx)) end
end

-- yards still to walk along the route from (px, py)
function Nav:Remaining(R, px, py)
    local pts = R.pts
    local c = pts[R.idx]
    local d = math.sqrt((c[1] - px) ^ 2 + (c[2] - py) ^ 2)
    for i = R.idx, #pts - 1 do
        d = d + math.sqrt((pts[i + 1][1] - pts[i][1]) ^ 2 + (pts[i + 1][2] - pts[i][2]) ^ 2)
    end
    return d
end
