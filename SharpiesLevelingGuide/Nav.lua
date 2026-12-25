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
local COST = { [1] = 1.0, [2] = 1.6, [3] = 4.5, [4] = 0.55, [5] = 4.0, [6] = 40 }
local MIN_COST = 0.55
local DEFAULT_ROAD = 0.55    -- road cost vs open ground 1.0: routes strongly prefer roads and stay off steep hills

-- how much routes favour roads (SLG_DB.roadCost, 0.45 strong .. 1.0 none)
local function UseRoadCost()
    local rc = tonumber(SLG_DB and SLG_DB.roadCost) or DEFAULT_ROAD
    rc = math.max(0.45, math.min(1.0, rc))
    COST[4] = rc
    MIN_COST = rc
end
local HW = 1.25                  -- heuristic weight: admissible off-road (1.25 * 0.55 < 1.0) so A* hugs roads instead of cutting across hills
local PER_FRAME = 500            -- fallback cells per frame when debugprofilestop is unavailable
local MAIN_BUDGET_MS = 4.5       -- max ms/frame out of combat for the player's active route (~1s for full STV)
local COMBAT_BUDGET_MS = 1.5     -- tighter budget in combat so FPS stays locked
local LEG_BUDGET_MS = 0.8        -- max ms/frame for background upcoming grey route legs
local MAX_EXPAND = 400000        -- give up past this (falls back to the straight line)
local SQ2 = math.sqrt(2)
local SQ2_M1 = SQ2 - 1

local floor, abs, max, min, byte = math.floor, math.abs, math.max, math.min, string.byte
local rep, concat = string.rep, table.concat
local nowMs = _G.debugprofilestop
local band = _G.bit and _G.bit.band

-- Per-frame wall-clock time budget shared by Search(), Pull(), LineCost(), and DecodeLayers()
local sliceDeadline = 0
local sliceOps = 0
local tileDecodedInSlice = false
local inSlice = false

local function BeginSlice(budgetMs)
    sliceOps = 0
    tileDecodedInSlice = false
    inSlice = true
    sliceDeadline = nowMs and (nowMs() + budgetMs) or 0
end

local function EndSlice()
    inSlice = false
end

local function ShouldYield(fallbackLimit)
    sliceOps = sliceOps + 1
    if nowMs then
        if tileDecodedInSlice or (sliceOps % 32 == 0) then
            tileDecodedInSlice = false
            if nowMs() >= sliceDeadline then
                sliceOps = 0
                return true
            end
        end
        return false
    end
    if sliceOps >= fallbackLimit then
        sliceOps = 0
        return true
    end
    return false
end

Nav._rev = 0
local function BumpRev()
    Nav._rev = (Nav._rev or 0) + 1
end

-- ----------------------------------------------------------------------------
-- Data
-- ----------------------------------------------------------------------------
local B52 = {}
do
    local s = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz"
    for i = 1, #s do B52[byte(s, i)] = i - 1 end
end
local DIGIT_CHAR = {
    [48] = "0", [49] = "1", [50] = "2", [51] = "3",
    [52] = "4", [53] = "5", [54] = "6", [55] = "7",
}

local decoded = {}      -- [cont][tileIndex] = 16384-char string of "0".."7"
local layerCache = {}   -- [cont][tileIndex] = { [cellInTile] = { z1, class1, z2, class2, ... } }
local EMPTY = {}
local lastCont, lastTi, lastTile
local lastLCont, lastLTi, lastLayer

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
    local i, slen = 1, #s
    while i <= slen do
        local ch = DIGIT_CHAR[byte(s, i)]
        if ch then
            i = i + 1
            local count = 0
            while i <= slen do
                local d = B52[byte(s, i)]
                if not d then break end
                count = count * 52 + d
                i = i + 1
            end
            if count > 0 then
                n = n + 1
                parts[n] = rep(ch, count)
            end
        else
            i = i + 1
        end
    end
    tileDecodedInSlice = true
    return concat(parts)
end

local function DecodeLayers(s)
    local out, i, n = {}, 1, #s
    local cells = 0
    while i <= n do
        local idx = B52[byte(s, i)] * 2704 + B52[byte(s, i + 1)] * 52 + B52[byte(s, i + 2)]
        local cnt = byte(s, i + 3) - 48
        i = i + 4
        local S = {}
        local masks
        for k = 1, cnt do
            S[2 * k - 1] = ((B52[byte(s, i)] * 2704 + B52[byte(s, i + 1)] * 52 + B52[byte(s, i + 2)]) - 60000) / 2
            local b = byte(s, i + 3)
            if b >= 97 then
                -- a letter: this surface is the open ground (terrain)
                S[2 * k] = b - 97
                S.ground = k
            else
                S[2 * k] = b - 48
            end
            local mk = B52[byte(s, i + 4)] * 52 + B52[byte(s, i + 5)]
            if mk > 0 then
                if not masks then masks = {}; S.m = masks end
                masks[k] = mk   -- steps blocked by a wall (bit per direction)
            end
            i = i + 6
        end
        out[idx] = S
        cells = cells + 1
        if inSlice and (cells % 256 == 0) and nowMs and nowMs() >= sliceDeadline then
            coroutine.yield()
        end
    end
    tileDecodedInSlice = true
    return out
end

local function Tile(cont, ti)
    if cont == lastCont and ti == lastTi then return lastTile end
    local dc = decoded[cont]
    if not dc then dc = {}; decoded[cont] = dc end
    local t = dc[ti]
    if t == nil then
        local raw = _G.SLG_NAV_DATA and _G.SLG_NAV_DATA[cont] and _G.SLG_NAV_DATA[cont][ti]
        t = raw and DecodeTile(raw) or EMPTY
        dc[ti] = t
    end
    lastCont, lastTi, lastTile = cont, ti, t
    return t
end

-- cell value at global row, col
local function Cell(cont, r, c)
    if r < 0 or c < 0 or r >= W or c >= W then return 0 end
    local tr = floor(r / 128)
    local tc = floor(c / 128)
    local t = Tile(cont, tr * 64 + tc)
    if t == EMPTY then return 0 end
    return byte(t, (r - tr * 128) * 128 + (c - tc * 128) + 1) - 48
end

-- the stacked surfaces of a layered cell (class 7): { z1, class1, z2, class2, ... }
local function Surfaces(cont, r, c)
    local tr = floor(r / 128)
    local tc = floor(c / 128)
    local ti = tr * 64 + tc
    local t
    if cont == lastLCont and ti == lastLTi then
        t = lastLayer
    else
        local lc = layerCache[cont]
        if not lc then lc = {}; layerCache[cont] = lc end
        t = lc[ti]
        if t == nil then
            local L = _G.SLG_NAV_DATA and _G.SLG_NAV_DATA.layers and _G.SLG_NAV_DATA.layers[cont]
            local raw = L and L[ti]
            t = raw and DecodeLayers(raw) or EMPTY
            lc[ti] = t
        end
        lastLCont, lastLTi, lastLayer = cont, ti, t
    end
    return t[(r - tr * 128) * 128 + (c - tc * 128)] or EMPTY
