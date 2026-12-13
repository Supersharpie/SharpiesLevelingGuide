-- ============================================================================
-- Sharpie's Leveling Guide — Travel.lua
-- Picks flights (known flight paths only), boats, zeppelins, the tram and portals
-- when they beat walking. Flight network: TravelData.lua
-- (from the game's taxi tables). Docks below are world coordinates.
-- Copyright (c) 2026 SuperSharpie. All Rights Reserved.
-- ============================================================================

local _, SLG = ...
local Travel = {}
SLG.Travel = Travel

-- Docks in world coordinates { continent, X, Y, name } (Forever client data, via warcraftmaps.com, 12-01).
-- len = sailed / flown yards; the time is len / RIDE_SPEED plus an average wait, capped.
-- fac: A Alliance, H Horde, N anyone. Portal ends: spotted on warcraftmaps.com by the user (12-01).
Travel.TRANSPORTS = {
    { kind = "Boat", fac = "N", len = 2787, a = { 1, -1006, -3842, "Ratchet" }, b = { 0, -14278, 583, "Booty Bay" } },
    { kind = "Zeppelin", fac = "H", len = 2422, a = { 0, -12464, 232, "Grom'gol" }, b = { 1, 1361, -4631, "Orgrimmar" } },
    { kind = "Boat", fac = "A", len = 2441, a = { 0, -3905, -586, "Menethil Harbor" }, b = { 1, -4016, -4741, "Theramore" } },
    { kind = "Boat", fac = "A", len = 2219, a = { 1, 8532, 1024, "Rut'theran Village" }, b = { 1, 6594, 760, "Auberdine" } },
    { kind = "Boat", fac = "A", len = 2154, a = { 0, -3905, -586, "Menethil Harbor" }, b = { "Darkshore", 32.4, 43.8, "Auberdine" } },   -- south pier (user, in game 12-01)
    { kind = "Zeppelin", fac = "H", len = 4000, a = { 0, -12464, 232, "Grom'gol" }, b = { 0, 2063, 235, "Undercity" } },
    { kind = "Zeppelin", fac = "H", len = 3297, a = { 1, 1361, -4631, "Orgrimmar" }, b = { 0, 2063, 235, "Undercity" } },
    { kind = "Boat", fac = "A", len = 899, a = { 1, -4197, 3287, "Feathermoon" }, b = { 1, -4348, 2444, "the Feralas coast" } },
    { kind = "Boat", fac = "A", len = 3336, a = { 0, -3905, -586, "Menethil Harbor" }, b = { 0, -1103, -555, "Southshore" } },
    { kind = "Boat", fac = "A", len = 1964, a = { 0, -1103, -555, "Southshore" }, b = { "Darkshore", 32.4, 43.8, "Auberdine" } },   -- same boat and pier as Menethil (user 12-01)
    { kind = "Boat", fac = "N", len = 1561, a = { 1, -6933, -4951, "the Tanaris coast" }, b = { 0, -8232, -5801, "Powderfuse Port" } },
    { kind = "Boat", fac = "A", len = 1572, a = { "Darkshore", 30.8, 41.0, "Auberdine" }, b = { 0, -8654, 1344, "Stormwind" } },   -- west pier (user, in game 12-01); 6594, 760 is the Teldrassil pier
    { kind = "Tram", fac = "A", t = 150, a = { 0, -8346, 514, "the Stormwind tram" }, b = { 0, -4840, -1330, "the Ironforge tram" } },
    { kind = "Portal", fac = "A", t = 10, a = { 1, 8790, 974, "Rut'theran Village" }, b = { 1, 9947, 2630, "Darnassus" } },
    { kind = "Airship", fac = "A", len = 2690, a = { 0, 545, 424, "Dalaran" }, b = { 2991, 1848, 569, "Zephras Isle" } },
    { kind = "Portal", fac = "A", race = 4294967296, oneWay = true, t = 10, a = { 0, 442, 444, "Dalaran" }, b = { 0, -9000, 856, "Stormwind" } },   -- Skyborne Portal
    { kind = "Airship", fac = "H", len = 2214, a = { 1, -802, 367, "Thunder Bluff" }, b = { 2991, 1953, 1019, "Zephras Isle" } },
}
local RIDE_SPEED, RIDE_WAIT, RIDE_MAX = 25, 120, 330

-- places you can't walk in or out of (only by portal, boat or flight): walking links stay inside
Travel.ENCLOSED = {
    { cont = 1, x = 8600, y = 900, r = 400, name = "Rut'theran Village" },   -- under Teldrassil: the portal goes up
}

local function Enclosure(cont, x, y)
    for i, e in ipairs(Travel.ENCLOSED) do
        if e.cont == cont and (x - e.x) ^ 2 + (y - e.y) ^ 2 <= e.r * e.r then return i end
    end
    return 0
end

-- a dock as continent, X, Y (zone coordinates are converted)
local function Dock(d)
    if type(d[1]) == "number" then return d[1], d[2], d[3] end
    local c, x, y = SLG.MapData:GetWaypointWorldPos(d[1], d[2], d[3])
    return c, x, y
end

local WALK_DETOUR = 1.18    -- empirically calibrated from 1,000+ Forever runs (1.10 open, 1.18 hilly, 1.38 city)
local FLY_OVERHEAD = 15     -- s to talk to the flight master and take off
local MIN_SAVE = 45         -- s a journey must save over walking...
local MIN_SAVE_SHARE = 0.15 -- ...and this share of the walk
local DEFAULT_FLY_SPEED = 29 -- empirically calibrated from 33 Forever flights (median 28.8-29.5 yd/s)

local lower = string.lower

local function RunSpeed()
    return (IsMounted and IsMounted()) and 11.2 or 7.0
end

local function Known(name)
    local fps = SLG_CharDB and SLG_CharDB.fps
    if not fps then return false end
    local full = lower(name)
    return fps[full] or fps[lower(name:match("^([^,]+)") or name)] or false
end

local function Short(name) return name:match("^([^,]+)") or name end

function Travel:FlySpeed()
    return SLG_DB.flightSpeed or DEFAULT_FLY_SPEED
end

-- Reverse a flat { x1, y1, x2, y2, ... } curve array (used when only the opposite direction is recorded)
local function ReverseFlat(arr)
    local n = #arr
    local out = {}
    local k = 0
    for i = n - 1, 1, -2 do
        k = k + 1; out[k] = arr[i]
        k = k + 1; out[k] = arr[i + 1]
    end
    return out
end

-- Look up a curved flight path { x1, y1, ... } for (fromId -> toId):
-- prefers live-recorded SLG_DB.flightPaths, then TravelData.lua shipped curves,
-- falling back to reversing the opposite direction's curve if recorded.
function Travel:GetFlightCurve(fromId, toId)
    if not fromId or not toId then return nil end
    local data = _G.SLG_NAV_TRAVEL
    local db = SLG_DB and SLG_DB.flightPaths
    local shipped = data and data.paths
    local key = fromId .. ">" .. toId
    local pts = (db and db[key]) or (shipped and shipped[key])
    if pts and #pts >= 6 then return pts end
    local revKey = toId .. ">" .. fromId
    local rev = (db and db[revKey]) or (shipped and shipped[revKey])
    if rev and #rev >= 6 then return ReverseFlat(rev) end
    return nil
end

-- returns a journey { first = {cont, x, y, label}, hint, flyTo, flyYards } or nil when walking is best
-- realWalkYards: optional actual A* walking distance (or math.huge if unreachable on foot)
function Travel:Plan(pc, px, py, tc, tx, ty, realWalkYards)
    local data = _G.SLG_NAV_TRAVEL
    if not data or not SLG_DB.useTravel then return nil end
    local fac = (UnitFactionGroup and UnitFactionGroup("player") == "Horde") and "H" or "A"

    local P, edges = {}, {}
    local function add(cont, x, y, label, name, nodeId)
        P[#P + 1] = { cont = cont, x = x, y = y, label = label, name = name, nodeId = nodeId, encl = Enclosure(cont, x, y) }
        edges[#P] = {}
        return #P
    end
    local function link(a, b, cost, kind, yards)
        table.insert(edges[a], { b, cost, kind, yards })
    end
    add(pc, px, py, "you")
    add(tc, tx, ty, "target")

    local fp = {}
    for id, n in pairs(data.nodes) do
        if (n[5] == "B" or n[5] == fac) and Known(n[1]) then
            fp[id] = add(n[2], n[3], n[4], Short(n[1]), n[1], id)
        end
    end
    local fs = self:FlySpeed()
    for _, f in ipairs(data.flights) do
        local a, b = fp[f[1]], fp[f[2]]
        if a and b then link(a, b, f[3] / fs, "Fly", f[3]) end
    end
    for _, tr in ipairs(self.TRANSPORTS) do
        if (tr.fac == "N" or tr.fac == fac) and (not tr.race or tr.race == SLG:GetPlayerRaceBit()) then
            local ca, ax, ay = Dock(tr.a)
            local cb, bx, by = Dock(tr.b)
            if ca and cb and ax and bx then
                local ia = add(ca, ax, ay, tr.a[4])
                local ib = add(cb, bx, by, tr.b[4])
                local t = tr.t or math.min(RIDE_MAX, RIDE_WAIT + tr.len / RIDE_SPEED)
                link(ia, ib, t, tr.kind)
                if not tr.oneWay then link(ib, ia, t, tr.kind) end
            end
        end
    end

    -- Dijkstra; walking links every pair on the same continent
    local speed = RunSpeed()
    local n = #P
    local dist, prev, how, done = { [1] = 0 }, {}, {}, {}
    for _ = 1, n do
        local u, best = nil, math.huge
        for i = 1, n do
            if not done[i] and dist[i] and dist[i] < best then u, best = i, dist[i] end
        end
        if not u then break end
        done[u] = true
        if u == 2 then break end
        local pu = P[u]
        for v = 2, n do
            if not done[v] and P[v].cont == pu.cont and P[v].encl == pu.encl then
                local c
                if u == 1 and v == 2 then
                    if realWalkYards then
                        c = best + realWalkYards / speed
                    else
                        local dx, dy = P[v].x - pu.x, P[v].y - pu.y
                        local detour = (SLG.Nav and SLG.Nav.LineDetourFactor)
                            and SLG.Nav:LineDetourFactor(pu.cont, pu.x, pu.y, P[v].x, P[v].y) or WALK_DETOUR
                        c = best + math.sqrt(dx * dx + dy * dy) * detour / speed
                    end
                else
                    local dx, dy = P[v].x - pu.x, P[v].y - pu.y
                    c = best + math.sqrt(dx * dx + dy * dy) * WALK_DETOUR / speed
                end
                if not dist[v] or c < dist[v] then dist[v], prev[v], how[v] = c, u, "walk" end
            end
        end
        for _, e in ipairs(edges[u]) do
            local v = e[1]
            local c = best + e[2] + (e[3] == "Fly" and how[u] ~= "Fly" and FLY_OVERHEAD or 0)
            if not done[v] and (not dist[v] or c < dist[v]) then
                dist[v], prev[v], how[v] = c, u, e[3]
                P[v].yards = e[4]
            end
        end
    end
    if not dist[2] then return nil end

    -- the chain of stops, start to target
    local chain = {}
    local k = 2
    while k do
        table.insert(chain, 1, k)
        k = prev[k]
    end
    local firstTravel
    for i = 2, #chain do
        if how[chain[i]] ~= "walk" then firstTravel = i; break end
    end
    if not firstTravel then return nil end

    if pc == tc and P[1].encl == P[2].encl then
        local walk
        if realWalkYards then
            walk = realWalkYards / speed
        else
            local dx, dy = tx - px, ty - py
            local detour = (SLG.Nav and SLG.Nav.LineDetourFactor)
                and SLG.Nav:LineDetourFactor(pc, px, py, tx, ty) or WALK_DETOUR
            walk = math.sqrt(dx * dx + dy * dy) * detour / speed
        end
        if dist[2] > walk - MIN_SAVE or dist[2] > walk * (1 - MIN_SAVE_SHARE) then return nil end
    end

    -- the first travel leg: consecutive flights are one trip
    local kind = how[chain[firstTravel]]
    local from = P[chain[firstTravel - 1]]
    local last, yards = firstTravel, P[chain[firstTravel]].yards or 0
    if kind == "Fly" then
        while chain[last + 1] and how[chain[last + 1]] == "Fly" do
            last = last + 1
            yards = yards + (P[chain[last]].yards or 0)
        end
    end
    local to = P[chain[last]]
    local hint = string.format("%s: %s to %s", kind, from.label, to.label)
    -- and what comes after it, so the boat after a portal is no surprise
    for i = last + 1, #chain do
        local k2 = how[chain[i]]
        if k2 ~= "walk" then
            hint = hint .. string.format(", then %s to %s", string.lower(k2), P[chain[i]].label)
            break
        end
    end
    local stops = {}
    for i = firstTravel, #chain do
        local a, b = P[chain[i - 1]], P[chain[i]]
        local segKind = how[chain[i]]
        stops[#stops + 1] = {
            kind = segKind,
            ac = a.cont, ax = a.x, ay = a.y,
            bc = b.cont, bx = b.x, by = b.y,
            fromId = a.nodeId,
            toId = b.nodeId,
            pts = (segKind == "Fly" and a.nodeId and b.nodeId) and self:GetFlightCurve(a.nodeId, b.nodeId) or nil,
        }
    end
    local J = {
        first = { cont = from.cont, x = from.x, y = from.y, label = from.label },
        kind = kind,
        hint = hint,
        flyTo = (kind == "Fly") and to.name or nil,
        flyYards = (kind == "Fly") and yards or nil,
        stops = stops,
        seconds = dist[2],
    }
    return J
end

-- ----------------------------------------------------------------------------
-- Live flight-path curve recorder (learns real curved taxi routes as you fly)
-- ----------------------------------------------------------------------------
local function NearestFlightNode(data, cont, x, y, maxD)
    local bestId, bestD2 = nil, (maxD or 260) ^ 2
    for id, n in pairs(data.nodes) do
        if n[2] == cont then
            local dx, dy = x - n[3], y - n[4]
            local d2 = dx * dx + dy * dy
            if d2 < bestD2 then
                bestD2 = d2
                bestId = id
            end
        end
    end
    return bestId, math.sqrt(bestD2)
end

local function PtSegDistSq(px, py, ax, ay, bx, by)
    local dx, dy = bx - ax, by - ay
    local l2 = dx * dx + dy * dy
    if l2 <= 0 then
        local ex, ey = px - ax, py - ay
        return ex * ex + ey * ey
    end
    local t = ((px - ax) * dx + (py - ay) * dy) / l2
    if t < 0 then t = 0 elseif t > 1 then t = 1 end
    local ex, ey = ax + dx * t - px, ay + dy * t - py
    return ex * ex + ey * ey
end

local function RDP(pts, i1, i2, epsSq, out)
    if i2 <= i1 + 1 then return end
    local ax, ay = pts[i1][1], pts[i1][2]
    local bx, by = pts[i2][1], pts[i2][2]
    local maxD2, idx = -1, 0
    for i = i1 + 1, i2 - 1 do
        local d2 = PtSegDistSq(pts[i][1], pts[i][2], ax, ay, bx, by)
        if d2 > maxD2 then
            maxD2 = d2
            idx = i
        end
    end
    if maxD2 > epsSq and idx > 0 then
        RDP(pts, i1, idx, epsSq, out)
        out[#out + 1] = pts[idx]
        RDP(pts, idx, i2, epsSq, out)
    end
end

local function SimplifyCurve(pts, eps)
    local n = #pts
    if n <= 2 then return pts end
    local tol = eps or 45
    local out
    for _ = 1, 3 do
        out = { pts[1] }
        RDP(pts, 1, n, tol * tol, out)
        out[#out + 1] = pts[n]
        if #out <= 20 then break end
        tol = tol * 1.6
    end
    return out
end

local function DirectFlights(self, data)
    if self._directFlights then return self._directFlights end
    local map = {}
    for _, f in ipairs(data.flights) do
        map[f[1] .. ">" .. f[2]] = true
    end
    self._directFlights = map
    return map
end

local function SaveFlightSegment(data, aId, bId, rawPts)
    if not SLG_DB or not rawPts or #rawPts < 3 then return end
    local na, nb = data.nodes[aId], data.nodes[bId]
    if not na or not nb then return end
    local pts = {}
    for i = 1, #rawPts do pts[i] = rawPts[i] end
    pts[1] = { na[3], na[4] }
    pts[#pts] = { nb[3], nb[4] }
    local simp = SimplifyCurve(pts, 45)
    if #simp < 3 then return end
    local flat = {}
    local k = 0
    for i = 1, #simp do
        k = k + 1; flat[k] = math.floor(simp[i][1] * 10 + 0.5) / 10
        k = k + 1; flat[k] = math.floor(simp[i][2] * 10 + 0.5) / 10
    end
    if not SLG_DB.flightPaths then SLG_DB.flightPaths = {} end
    SLG_DB.flightPaths[aId .. ">" .. bId] = flat
end

-- flight timing & live curve recording: learn real flight speed + actual curved taxi tracks
function Travel:TookOff(J)
    if J and J.flyYards then self.flight = { t = GetTime(), yards = J.flyYards } end
    local cont, px, py
    if SLG.MapData then cont, px, py = SLG.MapData:GetPlayerWorldPos() end
    if cont and px and py then
        self.rec = { cont = cont, pts = { { px, py } }, lastT = GetTime() }
    else
        self.rec = nil
    end
end

function Travel:TickFlight()
    local now = GetTime()
    local rec = self.rec
    if rec and now - rec.lastT < 1.5 then return end
    local cont, px, py
    if SLG.MapData then cont, px, py = SLG.MapData:GetPlayerWorldPos() end
    if not cont or not px or not py then return end
    if not rec then
        self.rec = { cont = cont, pts = { { px, py } }, lastT = now }
        return
    end
    if cont ~= rec.cont then
        self.rec = nil
        return
    end
    rec.lastT = now
    local pts = rec.pts
    local last = pts[#pts]
    local dx, dy = px - last[1], py - last[2]
    if dx * dx + dy * dy >= 25 * 25 and #pts < 400 then
        pts[#pts + 1] = { px, py }
    end
end

function Travel:Landed()
    -- 1. Update learned flight speed if this was a planned journey
    local F = self.flight
    self.flight = nil
    if F then
        local secs = GetTime() - F.t
        if secs >= 20 then
            local s = F.yards / secs
            if s >= 12 and s <= 80 then
                SLG_DB.flightSpeed = (SLG_DB.flightSpeed or DEFAULT_FLY_SPEED) * 0.6 + s * 0.4
            end
        end
    end

    -- 2. Save recorded curved flight path (works for both planned and manual flights)
    local rec = self.rec
    self.rec = nil
    local data = _G.SLG_NAV_TRAVEL
    if not rec or not data or not data.nodes or #rec.pts < 3 then return end
    local cont, px, py
    if SLG.MapData then cont, px, py = SLG.MapData:GetPlayerWorldPos() end
    if cont == rec.cont and px and py then
        local last = rec.pts[#rec.pts]
        local dx, dy = px - last[1], py - last[2]
        if dx * dx + dy * dy >= 25 then
            rec.pts[#rec.pts + 1] = { px, py }
        end
    end
    local pts = rec.pts
    if #pts < 4 then return end
    local aId = NearestFlightNode(data, rec.cont, pts[1][1], pts[1][2], 260)
    local bId = NearestFlightNode(data, rec.cont, pts[#pts][1], pts[#pts][2], 260)
    if not aId or not bId or aId == bId then return end

    local direct = DirectFlights(self, data)
    if direct[aId .. ">" .. bId] then
        SaveFlightSegment(data, aId, bId, pts)
        return
    end

    -- Multi-hop flight (A -> B -> C): split at any intermediate flight nodes passed within 220 yd
    local splits = { { idx = 1, id = aId } }
    local curId, bestIdx, bestD2 = nil, nil, 0
    for i = 2, #pts - 1 do
        local mId, mD = NearestFlightNode(data, rec.cont, pts[i][1], pts[i][2], 220)
        if mId and mId ~= aId and mId ~= bId then
            local d2 = mD * mD
            if mId == curId then
                if d2 < bestD2 then bestIdx, bestD2 = i, d2 end
            else
                if curId and bestIdx and splits[#splits].id ~= curId then
                    splits[#splits + 1] = { idx = bestIdx, id = curId }
                end
                curId, bestIdx, bestD2 = mId, i, d2
            end
        elseif curId then
            if bestIdx and splits[#splits].id ~= curId then
                splits[#splits + 1] = { idx = bestIdx, id = curId }
            end
            curId, bestIdx = nil, nil
        end
    end
    if curId and bestIdx and splits[#splits].id ~= curId then
        splits[#splits + 1] = { idx = bestIdx, id = curId }
    end
    splits[#splits + 1] = { idx = #pts, id = bId }

    for s = 1, #splits - 1 do
        local u, v = splits[s], splits[s + 1]
        if u.id ~= v.id and direct[u.id .. ">" .. v.id] and (v.idx - u.idx) >= 2 then
            local sub = {}
            for i = u.idx, v.idx do sub[#sub + 1] = pts[i] end
            SaveFlightSegment(data, u.id, v.id, sub)
        end
    end
end
