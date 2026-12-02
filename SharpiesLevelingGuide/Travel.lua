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

local WALK_DETOUR = 1.3     -- walking is this much longer than the straight line, on average
local FLY_OVERHEAD = 15     -- s to talk to the flight master and take off
local MIN_SAVE = 45         -- s a journey must save over walking...
local MIN_SAVE_SHARE = 0.15 -- ...and this share of the walk
local DEFAULT_FLY_SPEED = 32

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

-- returns a journey { first = {cont, x, y, label}, hint, flyTo, flyYards } or nil when walking is best
function Travel:Plan(pc, px, py, tc, tx, ty)
    local data = _G.SLG_NAV_TRAVEL
    if not data or not SLG_DB.useTravel then return nil end
    local fac = (UnitFactionGroup and UnitFactionGroup("player") == "Horde") and "H" or "A"

    local P, edges = {}, {}
    local function add(cont, x, y, label, name)
        P[#P + 1] = { cont = cont, x = x, y = y, label = label, name = name, encl = Enclosure(cont, x, y) }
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
            fp[id] = add(n[2], n[3], n[4], Short(n[1]), n[1])
        end
    end
    local fs = self:FlySpeed()
    for _, f in ipairs(data.flights) do
        local a, b = fp[f[1]], fp[f[2]]
        if a and b then link(a, b, f[3] / fs, "Fly", f[3]) end
    end
    for _, tr in ipairs(self.TRANSPORTS) do
        if tr.fac == "N" or tr.fac == fac then
            local ca, ax, ay = Dock(tr.a)
            local cb, bx, by = Dock(tr.b)
            if ca and cb and ax and bx then
                local ia = add(ca, ax, ay, tr.a[4])
                local ib = add(cb, bx, by, tr.b[4])
                local t = tr.t or math.min(RIDE_MAX, RIDE_WAIT + tr.len / RIDE_SPEED)
                link(ia, ib, t, tr.kind)
                link(ib, ia, t, tr.kind)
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
                local dx, dy = P[v].x - pu.x, P[v].y - pu.y
                local c = best + math.sqrt(dx * dx + dy * dy) * WALK_DETOUR / speed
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
        local dx, dy = tx - px, ty - py
        local walk = math.sqrt(dx * dx + dy * dy) * WALK_DETOUR / speed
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
    local J = {
        first = { cont = from.cont, x = from.x, y = from.y, label = from.label },
        kind = kind,
        hint = hint,
        flyTo = (kind == "Fly") and to.name or nil,
        flyYards = (kind == "Fly") and yards or nil,
        seconds = dist[2],
    }
    return J
end

-- flight timing: learn the real speed from flights taken on a planned journey
function Travel:TookOff(J)
    if J and J.flyYards then self.flight = { t = GetTime(), yards = J.flyYards } end
end

function Travel:Landed()
    local F = self.flight
    self.flight = nil
    if not F then return end
    local secs = GetTime() - F.t
    if secs < 20 then return end
    local s = F.yards / secs
    if s < 12 or s > 80 then return end
    SLG_DB.flightSpeed = (SLG_DB.flightSpeed or DEFAULT_FLY_SPEED) * 0.6 + s * 0.4
end