end

-- Load the walking maps for these continents ahead of time (the guide's upcoming steps), so a route is
-- ready the moment you arrive. Loading a continent can take a moment: deferred off the turn-in frame and never in combat.
local pendingPreload = {}
local preloadTimerPending = false
local preloadFrame = CreateFrame("Frame")
local function FlushPreload()
    preloadTimerPending = false
    if InCombatLockdown and InCombatLockdown() then
        preloadFrame:RegisterEvent("PLAYER_REGEN_ENABLED")
        return
    end
    local nextCont
    for cont in pairs(pendingPreload) do
        nextCont = cont
        break
    end
    if not nextCont then return end
    pendingPreload[nextCont] = nil
    Nav:HasContinent(nextCont)
    -- If another continent is still queued, space its load onto a later tick
    if next(pendingPreload) then
        if C_Timer and C_Timer.After then
            preloadTimerPending = true
            C_Timer.After(0.5, FlushPreload)
        else
            FlushPreload()
        end
    end
end
preloadFrame:SetScript("OnEvent", function(self)
    self:UnregisterEvent("PLAYER_REGEN_ENABLED")
    FlushPreload()
end)

function Nav:Preload(conts)
    if not SLG_DB.useNav then return end
    local added = false
    for _, cont in ipairs(conts) do
        if NAV_ADDON[cont] and not (_G.SLG_NAV_DATA and _G.SLG_NAV_DATA[cont]) and not loadTried[NAV_ADDON[cont]] then
            pendingPreload[cont] = true
            added = true
        end
    end
    if not added then return end
    if InCombatLockdown and InCombatLockdown() then
        preloadFrame:RegisterEvent("PLAYER_REGEN_ENABLED")
    elseif C_Timer and C_Timer.After then
        if not preloadTimerPending then
            preloadTimerPending = true
            C_Timer.After(0.5, FlushPreload)
        end
    else
        FlushPreload()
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

-- Fast straight-line terrain probe for Travel.lua (~0.05ms): detects solid mountain barriers
-- (e.g., Menethil Harbor -> Ironforge, Ironforge -> Thorium Point, Lakeshire -> Morgan's Vigil)
-- so Travel:Plan() doesn't underestimate walking time using a straight line through a mountain!
function Nav:LineDetourFactor(cont, x1, y1, x2, y2)
    if not (_G.SLG_NAV_DATA and _G.SLG_NAV_DATA[cont]) then return 1.3 end
    local r1, c1 = ToCell(x1, y1)
    local r2, c2 = ToCell(x2, y2)
    local samples = 40
    local blocked, maxRun, curRun = 0, 0, 0
    for i = 1, samples - 1 do
        local t = i / samples
        local r = floor(r1 + (r2 - r1) * t + 0.5)
        local c = floor(c1 + (c2 - c1) * t + 0.5)
        local v = Cell(cont, r, c)
        if v == 0 or v == 5 then
            blocked = blocked + 1
            curRun = curRun + 1
            if curRun > maxRun then maxRun = curRun end
        else
            curRun = 0
        end
    end
    local frac = blocked / (samples - 1)
    if frac >= 0.45 and maxRun >= 6 then return 4.0 end
    if frac >= 0.35 and maxRun >= 5 then return 2.2 end
    return 1.3
end

-- ----------------------------------------------------------------------------
-- Search. A node is a cell and one of its surfaces: id = cell * 4 + surface (0 on plain ground).
-- Between stacked surfaces a step is walkable when the height change is at most DZ (stairs, ramps).
-- ----------------------------------------------------------------------------
local NB_DR   = { -1, 1, 0, 0, -1, -1, 1, 1 }
local NB_DC   = { 0, 0, -1, 1, -1, 1, -1, 1 }
local NB_STEP = { 1, 1, 1, 1, SQ2, SQ2, SQ2, SQ2 }
local NB_DZ   = { 3.0, 3.0, 3.0, 3.0, 4.2, 4.2, 4.2, 4.2 }
-- on stacked floors a wall across a step costs what crossing a wall costs (never impossible: enclosed NPCs)
local STEP_WALL = 40
local REV = { 2, 1, 4, 3, 8, 7, 6, 5 }   -- the opposite of each of the eight steps
local BIT = { 1, 2, 4, 8, 16, 32, 64, 128 }
local function Blocked(mask, k)
    if not mask or mask <= 0 then return false end
    if band then return band(mask, BIT[k]) ~= 0 end
    return floor(mask / BIT[k]) % 2 == 1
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
-- near: cells next to the route's stacked cells, with the height the route walks there; a straight line crosses a
-- stacked cell (a slanted dock, a bridge) only there, on a surface at that height, and stays level while it does
local function LineCost(cont, r1, c1, r2, c2, near)
    local z0
    local function cost(r, c)
        local v = Cell(cont, r, c)
        if v ~= LAYERED then return COST[v] end
        local z = near and near[r * W + c]
        if not z then return nil end
        if z0 and abs(z - z0) > 2.5 then return nil end
        z0 = z0 or z
        local S = Surfaces(cont, r, c)
        for k = 1, min(#S / 2, MAXS) do
            if COST[S[2 * k]] and abs(S[2 * k - 1] - z) <= 2.5 then return COST[S[2 * k]] end
        end
        return nil
    end
    local dr, dc = r2 - r1, c2 - c1
    local L = math.sqrt(dr * dr + dc * dc)
    local n = floor(L * 2) + 1
    local tot = 0
    for i = 0, n - 1 do
        if i > 0 and (i % 64 == 0) and ShouldYield(200) then coroutine.yield() end
        local t = (i + 0.5) / n
        local r, c = r1 + dr * t, c1 + dc * t
        local rf, rc, cf, cc = floor(r), math.ceil(r), floor(c), math.ceil(c)
        local a, b, d, e = cost(rf, cf), cost(rf, cc), cost(rc, cf), cost(rc, cc)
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
    local hFactor = HW * MIN_COST
    local bestId, bestD
    local lifts = LiftCells(cont)
    local g, parent, closed = {}, {}, {}
    local heapK, heapF, hn = {}, {}, 0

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
    local function relax(id, gc, nid, cost, nr, nc)
        if closed[nid] then return end
        local ng = gc + cost
        local og = g[nid]
        if not og or ng < og then
            g[nid] = ng
            parent[nid] = id
            local dr = nr - tr; if dr < 0 then dr = -dr end
            local dc = nc - tc; if dc < 0 then dc = -dc end
            local h = (dr > dc and (dr + SQ2_M1 * dc) or (dc + SQ2_M1 * dr)) * hFactor
            push(nid, ng + h)
        end
    end

    for _, s in ipairs(starts) do
        local sc = floor(s / MAXS)
        local sr, scc = floor(sc / W), sc % W
        local dr, dc = abs(sr - tr), abs(scc - tc)
        g[s] = 0
        push(s, (max(dr, dc) + SQ2_M1 * min(dr, dc)) * hFactor)
    end
    local expanded = 0
    while hn > 0 do
        local id = pop()
        local cell = floor(id / MAXS)
        local r = floor(cell / W)
        local c = cell - r * W
        local d2 = (r - tr) * (r - tr) + (c - tc) * (c - tc)
        if (cell == goalCell and (not goalSurf or id % MAXS == goalSurf)) or (gr2 > 0 and d2 <= gr2) then
            local path, n = {}, 0
            while id do
                n = n + 1
                path[n] = id
                id = parent[id]
            end
            return path, n, g, false, expanded
        end
        if not bestD or d2 < bestD then bestId, bestD = id, d2 end
        if not closed[id] then
            closed[id] = true
            expanded = expanded + 1
            if expanded > MAX_EXPAND then break end
            if ShouldYield(PER_FRAME) then coroutine.yield() end
            local gc = g[id]
            local surfIdx = id % MAXS
            -- height of the surface we stand on (nil on plain ground), and its blocked steps
            local zf, mf, curS
            if Cell(cont, r, c) == LAYERED then
                curS = Surfaces(cont, r, c)
                zf = curS[2 * surfIdx + 1]
                mf = curS.m and curS.m[surfIdx + 1]
            end
            -- on a lift: up or down to every other surface of the shaft
            if zf and lifts[cell] then
                local ns = #curS / 2
                for s = 1, min(ns, MAXS) do
                    if s - 1 ~= surfIdx and COST[curS[2 * s]] then
                        relax(id, gc, cell * MAXS + s - 1, LIFT_COST, r, c)
                    end
                end
            end
            for k = 1, 8 do
                local drk, dck = NB_DR[k], NB_DC[k]
                local nr, nc = r + drk, c + dck
                local step = NB_STEP[k]
                local dz = NB_DZ[k]
                local diagOk = k <= 4 or (Passable(cont, nr, c, zf, dz) and Passable(cont, r, nc, zf, dz))
                if diagOk then
                    local v = Cell(cont, nr, nc)
                    local ncell = nr * W + nc
                    local wallOut = Blocked(mf, k) and STEP_WALL or 0
                    if v ~= LAYERED then
                        local cost = COST[v]
                        if cost then relax(id, gc, ncell * MAXS, step * cost + wallOut, nr, nc) end
                    else
                        local S = Surfaces(cont, nr, nc)
                        local ns = #S / 2
                        for s = 1, min(ns, MAXS) do
                            local cost = COST[S[2 * s]]
                            -- from plain ground only onto a single (ground) surface; otherwise by height
                            if cost and ((zf == nil and ns == 1) or (zf and abs(S[2 * s - 1] - zf) <= dz)) then
                                local wallIn = Blocked(S.m and S.m[s], REV[k]) and STEP_WALL or 0
                                relax(id, gc, ncell * MAXS + s - 1, step * cost + max(wallOut, wallIn), nr, nc)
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
        return path, n, g, true, expanded
    end
    return nil, nil, nil, nil, expanded
end

-- path is goal -> start; returns world points start -> goal at the corners only. A shortcut is
-- kept only when it costs no more than the stretch of path it replaces, so a road is not cut off.
-- Through stacked surfaces every step is kept, then straight runs are thinned.
local function Pull(cont, path, n, g)
    local pts = {}
    local function rc(i)
        local cell = floor(path[i] / MAXS)
        local r = floor(cell / W)
        return r, cell - r * W
    end
    local i = n
    local ar, ac = rc(i)
    pts[1] = { ToWorld(ar, ac) }
    local cells = { { ar, ac } }
    -- the route's stacked cells and their neighbours, with the height walked: a straight line may cross those
    -- (a slanted dock), no others
    local near = {}
    for k = 1, n do
        local cell = floor(path[k] / MAXS)
        local r = floor(cell / W)
        local c = cell - r * W
        if Cell(cont, r, c) == LAYERED then
            local S = Surfaces(cont, r, c)
            local z = S[2 * (path[k] % MAXS) + 1]
            -- only where the cell holds water too (a dock, a bridge): by a house a short cut clips the corner
            local wet = false
            for j = 1, #S / 2 do
                if S[2 * j] == 6 then wet = true end
            end
            if z and wet then
                for a = -1, 1 do
                    for b = -1, 1 do
                        local q = (r + a) * W + c + b
                        if not near[q] or (a == 0 and b == 0) then near[q] = z end
                    end
                end
            end
        end
    end
    while i > 1 do
        local j = i - 1
        -- go as far as the straight line stays clear
        while j > 1 do
            local br, bc = rc(j - 1)
            if ShouldYield(40) then coroutine.yield() end
            local lc = LineCost(cont, ar, ac, br, bc, near)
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
    BeginSlice((InCombatLockdown and InCombatLockdown()) and COMBAT_BUDGET_MS or MAIN_BUDGET_MS)
    local ok, res = coroutine.resume(job.co)
    EndSlice()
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

-- Collect all passable cells (and all their passable surfaces) within radius `rad` of (cr, cc)
local function CollectNearStarts(cont, cr, cc, rad)
    local out = {}
    local r2 = rad * rad
    for dr = -rad, rad do
        for dc = -rad, rad do
            if dr * dr + dc * dc <= r2 and Passable(cont, cr + dr, cc + dc) then
                local r, c = cr + dr, cc + dc
                local cl = r * W + c
                if Cell(cont, r, c) == LAYERED then
                    local S = Surfaces(cont, r, c)
                    for k = 1, min(#S / 2, MAXS) do
                        if COST[S[2 * k]] then out[#out + 1] = cl * MAXS + k - 1 end
                    end
                else
                    out[#out + 1] = cl * MAXS
                end
            end
        end
    end
    return out
end

-- Choose the most likely surface on a stacked cell when exact Z height isn't known:
--  * swimming: prefer water or the lowest walkable surface (e.g. inside a canal or under a bridge)
--  * underground (a walkable floor sits strictly below S.ground, e.g. Ironforge / mines): highest floor below S.ground
--  * over water (bridges, docks, canal banks): lowest dry walkable surface above water
--  * normal multi-story building (Northshire Abbey, inns, keeps — all dry floors):
--      - forGoal = true  -> nil (let A* reach whichever walkable floor is closest to the player's floor!)
--      - forGoal = false -> lowest dry walkable floor (Ground Floor / Floor 1, never the 2nd floor or roof!)
local function PickPreferredSurface(S, swimming, forGoal)
    local ns = min(#S / 2, MAXS)
    if ns <= 0 then return nil end
    if swimming then
        local bestSwim, bestSwimZ = nil, math.huge
        local bestLow, bestLowZ = nil, math.huge
        for k = 1, ns do
            local cls = S[2 * k]
            local z = S[2 * k - 1]
            if COST[cls] and cls ~= 6 then
                if (cls == 3 or cls == 2) and z < bestSwimZ then
                    bestSwim, bestSwimZ = k, z
                end
                if z < bestLowZ then
                    bestLow, bestLowZ = k, z
                end
            end
        end
        return bestSwim or bestLow
    end
    -- Underground city / mine below open terrain (S.ground sits above the walkable floor)
    local gi = S.ground
    if gi then
        local gz, bestUnder = S[2 * gi - 1], nil
        for k = 1, ns do
            local cls = S[2 * k]
            if k ~= gi and COST[cls] and cls ~= 6 and S[2 * k - 1] < gz - 3
                and (not bestUnder or S[2 * k - 1] > S[2 * bestUnder - 1])
            then
                bestUnder = k
            end
        end
        if bestUnder then return bestUnder end
    end
    -- Check for water (bridge / dock / canal bank) vs normal multi-story building (all dry floors)
    local hasWater = false
    local bestDry, bestDryZ = nil, math.huge
    local bestNonSwim, bestNonSwimZ = nil, math.huge
    local bestAny, bestAnyZ = nil, math.huge
    for k = 1, ns do
        local cls = S[2 * k]
        local z = S[2 * k - 1]
        if cls == 3 then hasWater = true end
        if COST[cls] and cls ~= 6 then
            if cls ~= 3 and cls ~= 2 and z < bestDryZ then
                bestDry, bestDryZ = k, z
            end
            if cls ~= 3 and z < bestNonSwimZ then
                bestNonSwim, bestNonSwimZ = k, z
            end
            if z < bestAnyZ then
                bestAny, bestAnyZ = k, z
            end
        end
    end
    -- On a normal dry multi-story building (no water, no underground terrain), don't force a specific
    -- goal floor so A* never detours up stairs to a 2nd floor/roof above a ground-floor NPC.
    if forGoal and not hasWater then return nil end
    return bestDry or bestNonSwim or bestAny
end

-- ----------------------------------------------------------------------------
-- Ways in (Doors.lua): house doors and hallways are narrower than a grid cell, so for each indoor spot in the
-- guides the real path from open ground through the door is stored. Its points are "tight" ({ X, Y, true }):
-- followed closely, never cut short.
-- ----------------------------------------------------------------------------
local doors = {}                 -- [cont] = { list of { pts, z, hall, nOut, x0, x1, y0, y1 }, at = { [cell] = { ... } } }
local DOOR_CELL = 4

local function Doors(cont)
    local D = doors[cont]
    if D then return D end
    D = { at = {} }
    doors[cont] = D
    for line in string.gmatch(SLG.NavDoors and SLG.NavDoors[cont] or "", "[^\n]+") do
        local v, n = {}, 0
        for num in string.gmatch(line, "%-?%d+") do n = n + 1; v[n] = tonumber(num) end
        -- z of the open ground, hall (1: a cavern street, always "indoors"), points before the door, then x, y steps (0.1 yd)
        -- the 2nd number also holds, times 2, the first point on the upper floor the spot is on (0: none)
        local e = { pts = {}, z = v[1] / 10, hall = v[2] % 2 == 1, up = v[2] > 1 and floor(v[2] / 2) or nil, nOut = v[3] }
        local x, y = 0, 0
        for i = 4, n - 1, 2 do
            x, y = x + v[i], y + v[i + 1]
            local X, Y = x / 10, y / 10
            e.pts[#e.pts + 1] = { X, Y, true }
            e.x0, e.x1 = min(e.x0 or X, X), max(e.x1 or X, X)
            e.y0, e.y1 = min(e.y0 or Y, Y), max(e.y1 or Y, Y)
        end
        local last = e.pts[#e.pts]
        if last then
            D[#D + 1] = e
            local k = floor(last[1] / DOOR_CELL) * 100000 + floor(last[2] / DOOR_CELL)
            D.at[k] = D.at[k] or {}
            table.insert(D.at[k], e)
            -- other ways in to the same spot (a back door, inside stairs): they share the last point
            local id = last[1] .. "," .. last[2]
            D.sib = D.sib or {}
            D.sib[id] = D.sib[id] or {}
            table.insert(D.sib[id], e)
            e.sib = D.sib[id]
        end
    end
    return D
end

-- the way in to a spot (nil: it isn't indoors, or the grid does for it)
local function DoorTo(cont, X, Y)
    local at = Doors(cont).at
    local best, bd = nil, 2 * 2
    local kx, ky = floor(X / DOOR_CELL), floor(Y / DOOR_CELL)
    for i = kx - 1, kx + 1 do
        for j = ky - 1, ky + 1 do
            for _, e in ipairs(at[i * 100000 + j] or EMPTY) do
                local p = e.pts[#e.pts]
                local d = (p[1] - X) ^ 2 + (p[2] - Y) ^ 2
                if d < bd then best, bd = e, d end
            end
        end
    end
    return best
end

-- closest place on a way in: yards off it, the point before it, and that place
local function OnPath(pts, X, Y, from, to)
    local bd, bk, bx, by
    for k = from, to do
        local a, b = pts[k], pts[k + 1]
        local dx, dy = b[1] - a[1], b[2] - a[2]
        local L = dx * dx + dy * dy
        local t = L > 0 and max(0, min(1, ((X - a[1]) * dx + (Y - a[2]) * dy) / L)) or 0
        local qx, qy = a[1] + dx * t, a[2] + dy * t
        local d = math.sqrt((qx - X) ^ 2 + (qy - Y) ^ 2)
        if not bd or d < bd then bd, bk, bx, by = d, k, qx, qy end
    end
    return bd, bk, bx, by
end

-- you are somewhere along this way in (inside = the game says you're indoors): where to join it
-- low: you haven't been up the stairs yet, so only the part below the upper floor counts
local function JoinDoor(e, X, Y, inside, low)
    local n = #e.pts
    if n < 2 then return nil end
    local from, to, off = 1, n - 1, 3
    if not e.hall then
        if inside then from, off = max(1, e.nOut), 6 else to = min(n - 1, max(1, e.nOut)) end
    end
    if low and e.up then to = min(to, e.up - 2) end
    if from > to then return nil end
    local d, k, x, y = OnPath(e.pts, X, Y, from, to)
    if d and d <= off then return k, x, y, d end
end

-- the building you are in: the stored way that passes closest to you
local function DoorHere(cont, X, Y, low)
    local best, bd, bk, bx, by
    for _, e in ipairs(Doors(cont)) do
        if X > e.x0 - 6 and X < e.x1 + 6 and Y > e.y0 - 6 and Y < e.y1 + 6 then
            local k, x, y, d = JoinDoor(e, X, Y, true, low)
            if k and (not bd or d < bd) then best, bd, bk, bx, by = e, d, k, x, y end
        end
    end
    return best, bk, bx, by
end

local GridRoute

-- the way out along another way of the same spot: in along the one you're on, then out along the other
local function ViaSpot(e, k, o)
    local pts = {}
    for i = 1, #o.pts do pts[i] = o.pts[i] end
    for i = #e.pts - 1, k + 1, -1 do pts[#pts + 1] = e.pts[i] end
    return { pts = pts, z = o.z, hall = o.hall, nOut = o.nOut, up = o.up }
end

local function Length(pts)
    local L = 0
    for i = 2, #pts do L = L + math.sqrt((pts[i][1] - pts[i - 1][1]) ^ 2 + (pts[i][2] - pts[i - 1][2]) ^ 2) end
    return L
end

-- one way out (E from point k, or none) and one way in (D, or none)
local function OneRoute(cont, sx, sy, tx, ty, sz, swimming, D, E, k, x, y)
    local out = { { sx, sy } }
    local function add(x, y)
        local p = out[#out]
        if (p[1] - x) ^ 2 + (p[2] - y) ^ 2 > 0.25 then out[#out + 1] = { x, y, true } end
    end
    local function into(k, x, y)      -- join the target's way in, then follow it to the spot
        if x then add(x, y) end
        for i = k, #D.pts do add(D.pts[i][1], D.pts[i][2]) end
        out[#out] = #out > 1 and { tx, ty, true } or out[1]
        if #out == 1 then out[2] = { tx, ty, true } end
        return out
    end
    if D and not E and k then return into(k + 1, x, y) end
    if E then
        if x then add(x, y) end
        for i = k, 1, -1 do
            local p = E.pts[i]
            add(p[1], p[2])
            if D and (D.up or not E.up or i < E.up) then   -- same floor of the same building: over to the target's way as soon as they meet
                local jk, jx, jy, jd = JoinDoor(D, p[1], p[2], i > E.nOut, not E.up)
                if jk and jd <= 1 then return into(jk + 1, jx, jy) end
            end
        end
        local o = E.pts[1]
        sx, sy, sz, swimming = o[1], o[2], E.z, false
    end
    -- over the grid, to the open ground by the target's door
    local gx, gy = tx, ty
    if D then gx, gy = D.pts[1][1], D.pts[1][2] end
    local mid = GridRoute(cont, sx, sy, gx, gy, sz, swimming, D and D.z)
    if not mid and D then D = nil; mid = GridRoute(cont, sx, sy, tx, ty, sz, swimming) end
    if not mid then return nil end
    for i = 2, #mid do out[#out + 1] = mid[i] end
    if D then
        out[#out] = nil
        return into(1)
    end
    return out
end

-- inside: true / false from the game for you; nil for a leg between two guide spots
-- The route in three parts: out of the building you're in, over the grid, in through the door of the target's.
-- With more than one way in or out, the shortest of the likeliest few.
-- left: yards the route to this same spot still had. The game gives no height, so right under an upstairs NPC looks
-- like being there: with the stairs still ahead on that route, you are on the floor below. -1: you are upstairs.
local function FullRoute(cont, sx, sy, tx, ty, sz, swimming, inside, left)
    local D0 = DoorTo(cont, tx, ty)
    local Ds = D0 and D0.sib or { false }
    local low = false
    if D0 and inside ~= nil then         -- already on a way in to the target
        local bD, bk, bx, by, bd
        local function join()
            bD, bk, bx, by, bd = nil, nil, nil, nil, nil
            for _, D in ipairs(Ds) do
                local k, x, y, d = JoinDoor(D, sx, sy, inside, low)
                if k and (not bd or d < bd) then bD, bk, bx, by, bd = D, k, x, y, d end
            end
        end
        join()
        if left == -1 and not D0.up then bD = nil end
        if bD and bD.up and left and bk + 1 >= bD.up then
            local rest = bd + math.sqrt((bD.pts[bk + 1][1] - bx) ^ 2 + (bD.pts[bk + 1][2] - by) ^ 2)
            for i = bk + 2, #bD.pts do
                rest = rest + math.sqrt((bD.pts[i][1] - bD.pts[i - 1][1]) ^ 2 + (bD.pts[i][2] - bD.pts[i - 1][2]) ^ 2)
            end
            if left > rest + 25 then low = true; join() end
        end
        if bD then return OneRoute(cont, sx, sy, tx, ty, sz, swimming, bD, nil, bk, bx, by) end
    end
    local Es = { { false } }
    if inside then
        local e, k, x, y = DoorHere(cont, sx, sy, low)
        if e then
            Es = { { e, k, x, y } }
            for _, o in ipairs(e.sib or EMPTY) do
                if o ~= e then
                    local v = ViaSpot(e, k, o)
                    Es[#Es + 1] = { v, #v.pts, x, y }
                end
            end
        end
    elseif inside == nil then
        local e = DoorTo(cont, sx, sy)
        if e then
            Es = {}
            for _, o in ipairs(e.sib) do Es[#Es + 1] = { o, #o.pts - 1 } end
        end
    end
    if #Es == 1 and #Ds == 1 then
        local c = Es[1]
        return OneRoute(cont, sx, sy, tx, ty, sz, swimming, Ds[1] or nil, c[1] or nil, c[2], c[3], c[4])
    end
    -- guess each pair by straight lines, then route the best three for real
    local pairs = {}
    for _, c in ipairs(Es) do
        local E, k = c[1], c[2]
        local ox, oy, lo = sx, sy, 0
        if E then
            ox, oy = E.pts[1][1], E.pts[1][2]
            local q = { { c[3] or E.pts[k][1], c[4] or E.pts[k][2] } }
            for i = k, 1, -1 do q[#q + 1] = E.pts[i] end
            lo = Length(q)
        end
        for _, D in ipairs(Ds) do
            local ix, iy, li = tx, ty, 0
            if D then ix, iy, li = D.pts[1][1], D.pts[1][2], Length(D.pts) end
            pairs[#pairs + 1] = { lo + li + 1.3 * math.sqrt((ox - ix) ^ 2 + (oy - iy) ^ 2), c, D }
        end
    end
    table.sort(pairs, function(a, b) return a[1] < b[1] end)
    local best, bl
    for i = 1, min(3, #pairs) do
        local c, D = pairs[i][2], pairs[i][3]
        local r = OneRoute(cont, sx, sy, tx, ty, sz, swimming, D or nil, c[1] or nil, c[2], c[3], c[4])
        if r then
            local L = Length(r)
            if not bl or L < bl then best, bl = r, L end
        end
    end
    return best
end

-- the work of one route, as a coroutine: points { {X, Y}, ... } from start to goal, or nil
local function RouteJob(cont, sx, sy, tx, ty, sz, swimming, inside, left)
    UseRoadCost()
    return coroutine.create(function()
        return FullRoute(cont, sx, sy, tx, ty, sz, swimming, inside, left)
    end)
end

-- gz: the height of the goal, when known
GridRoute = function(cont, sx, sy, tx, ty, sz, swimming, gz)
        local r1, c1 = ToCell(sx, sy)
        local r2, c2 = ToCell(tx, ty)
        -- a start on ground you can't stand on (a leg from a cliffside camp): every walkable cell around it is a start
        local usedNear = false
        local starts = {}
        local allStarts = nil
        if not Passable(cont, r1, c1) then
            starts = CollectNearStarts(cont, r1, c1, 8)
            usedNear = true
        end
        r1, c1 = Snap(cont, r1, c1)
        -- a target on ground you can't stand on (a cliff, rock): aim for the closest walkable spot around it instead
        -- of the first one a fixed search finds (which can be a ledge with no way up)
        local goalRadius
        if not Passable(cont, r2, c2) then goalRadius = 8 end
        if not r1 then return nil end
        -- start on the player's height surface when known, or the preferred bridge/city surface
        -- (with automatic fallback to all surfaces if that surface is disconnected!)
        if not usedNear then
            local cell = r1 * W + c1
            if Cell(cont, r1, c1) == LAYERED then
                local S = Surfaces(cont, r1, c1)
                local best, bd = nil, math.huge
                for k = 1, min(#S / 2, MAXS) do
                    if COST[S[2 * k]] then
                        starts[#starts + 1] = cell * MAXS + k - 1
                        if sz and abs(S[2 * k - 1] - sz) < bd then best, bd = cell * MAXS + k - 1, abs(S[2 * k - 1] - sz) end
                    end
                end
                if best and bd < 6 then
                    allStarts = starts
                    starts = { best }
                elseif #starts > 1 then
                    local pref = PickPreferredSurface(S, swimming)
                    if pref then
                        allStarts = starts
                        starts = { cell * MAXS + pref - 1 }
                    end
                end
            else
                starts[1] = cell * MAXS
            end
        end
        if #starts == 0 then return nil end
        -- on stacked target cells, aim for the underground floor below terrain (cities/mines)
        -- or the lowest dry bridge/dock deck above water; on normal multi-story buildings, accept any floor
        local goalSurf
        if Cell(cont, r2, c2) == LAYERED then
            local S = Surfaces(cont, r2, c2)
            local pref = PickPreferredSurface(S, false, true)
            if gz then
                local bd = 3
                for k = 1, min(#S / 2, MAXS) do
                    if COST[S[2 * k]] and abs(S[2 * k - 1] - gz) < bd then pref, bd = k, abs(S[2 * k - 1] - gz) end
                end
            end
            if pref then goalSurf = pref - 1 end
        end
        local path, n, g, _, expanded = Search(cont, starts, r2 * W + c2, goalSurf, goalRadius)
        if not path and goalSurf then
            path, n, g, _, expanded = Search(cont, starts, r2 * W + c2, nil, goalRadius)
        end
        -- If our preferred start surface couldn't reach the goal (e.g. player is actually on a different floor
        -- of Undercity or above Ironforge mountain), retry from every walkable surface on the start cell!
        if not path and allStarts and #allStarts > #starts then
            path, n, g, _, expanded = Search(cont, allStarts, r2 * W + c2, goalSurf, goalRadius)
            if not path and goalSurf then
                path, n, g, _, expanded = Search(cont, allStarts, r2 * W + c2, nil, goalRadius)
            end
        end
        -- If the player is standing in a tiny disconnected navmesh pocket (e.g. a city courtyard,
        -- lawn, curb, doorway, or tower terrace where Passable() was true), rescue by expanding
        -- from nearby walkable street cells within ~33 yd instead of failing to a straight line.
        if not path and not usedNear and (expanded or 0) < 2500 then
            local fb = CollectNearStarts(cont, r1, c1, 8)
            if #fb > 0 then
                path, n, g = Search(cont, fb, r2 * W + c2, goalSurf, goalRadius)
                if not path and goalSurf then
                    path, n, g = Search(cont, fb, r2 * W + c2, nil, goalRadius)
                end
            end
        end
        if not path then return nil end
        local pts = Pull(cont, path, n, g)
        -- end on the real spots, not the cell centres
        pts[1] = { sx, sy }
        pts[#pts + 1] = { tx, ty }
        return pts
end

-- cb(points) with points = { {X, Y}, ... } from start to goal, or nil
function Nav:Request(cont, sx, sy, tx, ty, cb, sz, swimming, left)
    if not self:HasContinent(cont) then cb(nil); return end
    local inside = (IsIndoors and IsIndoors()) and true or false
    self.job = { co = RouteJob(cont, sx, sy, tx, ty, sz, swimming, inside, left), cb = cb }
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
    if InCombatLockdown and InCombatLockdown() then return end   -- never steal frames in combat
    if not legJob then
        local nxt = table.remove(legQueue, 1)
        if not nxt then legRunner:Hide(); return end
        legJob = { key = nxt.key, co = RouteJob(nxt.cont, nxt.ax, nxt.ay, nxt.bx, nxt.by) }
    end
    BeginSlice(LEG_BUDGET_MS)
    local ok, res = coroutine.resume(legJob.co)
    EndSlice()
    if not ok or coroutine.status(legJob.co) == "dead" then
        legs[legJob.key] = (ok and res) or false
        legJob = nil
        BumpRev()
        if SLG.Pins then SLG.Pins:Layout() end
    end
end)

-- forget the upcoming legs (after the road setting changes)
function Nav:ClearLegs()
    legs, legCount, legQueue = {}, 0, {}
    BumpRev()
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
local REACH_TIGHT = 2.5 -- ... for a corner inside a building or at its door
local STRAY_TIGHT = 12
local REPLAN_GAP = 3    -- s between plans

Nav.route = nil         -- { wp, cont, pts, rem, idx }

local function SegDist(px, py, ax, ay, bx, by)
    local dx, dy = bx - ax, by - ay
    local L = dx * dx + dy * dy
    local t = L > 0 and max(0, min(1, ((px - ax) * dx + (py - ay) * dy) / L)) or 0
    local qx, qy = ax + dx * t - px, ay + dy * t - py
    return math.sqrt(qx * qx + qy * qy)
end

-- Precompute cumulative remaining yards from each corner so Nav:Remaining() is O(1) at 20 Hz
local function BuildRemainingTable(pts)
    local n = #pts
    local rem = {}
    rem[n] = 0
    for i = n - 1, 1, -1 do
        local dx = pts[i + 1][1] - pts[i][1]
        local dy = pts[i + 1][2] - pts[i][2]
        rem[i] = rem[i + 1] + math.sqrt(dx * dx + dy * dy)
    end
    return rem
end

local function SameWp(a, b)
    if a == b then return true end
    if not (a and b) then return false end
    return a.zone == b.zone and math.abs((a.x or 0) - (b.x or 0)) < 0.02 and math.abs((a.y or 0) - (b.y or 0)) < 0.02
end

-- Fast splice: when you stray off a long route (>500 yd left), route only to the nearest
-- forward corner on the existing route (~0.25s) instead of recomputing 3,000+ yd (~7s)!
function Nav:TrySplice(wp, R, px, py)
    local pts = R and R.pts
    if not (pts and #pts >= 4 and R.rem and (R.rem[R.idx] or 0) > 500) then return false end
    local bestIdx, bestD2 = nil, 800 * 800
    local startK = math.min(#pts - 1, R.idx)
    for k = startK, #pts - 1 do
        local dx, dy = pts[k][1] - px, pts[k][2] - py
        local d2 = dx * dx + dy * dy
        if d2 < bestD2 then
            bestD2 = d2
            bestIdx = k
        end
    end
    if not bestIdx or bestIdx >= #pts then return false end
    local jx, jy = pts[bestIdx][1], pts[bestIdx][2]
    local pz
    if UnitPosition then
        local ok, _, _, z = pcall(UnitPosition, "player")
        if ok and type(z) == "number" and z ~= 0 then pz = z end
    end
    local swimming = (IsSwimming and IsSwimming()) and true or false
    self.lastPlan = GetTime()
    self:Request(R.cont, px, py, jx, jy, function(sPts)
        if not SameWp(self.wantWp, wp) then return end
        if sPts and #sPts >= 2 and self.route == R then
            local merged = {}
            for i = 1, #sPts do merged[#merged + 1] = sPts[i] end
            for i = bestIdx + 1, #pts do merged[#merged + 1] = pts[i] end
            self.route = { wp = wp, cont = R.cont, pts = merged, rem = BuildRemainingTable(merged), idx = 2 }
            self.failed = nil
            BumpRev()
            if SLG.Pins then SLG.Pins:Layout() end
        else
            self:Plan(wp)
        end
    end, pz, swimming)
    return true
end

function Nav:Plan(wp)
    self.wantWp = wp
    self.lastPlan = GetTime()
    if not (wp and SLG_DB.useNav) then
        if self.route or self.journey then BumpRev() end
        self.route, self.journey = nil, nil
        return
    end
    -- Mid-flight: never compute a walking route backwards to a flight master!
    -- Keep the active flight journey's destination for display and replan once landed.
    if UnitOnTaxi and UnitOnTaxi("player") then
        self.onTaxi = true
        self.job = nil
        if self.route then
            self.route = nil
            BumpRev()
        end
        if self.journey then
            self.journey.wp = wp
        end
        if SLG.Pins then SLG.Pins:Layout() end
        return
    end
    local pCont, px, py = SLG.MapData:GetPlayerWorldPos()
    local tCont, tx, ty = SLG.MapData:GetWaypointWorldPos(wp.zone, wp.x, wp.y)
    if not (pCont and tCont and px and tx) then
        if self.route or self.journey then BumpRev() end
        self.route, self.journey = nil, nil
        -- Position wasn't ready yet (e.g. first frame of /reload): don't lock out replanning for 9s!
        self.lastPlan = 0
        return
    end
    if self.lastPos then
        self.lastPos[1], self.lastPos[2], self.lastPos[3] = pCont, px, py
    else
        self.lastPos = { pCont, px, py }
    end
    -- a flight, boat or portal first when that beats walking: walk to where it leaves from
    self:DataLoaded()
    local R0 = self.route
    local left = R0 and not self.journey and R0.cont == pCont and SameWp(R0.wp, wp) and self:Remaining(R0, px, py) or nil
    if R0 and not left and not self.journey and R0.cont == pCont then
        -- you're still at the last spot: the next one may be right overhead, or on the floor below (-1)
        local last = R0.pts[#R0.pts]
        local e = (last[1] - px) ^ 2 + (last[2] - py) ^ 2 <= 15 * 15 and DoorTo(pCont, last[1], last[2])
        if e then left = e.up and -1 or math.huge end
    end
    self.journey = nil
    local gx, gy, gCont = tx, ty, tCont
    local allowTravel = not wp.isCorpse and not (UnitIsGhost and UnitIsGhost("player"))
    if allowTravel and SLG.Travel then
        local J = SLG.Travel:Plan(pCont, px, py, tCont, tx, ty)
        if J then
            J.wp = wp
            self.journey = J
            gx, gy, gCont = J.first.x, J.first.y, J.first.cont
        end
    end
    if gCont ~= pCont then
        if self.route then self.route = nil; BumpRev() end
        return
    end
    -- keep the old route on screen while the new one is worked out
    if self.route and not SameWp(self.route.wp, wp) then self.route = nil; BumpRev() end
    local pz
    if UnitPosition then
        local ok, _, _, z = pcall(UnitPosition, "player")
        if ok and type(z) == "number" and z ~= 0 then pz = z end
    end
    local swimming = (IsSwimming and IsSwimming()) and true or false
    local straight = math.sqrt((tx - px) * (tx - px) + (ty - py) * (ty - py))
    -- Already standing right beside the target: skip A* so indoor multi-floor cells never loop!
    if not self.journey and straight <= 8 and not DoorTo(pCont, tx, ty) then
        local pts = { { px, py }, { gx, gy } }
        self.job = nil
        self.route = { wp = wp, cont = pCont, pts = pts, rem = BuildRemainingTable(pts), idx = 2 }
        self.failed = nil
        BumpRev()
        if SLG.Pins then SLG.Pins:Layout() end
        return
    end
    self:Request(pCont, px, py, gx, gy, function(pts)
        if not SameWp(self.wantWp, wp) then return end
        -- If Travel initially picked walking, verify against the REAL A* walking distance (or failure!)
        -- so thin mountain/canyon walls still switch to a known flight/boat/tram automatically.
        -- Recheck whenever the real walk is longer than Travel's 1.3x straight-line guess: at 1.8x
        -- (the old bar) Ironforge -> south Wetlands (1.7x, ~8 min) walked past a quicker Thelsamar flight.
        if allowTravel and not self.journey and SLG.Travel then
            local realWalk = pts and BuildRemainingTable(pts)[1] or math.huge
            if realWalk == math.huge or realWalk > straight * 1.35 then
                local J2 = SLG.Travel:Plan(pCont, px, py, tCont, tx, ty, realWalk)
                if J2 then
                    J2.wp = wp
                    self.journey = J2
                    self.route = nil
                    BumpRev()
                    if J2.first.cont == pCont then
                        self:Request(pCont, px, py, J2.first.x, J2.first.y, function(pts2)
                            if not SameWp(self.wantWp, wp) then return end
                            if pts2 then
                                self.route = { wp = wp, cont = pCont, pts = pts2, rem = BuildRemainingTable(pts2), idx = 2 }
                                self.failed = nil
                            else
                                self.route = nil
                            end
                            BumpRev()
                            if SLG.Pins then SLG.Pins:Layout() end
                        end, pz, swimming)
                    elseif SLG.Pins then
                        SLG.Pins:Layout()
                    end
                    return
                end
            end
        end
        if pts then
            self.route = { wp = wp, cont = pCont, pts = pts, rem = BuildRemainingTable(pts), idx = 2 }
            self.failed = nil
        else
            -- no walking way there (a portal, a boat, an island): straight line until you move a good way
            self.route = nil
            self.failed = { wp = wp, x = px, y = py }
        end
        BumpRev()
        if SLG.Pins then SLG.Pins:Layout() end
    end, pz, swimming, left)
end

-- called by the arrow ~20 times a second: moves along the route, replans when off it.
-- Returns the route when it is good to follow.
function Nav:Update(wp)
    if not SLG_DB.useNav then
        if self.route or self.journey then BumpRev() end
        self.route, self.journey = nil, nil
        return nil
    end
    if not SameWp(wp, self.wantWp) then
        self:Plan(wp)
        return nil
    end
    self.wantWp = wp
    if self.route and SameWp(self.route.wp, wp) then self.route.wp = wp end
    if self.journey and SameWp(self.journey.wp, wp) then self.journey.wp = wp end
    -- on a flight: drop the pre-flight walk line immediately and wait. Landed: plan again from here
    if UnitOnTaxi and UnitOnTaxi("player") then
        if not self.onTaxi then
            self.onTaxi = true
            self.job = nil
            if self.route then
                self.route = nil
                BumpRev()
                if SLG.Pins then SLG.Pins:Layout() end
            end
            if SLG.Travel then SLG.Travel:TookOff(self.journey) end
        elseif SLG.Travel and SLG.Travel.TickFlight then
            SLG.Travel:TickFlight()
        end
        return nil
    end
    if self.onTaxi then
        self.onTaxi = false
        if SLG.Travel then SLG.Travel:Landed() end
        self:Plan(wp)
        return nil
    end
    local pCont, px, py = SLG.MapData:GetPlayerWorldPos()
    do
        local L = self.lastPos
        if pCont and L and (pCont ~= L[1] or (px - L[2]) * (px - L[2]) + (py - L[3]) * (py - L[3]) > 150 * 150) then
            self:Plan(wp)
            return nil
        end
        if pCont then
            if L then
                L[1], L[2], L[3] = pCont, px, py
            else
                self.lastPos = { pCont, px, py }
            end
        end
    end
    local R = self.route
    if not R or not SameWp(R.wp, wp) then
        local F = self.failed
        local waitGap = (F and SameWp(F.wp, wp)) and (REPLAN_GAP * 3) or 1.0
        if wp and not self.job and GetTime() - (self.lastPlan or 0) > waitGap then
            local moved = true
            if F and SameWp(F.wp, wp) then
                moved = px and ((px - F.x) * (px - F.x) + (py - F.y) * (py - F.y)) > 80 * 80
            end
            if moved then self:Plan(wp) end
        end
        return nil
    end
    if pCont ~= R.cont or not px then return nil end
    local pts = R.pts
    local oldIdx = R.idx
    -- Already arrived at the final destination: collapse any leftover indoor/stair loop immediately
    if not self.journey and R.idx < #pts then
        local gdx, gdy = pts[#pts][1] - px, pts[#pts][2] - py
        -- ... unless there is still a wall to walk round
        if gdx * gdx + gdy * gdy <= 8 * 8 and not (pts[#pts][3] and self:Remaining(R, px, py) > 10) then
            R.idx = #pts
        end
    end
    -- reached corners drop off
    while R.idx < #pts do
        local c = pts[R.idx]
        local dx, dy = c[1] - px, c[2] - py
        local reach = c[3] and REACH_TIGHT or REACH
        if dx * dx + dy * dy > reach * reach then
            -- past a corner in a hallway without touching it: already on the next stretch
            local nx = pts[R.idx + 1]
            if not (c[3] and SegDist(px, py, c[1], c[2], nx[1], nx[2]) < 1.5) then break end
        end
        R.idx = R.idx + 1
    end
    -- If player cut slightly wide past a corner and is now closer to a later segment on the route,
    -- jump R.idx forward immediately so the line never tethers backwards!
    local curD = SegDist(px, py, pts[R.idx - 1][1], pts[R.idx - 1][2], pts[R.idx][1], pts[R.idx][2])
    if curD > REACH and R.idx < #pts then
        local bestK, bestD = nil, curD
        local limit = math.min(#pts, R.idx + 12)
        for k = R.idx + 1, limit do
            local sd = SegDist(px, py, pts[k - 1][1], pts[k - 1][2], pts[k][1], pts[k][2])
            if sd < bestD - 4 and sd <= STRAY then
                bestD = sd
                bestK = k
            end
        end
        if bestK then
            R.idx = bestK
            curD = bestD
        end
    end
    if R.idx ~= oldIdx then BumpRev() end
    if curD > (pts[R.idx][3] and STRAY_TIGHT or STRAY) and GetTime() - (self.lastPlan or 0) > REPLAN_GAP and not self.job then
        if not self:TrySplice(wp, R, px, py) then
            self:Plan(wp)
        end
    end
    -- back inside a building after its door dropped off the route: plan again, so the line leads out through
    -- the door instead of straight through the wall
    if pts[R.idx][3] then self.doorPlan = nil end
    if curD > 6 and not pts[R.idx][3] and not self.job and GetTime() - (self.lastPlan or 0) > REPLAN_GAP
        and IsIndoors and IsIndoors()
    then
        local P = self.doorPlan
        if not P or (P[1] - px) ^ 2 + (P[2] - py) ^ 2 > 8 * 8 then
            local e = DoorHere(pCont, px, py)
            local m = e and not e.hall and e.pts[1]
            if m and (m[1] - px) ^ 2 + (m[2] - py) ^ 2 > 6 * 6 then
                self.doorPlan = { px, py }
                self:Plan(wp)
            end
        end
    end
    return R, px, py
end

-- the travel step to show under the arrow ("Fly: Rut'theran Village to Auberdine" or "In flight -> Menethil Harbor")
function Nav:JourneyHint(wp)
    local J = self.journey
    if UnitOnTaxi and UnitOnTaxi("player") then
        if J and J.flyTo then
            local dest = J.flyTo:match("^([^,]+)") or J.flyTo
            return "In flight -> " .. dest
        end
        return "In flight"
    end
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

-- yards still to walk along the route from (px, py) — O(1) using precomputed suffix lengths
function Nav:Remaining(R, px, py)
    local pts = R.pts
    local c = pts[R.idx]
    local dx, dy = c[1] - px, c[2] - py
    local d = math.sqrt(dx * dx + dy * dy)
    if R.rem then
        return d + (R.rem[R.idx] or 0)
    end
    for i = R.idx, #pts - 1 do
        d = d + math.sqrt((pts[i + 1][1] - pts[i][1]) ^ 2 + (pts[i + 1][2] - pts[i][2]) ^ 2)
    end
    return d
end
