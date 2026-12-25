-- ============================================================================
-- Sharpie's Leveling Guide — Pins.lua
-- World map + minimap pins for the current step: every camp, the path
-- breadcrumbs, background goals and the next two steps.
-- Copyright (c) 2026 SuperSharpie. All Rights Reserved.
-- ============================================================================

local _, SLG = ...
local Pins = {}
SLG.Pins = Pins

local WHITE = "Interface\\Buttons\\WHITE8X8"
local MASK = "Interface\\CharacterFrame\\TempPortraitAlphaMask"

-- minimap diameter in yards per zoom level (the values HereBeDragons uses)
local MINIMAP_YARDS = {
    indoor  = { [0] = 300, [1] = 240, [2] = 180, [3] = 120, [4] = 80, [5] = 50 },
    outdoor = { [0] = 466 + 2 / 3, [1] = 400, [2] = 333 + 1 / 3, [3] = 266 + 2 / 6, [4] = 200, [5] = 133 + 1 / 3 },
}

-- pin size on the world map; the minimap uses 75% of it
local SIZE = { active = 18, camp = 14, visited = 11, path = 10, sticky = 12, next = 12, pool = 9 }

Pins.entries = {}
Pins.world = {}
Pins.mini = {}
Pins.worldPools = {}
Pins.miniPools = {}
Pins._rev = 0
Pins._chain = {}
Pins._wPts = {}
Pins._mPts = {}

local scratchVec = CreateVector2D and CreateVector2D(0, 0) or nil

local function StepLabel(step)
    return step.target
        or (step.actions and step.actions[1] and step.actions[1].text)
        or (step.waypoints and step.waypoints[1] and step.waypoints[1].zone)
        or "Step"
end

-- ----------------------------------------------------------------------------
-- Pin frames: a dark round edge, a coloured dot, an optional halo and a number
-- ----------------------------------------------------------------------------
local function Circle(tex, owner)
    if owner.CreateMaskTexture then
        local m = owner:CreateMaskTexture()
        m:SetTexture(MASK, "CLAMPTOBLACKADDITIVE", "CLAMPTOBLACKADDITIVE")
        m:SetAllPoints(tex)
        tex:AddMaskTexture(m)
    end
end

local function CreatePin(parent)
    local p = CreateFrame("Frame", nil, parent)
    p:SetSize(16, 16)

    local halo = p:CreateTexture(nil, "BACKGROUND")
    halo:SetTexture(WHITE)
    halo:SetPoint("CENTER")
    Circle(halo, p)
    p.halo = halo

    local edge = p:CreateTexture(nil, "ARTWORK", nil, 1)
    edge:SetTexture(WHITE)
    edge:SetAllPoints()
    Circle(edge, p)
    p.edge = edge

    local dot = p:CreateTexture(nil, "ARTWORK", nil, 2)
    dot:SetTexture(WHITE)
    dot:SetPoint("TOPLEFT", 2, -2)
    dot:SetPoint("BOTTOMRIGHT", -2, 2)
    Circle(dot, p)
    p.dot = dot

    local num = p:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    num:SetPoint("CENTER", 0, 0)
    p.num = num

    p:EnableMouse(true)
    p:SetScript("OnEnter", function(self) Pins:ShowTooltip(self) end)
    p:SetScript("OnLeave", function() GameTooltip:Hide() end)
    p:Hide()
    return p
end

local function GetPin(pool, idx, parent)
    local p = pool[idx]
    if not p then
        p = CreatePin(parent)
        pool[idx] = p
    end
    return p
end

local function HideFrom(pool, first)
    for i = first, #pool do pool[i]:Hide() end
end

-- ----------------------------------------------------------------------------
-- What to show
-- ----------------------------------------------------------------------------
local function AddEntry(list, wp, kind, data)
    if not wp or not wp.zone or not wp.x or not wp.y then return end
    local e = data or {}
    e.wp, e.kind = wp, kind
    e.zone, e.x, e.y = wp.zone, wp.x, wp.y
    local cont, wx, wy, mapID = SLG.MapData:GetWaypointWorldPos(wp.zone, wp.x, wp.y)
    e.cont, e.wx, e.wy, e.mapID = cont, wx, wy, mapID
    if cont and CreateVector2D then e.vec = CreateVector2D(wx, wy) end
    table.insert(list, e)
end

local function SamePlace(a, b)
    return a.zone == b.zone and math.abs(a.x - b.x) < 0.3 and math.abs(a.y - b.y) < 0.3
end

function Pins:Rebuild()
    local list = {}
    self.entries = list
    local E = SLG.Engine
    local g = E and E.currentGuide
    local step = g and g.steps[E.stepIdx]
    if not step then self._rev = (self._rev or 0) + 1; self:Layout(); return end
    local gid, sIdx = g.id, E.stepIdx
    local label = StepLabel(step)

    -- path breadcrumbs of the current step
    if step.path then
        for i, bc in ipairs(step.path) do
            AddEntry(list, bc, "path", { gid = gid, stepIdx = sIdx, idx = i, total = #step.path,
                label = bc.label or (bc.zone .. " Pass") })
        end
    end

    -- every camp of the current step (a loop-closing last waypoint is the first camp again)
    local wps = step.waypoints or {}
    local count = #wps
    if count >= 2 and SamePlace(wps[1], wps[count]) then count = count - 1 end
    for i = 1, count do
        AddEntry(list, wps[i], "camp", { gid = gid, stepIdx = sIdx, idx = i, total = count, label = wps[i].label or label })
    end

    -- objectives with a spot of their own (act.at or ObjectiveSpots), while still open
    for aIdx, act in ipairs(step.actions or {}) do
        local spot = SLG.SpotFor and SLG.SpotFor(act)
        if spot and E.EvalAction and not E:EvalAction(act, sIdx, aIdx) then
            AddEntry(list, spot, "camp", { idx = 1, total = 1, label = act.text or label })
        end
    end

    -- background goals still open
    for _, st in ipairs(E.activeStickies or {}) do
        for _, wp in ipairs(st.step.waypoints or {}) do
            AddEntry(list, wp, "sticky", { label = StepLabel(st.step) })
        end
    end

    -- the next two real steps, unless they share a spot with this one
    local shown = 0
    local i = sIdx + 1
    while shown < 2 and g.steps[i] do
        local st = g.steps[i]
        if not st.stickyUntil and (not E.IsStepEligible or E:IsStepEligible(st)) then
            shown = shown + 1
            local wp = st.waypoints and st.waypoints[1]
            if wp then
                local dup = false
                for _, e in ipairs(list) do
                    if SamePlace(e, wp) then dup = true; break end
                end
                if not dup then AddEntry(list, wp, "next", { label = StepLabel(st), ahead = shown }) end
            end
        end
        i = i + 1
    end

    -- have the walking maps ready for every continent these steps are on
    if SLG.Nav then
        local conts, seen = {}, {}
        for _, e in ipairs(list) do
            if e.cont and not seen[e.cont] then seen[e.cont] = true; conts[#conts + 1] = e.cont end
        end
        SLG.Nav:Preload(conts)
    end

    self._rev = (self._rev or 0) + 1
    self:Layout()
end

-- live state: camps you reached go grey, cleared breadcrumbs go away, the arrow's target glows
local function StateOf(e)
    local arrowWp = SLG.Arrow and SLG.Arrow.currentTarget
    if e.kind == "path" then
        local cleared = SLG_CharDB.visitedPath and SLG_CharDB.visitedPath[e.gid] and SLG_CharDB.visitedPath[e.gid][e.stepIdx] or 0
        if e.idx <= cleared then return nil end
        return (e.wp == arrowWp) and "active" or "path"
    elseif e.kind == "camp" then
        if e.wp == arrowWp then return "active" end
        local v = SLG_CharDB.visitedCamps and SLG_CharDB.visitedCamps[e.gid] and SLG_CharDB.visitedCamps[e.gid][e.stepIdx]
        if v and v[e.idx] then return "visited" end
        return "camp"
    end
    return e.kind
end

local function Style(p, e, state, mult)
    local T = Pins.theme
    local col = (state == "active" or state == "camp") and T.Accent
        or (state == "path") and T.Value
        or (state == "sticky") and T.Section.Gold
        or (state == "pool") and T.Section.Teal
        or T.Muted
    local sz = math.floor(SIZE[state] * mult + 0.5)
    p:SetSize(sz, sz)
    p.edge:SetVertexColor(T.Window[1], T.Window[2], T.Window[3], 0.95)
    p.dot:SetVertexColor(col[1], col[2], col[3], (state == "visited" or state == "next" or state == "pool") and 0.75 or 1)
    if state == "active" then
        p.halo:SetSize(sz * 1.9, sz * 1.9)
        p.halo:SetVertexColor(col[1], col[2], col[3], 0.30)
        p.halo:Show()
    else
        p.halo:Hide()
    end
    local n = ""
    if e.kind == "camp" and e.total > 1 and mult >= 1 then n = tostring(e.idx) end
    p.num:SetText(n)
    p.entry, p.state = e, state
end

-- ----------------------------------------------------------------------------
-- Route lines: a solid line in the accent with a dark outline, round at the turns
-- ----------------------------------------------------------------------------
local function NewPoly() return { lines = {}, joints = {}, n = 0, j = 0, prevN = 0, prevJ = 0 } end

local function PolyBegin(P) P.n, P.j = 0, 0 end

local function PolyEnd(P)
    for i = P.n + 1, P.prevN do P.lines[i]:Hide() end
    for i = P.j + 1, P.prevJ do P.joints[i]:Hide() end
    P.prevN, P.prevJ = P.n, P.j
end

local function PolyLine(P, parent, anchor, ax, ay, bx, by, thick, col, alpha, edge)
    if not parent.CreateLine then return end
    for pass = 1, 2 do
        P.n = P.n + 1
        local l = P.lines[P.n]
        if not l then
            l = parent:CreateLine(nil, "OVERLAY")
            l:SetTexture(WHITE)
            l:SetDrawLayer("OVERLAY", pass == 1 and 1 or 3)
            P.lines[P.n] = l
        end
        if l._ax ~= ax or l._ay ~= ay or l._bx ~= bx or l._by ~= by or l._anchor ~= anchor then
            l._ax, l._ay, l._bx, l._by, l._anchor = ax, ay, bx, by, anchor
            if l.ClearAllPoints then l:ClearAllPoints() end
            l:SetStartPoint(anchor, parent, ax, ay)
            l:SetEndPoint(anchor, parent, bx, by)
        end
        local t = (pass == 1) and (thick + 3) or thick
        if l._thick ~= t then
            l._thick = t
            l:SetThickness(t)
        end
        local r, g, b, a
        if pass == 1 then
            r, g, b, a = edge[1], edge[2], edge[3], 0.85
        else
            r, g, b, a = col[1], col[2], col[3], alpha
        end
        if l._r ~= r or l._g ~= g or l._b ~= b or l._a ~= a then
            l._r, l._g, l._b, l._a = r, g, b, a
            l:SetVertexColor(r, g, b, a)
        end
        l:Show()
    end
end

local function PolyJoint(P, parent, anchor, x, y, thick, col, alpha, edge)
    for pass = 1, 2 do
        P.j = P.j + 1
        local d = P.joints[P.j]
        if not d then
            d = parent:CreateTexture(nil, "OVERLAY")
            d:SetTexture(WHITE)
            d:SetDrawLayer("OVERLAY", pass == 1 and 2 or 4)
            Circle(d, parent)
            P.joints[P.j] = d
        end
        local sz = (pass == 1) and (thick + 3) or thick
        if d._sz ~= sz then
            d._sz = sz
            d:SetSize(sz, sz)
        end
        local r, g, b, a
        if pass == 1 then
            r, g, b, a = edge[1], edge[2], edge[3], 0.85
        else
            r, g, b, a = col[1], col[2], col[3], alpha
        end
        if d._r ~= r or d._g ~= g or d._b ~= b or d._a ~= a then
            d._r, d._g, d._b, d._a = r, g, b, a
            d:SetVertexColor(r, g, b, a)
        end
        d:ClearAllPoints()
        d:SetPoint("CENTER", parent, anchor, x, y)
        d:Show()
    end
end

-- Draw a dashed/dotted line segment (for flights, boats, zeppelins, trams, portals)
-- Carries `phase` (0 .. dashLen+gapLen) across consecutive curve segments for seamless dashes.
local function DrawDashedSegment(P, parent, anchor, ax, ay, bx, by, thick, col, alpha, edge, dashLen, gapLen, phase)
    local dx, dy = bx - ax, by - ay
    local dist = math.sqrt(dx * dx + dy * dy)
    local step = dashLen + gapLen
    phase = phase or 0
    if dist < 2 then return (phase + dist) % step end
    local scaled = false
    if dist / step > 40 then
        step = dist / 40
        dashLen = step * (dashLen / (dashLen + gapLen))
        phase = 0
        scaled = true
    end
    local ux, uy = dx / dist, dy / dist
    local pos
    if phase < dashLen then
        local dEnd = math.min(dist, dashLen - phase)
        if dEnd >= 1.5 then
            PolyLine(P, parent, anchor,
                ax, ay,
                ax + ux * dEnd, ay + uy * dEnd,
                thick, col, alpha, edge)
        end
        pos = step - phase
    else
        pos = step - phase
    end
    while pos < dist do
        local dEnd = math.min(dist, pos + dashLen)
        if dEnd - pos >= 1.5 then
            PolyLine(P, parent, anchor,
                ax + ux * pos, ay + uy * pos,
                ax + ux * dEnd, ay + uy * dEnd,
                thick, col, alpha, edge)
        end
        pos = pos + step
    end
    return scaled and 0 or ((phase + dist) % step)
end

-- draw pts = { {x, y, kind}, ... } of count nPts (offsets from anchor); clip(ax, ay, bx, by) may shorten or drop a segment
local function DrawRoute(P, parent, anchor, pts, nPts, theme, thick, clip)
    PolyBegin(P)
    local edge = theme.Window
    local travelCol = (theme.Section and theme.Section.Gold) or theme.Value or theme.Accent
    local dashLen = (thick >= 3) and 7 or 5
    local gapLen = (thick >= 3) and 6 or 5
    local dashPhase = 0
    for i = 2, nPts do
        local a, b = pts[i - 1], pts[i]
        local kind = b[3]
        if kind ~= "break" then
            local ax, ay, bx, by = a[1], a[2], b[1], b[2]
            if clip then ax, ay, bx, by = clip(ax, ay, bx, by) end
            if ax then
                if kind == "travel" then
                    if ax ~= a[1] or ay ~= a[2] then dashPhase = 0 end
                    dashPhase = DrawDashedSegment(P, parent, anchor, ax, ay, bx, by, math.max(2, thick), travelCol, 0.95, edge, dashLen, gapLen, dashPhase)
                else
                    dashPhase = 0
                    local now = (kind == "now")
                    local col = now and theme.Accent or theme.Muted
                    local alpha = now and 1 or 0.8
                    local t = now and thick or math.max(1, thick - 1)
                    PolyLine(P, parent, anchor, ax, ay, bx, by, t, col, alpha, edge)
                    if i < nPts and pts[i + 1][3] ~= "travel" and pts[i + 1][3] ~= "break" and bx == b[1] and by == b[2] then
                        local sdx, sdy = bx - ax, by - ay
                        if sdx * sdx + sdy * sdy >= 9 then
                            PolyJoint(P, parent, anchor, bx, by, t, col, alpha, edge)
                        end
                    end
                end
            else
                dashPhase = 0
            end
        else
            dashPhase = 0
        end
    end
    PolyEnd(P)
end

-- ----------------------------------------------------------------------------
-- Saved fishing pools: a faint layer under the step's pins, on every character
-- ----------------------------------------------------------------------------
local poolEntry = setmetatable({}, { __mode = "k" })

local function PoolEntry(pool, mapID)
    local e = poolEntry[pool]
    if not e then
        e = { kind = "pool", pool = pool }
        poolEntry[pool] = e
    end
    e.mapID = mapID or e.mapID
    return e
end

-- a pool the current step's route already pins
local function OnRoute(pool)
    for _, e in ipairs(Pins.entries) do
        if e.wp and e.wp.pool and e.cont == pool.cont and e.wx
            and math.abs(e.wx - pool.wx) < 8 and math.abs(e.wy - pool.wy) < 8 then
            return true
        end
    end
    return false
end

local function PoolsOn()
    return SLG_DB.showFishPools and SLG.FishPools ~= nil
end

-- ----------------------------------------------------------------------------
-- World map
-- ----------------------------------------------------------------------------
local function MapPosFor(e, mapID)
    if e.mapID == mapID then return e.x / 100, e.y / 100 end
    if e.vec and C_Map and C_Map.GetMapPosFromWorldPos then
        local ok, _, pos = pcall(C_Map.GetMapPosFromWorldPos, e.cont, e.vec, mapID)
        if ok and pos then return pos.x, pos.y end
    end
    return nil
end

-- The route in order, as world points { cont, wx, wy, kind }: you, then the walking route to the
-- arrow's target when there is one (straight to the breadcrumbs and target otherwise), then the next steps.
-- Reuses self._chain subtables and returns (chain, count) to avoid per-tick garbage.
local function PushChain(chain, n, cont, wx, wy, kind)
    n = n + 1
    local q = chain[n]
    if not q then
        q = { cont = cont, wx = wx, wy = wy, kind = kind }
        chain[n] = q
    else
        q.cont, q.wx, q.wy, q.kind = cont, wx, wy, kind
    end
    return n
end

function Pins:RouteChain(pCont, px, py)
    if not pCont then
        pCont, px, py = SLG.MapData:GetPlayerWorldPos()
    end
    local chain = self._chain
    local n = 0
    if pCont and px then n = PushChain(chain, n, pCont, px, py, "now") end
    local Nv = SLG.Nav
    local R = Nv and Nv.route
    local arrowWp = SLG.Arrow and SLG.Arrow.currentTarget
    if R and R.wp ~= arrowWp then R = nil end
    local passed = false   -- the walking route already covers everything up to its target
    local J = Nv and Nv.journey
    if J and J.wp ~= arrowWp then J = nil end

    local function PushJourneyStops()
        if not (J and J.stops) then return end
        local lastCont = n > 0 and chain[n].cont or pCont
        for _, s in ipairs(J.stops) do
            -- Ensure the departure anchor is on the chain (break cleanly across continent jumps)
            if n == 0 or chain[n].cont ~= s.ac or math.abs(chain[n].wx - s.ax) > 2 or math.abs(chain[n].wy - s.ay) > 2 then
                n = PushChain(chain, n, s.ac, s.ax, s.ay, (lastCont == s.ac) and "later" or "break")
            end
            if s.kind == "walk" then
                local leg = (s.ac == s.bc) and Nv and Nv:Leg(s.ac, s.ax, s.ay, s.bx, s.by)
                if leg then
                    for i = 2, #leg - 1 do
                        local lp = leg[i]
                        n = PushChain(chain, n, s.bc, lp[1], lp[2], "later")
                    end
                end
                n = PushChain(chain, n, s.bc, s.bx, s.by, "later")
            else
                -- Flight, Boat, Zeppelin, Tram, Airship, Portal -> gold dashed/dotted line!
                -- Use recorded curved waypoints for flights when available
                local curve = (s.kind == "Fly") and s.pts
                if curve and #curve >= 6 then
                    for i = 3, #curve - 2, 2 do
                        n = PushChain(chain, n, s.bc, curve[i], curve[i + 1], "travel")
                    end
                end
                n = PushChain(chain, n, s.bc, s.bx, s.by, "travel")
            end
            lastCont = s.bc
        end
    end

    local onTaxi = (UnitOnTaxi and UnitOnTaxi("player")) and true or false
    if onTaxi then
        -- Airborne on a flight path: never draw a backwards blue walk line to the departure FP!
        -- Show only the dashed gold flight path + post-flight grey walk legs cleanly.
        if J and J.stops and #J.stops > 0 then
            n = 0
            local lastCont = nil
            for _, s in ipairs(J.stops) do
                if n == 0 or chain[n].cont ~= s.ac or math.abs(chain[n].wx - s.ax) > 2 or math.abs(chain[n].wy - s.ay) > 2 then
                    n = PushChain(chain, n, s.ac, s.ax, s.ay, "break")
                end
                if s.kind == "walk" then
                    local leg = (s.ac == s.bc) and Nv and Nv:Leg(s.ac, s.ax, s.ay, s.bx, s.by)
                    if leg then
                        for i = 2, #leg - 1 do
                            local lp = leg[i]
                            n = PushChain(chain, n, s.bc, lp[1], lp[2], "later")
                        end
                    end
                    n = PushChain(chain, n, s.bc, s.bx, s.by, "later")
                else
                    local curve = (s.kind == "Fly") and s.pts
                    if curve and #curve >= 6 then
                        for i = 3, #curve - 2, 2 do
                            n = PushChain(chain, n, s.bc, curve[i], curve[i + 1], "travel")
                        end
                    end
                    n = PushChain(chain, n, s.bc, s.bx, s.by, "travel")
                end
                lastCont = s.bc
            end
            return chain, n
        end
        -- Manual flight without a planned journey: dashed gold line from gryphon to target
        for _, e in ipairs(self.entries) do
            if e.kind == "camp" and StateOf(e) == "active" and e.wx and e.cont == pCont then
                n = PushChain(chain, n, e.cont, e.wx, e.wy, "travel")
                break
            end
        end
        return chain, n
    end

    local arrowWp = SLG.Arrow and SLG.Arrow.currentTarget
    if arrowWp and arrowWp.isCorpse then
        if R then
            local rpts = R.pts
            for i = R.idx, #rpts do
                local rp = rpts[i]
                n = PushChain(chain, n, R.cont, rp[1], rp[2], "now")
            end
        else
            local cCont, cx, cy = SLG.MapData:GetWaypointWorldPos(arrowWp.zone, arrowWp.x, arrowWp.y)
            if cCont and cx and cCont == pCont then
                n = PushChain(chain, n, cCont, cx, cy, "now")
            end
        end
        return chain, n
    end

    if R then
        local rpts = R.pts
        for i = R.idx, #rpts do
            local rp = rpts[i]
            n = PushChain(chain, n, R.cont, rp[1], rp[2], "now")
        end
        if J then
            PushJourneyStops()
            return chain, n
        end
    elseif J then
        -- while the short walk to the flight master / dock is still computing, point there + draw dashed travel legs!
        local first = J.first
        if first and first.cont == pCont then
            n = PushChain(chain, n, first.cont, first.x, first.y, "now")
        end
        PushJourneyStops()
        return chain, n
    end
    local target
    for _, e in ipairs(self.entries) do
        local st = StateOf(e)
        if e.kind == "path" and st then
            if R and not passed then
                if e.wp == R.wp then passed = true end
            elseif e.wx then
                n = PushChain(chain, n, e.cont, e.wx, e.wy, "now")
            end
        elseif e.kind == "camp" and st == "active" then
            target = e
        end
    end
    if target and target.wx and not (R and R.wp == target.wp) then
        n = PushChain(chain, n, target.cont, target.wx, target.wy, "now")
    end
    -- the next steps, along their walking routes once those are worked out (straight until then)
    local prevCont, prevX, prevY
    if target and target.wx then
        prevCont, prevX, prevY = target.cont, target.wx, target.wy
    elseif R then
        local lastP = R.pts[#R.pts]
        prevCont, prevX, prevY = R.cont, lastP[1], lastP[2]
    end
    -- the next steps, along their walking routes once those are worked out (only within local walking range so
    -- cross-continent jumps like Wetlands -> Booty Bay don't draw a giant straight laser beam across 6 zones)
    local NEXT_MAX_YD_SQ = 1500 * 1500
    for _, e in ipairs(self.entries) do
        if e.kind == "next" and e.wx then
            if prevCont and prevCont == e.cont then
                local dx, dy = e.wx - prevX, e.wy - prevY
                if dx * dx + dy * dy <= NEXT_MAX_YD_SQ then
                    local leg = Nv and Nv:Leg(e.cont, prevX, prevY, e.wx, e.wy)
                    if leg then
                        for i = 2, #leg - 1 do
                            local lp = leg[i]
                            n = PushChain(chain, n, e.cont, lp[1], lp[2], "later")
                        end
                    end
                    n = PushChain(chain, n, e.cont, e.wx, e.wy, "later")
                else
                    n = PushChain(chain, n, e.cont, e.wx, e.wy, "break")
                end
            else
                n = PushChain(chain, n, e.cont, e.wx, e.wy, "break")
            end
            prevCont, prevX, prevY = e.cont, e.wx, e.wy
        end
    end
    return chain, n
end

local function WorldToMap(cont, wx, wy, mapID)
    if not (C_Map and C_Map.GetMapPosFromWorldPos) then return nil end
    local v = scratchVec
    if v and v.SetXY then
        v:SetXY(wx, wy)
    elseif CreateVector2D then
        v = CreateVector2D(wx, wy)
        scratchVec = v
    else
        return nil
    end
    local ok, _, pos = pcall(C_Map.GetMapPosFromWorldPos, cont, v, mapID)
    if ok and pos then return pos.x, pos.y end
end

local function PushPt(pts, n, x, y, kind)
    n = n + 1
    local q = pts[n]
    if not q then
        q = { x, y, kind }
        pts[n] = q
    else
        q[1], q[2], q[3] = x, y, kind
    end
    return n
end

-- Dotted route: you -> breadcrumbs still ahead -> the arrow's target -> next step -> step after.
-- The line keeps the same thickness on screen at every zoom.

function Pins:LayoutRoute(mapID, canvas, cs, w, h, level, pCont, px, py)
    local rf = self.routeFrame
    if not rf then
        rf = CreateFrame("Frame", nil, canvas)
        self.routeFrame = rf
    end
    local used = 0
    if SLG_DB.showRoute and mapID then
        rf:SetScale(1 / cs)
        rf:ClearAllPoints()
        rf:SetPoint("TOPLEFT", canvas, "TOPLEFT", 0, 0)
        rf:SetSize(w * cs, h * cs)
        rf:SetFrameLevel(level)
        rf:Show()

        -- the points, in route order, as offsets in the route frame (y runs down from TOPLEFT).
        -- Thin dense sub-pixel corners (< 4 px apart on screen) so WoW's Line renderer never drops
        -- microscopic slivers into visible gaps on long multi-zone routes.
        local pts = self._wPts
        local nPts = 0
        local W, H = w * cs, h * cs
        local chain, cn = self:RouteChain(pCont, px, py)
        local skipped = false
        for i = 1, cn do
            local q = chain[i]
            local mx, my = WorldToMap(q.cont, q.wx, q.wy, mapID)
            if mx then
                local sx, sy = mx * W, -my * H
                local kind = skipped and "break" or q.kind
                local keep = true
                if nPts > 0 and i < cn and kind ~= "break" then
                    local prev = pts[nPts]
                    local nextQ = chain[i + 1]
                    if prev[3] == kind and nextQ and nextQ.kind == kind then
                        local dx, dy = sx - prev[1], sy - prev[2]
                        if dx * dx + dy * dy < 16 then
                            keep = false
                        end
                    end
                end
                if keep then
                    nPts = PushPt(pts, nPts, sx, sy, kind)
                end
                skipped = false
            else
                skipped = true
            end
        end

        self.routePoly = self.routePoly or NewPoly()
        DrawRoute(self.routePoly, rf, "TOPLEFT", pts, nPts, self.theme, 3)
        used = nPts
    end
    if used < 2 then
        if self.routePoly then PolyBegin(self.routePoly); PolyEnd(self.routePoly) end
        rf:Hide()
    end
end

function Pins:LayoutWorld(force)
    local wm = _G.WorldMapFrame
    if not (wm and wm:IsShown() and self.canvas) then return end
    local canvas = self.canvas
    local cs = canvas:GetScale() or 1
    if cs <= 0 then cs = 1 end
    local w, h = canvas:GetWidth(), canvas:GetHeight()
    local mapID = wm.GetMapID and wm:GetMapID()
    local pCont, px, py = SLG.MapData:GetPlayerWorldPos()
    local navRev = SLG.Nav and SLG.Nav._rev or 0
    local arrowWp = SLG.Arrow and SLG.Arrow.currentTarget
    local showPins = SLG_DB.showMapPins and true or false
    local showRoute = SLG_DB.showRoute and true or false

    -- Skip redundant 10 Hz world map redraws when view, route, and player position are unchanged
    local lw = self._lastWorld
    if not force and lw
        and lw.mapID == mapID and lw.cs == cs and lw.w == w and lw.h == h
        and lw.rev == self._rev and lw.navRev == navRev and lw.wp == arrowWp
        and lw.showPins == showPins and lw.showRoute == showRoute
        and lw.pCont == pCont
        and ((not px and not lw.px) or (px and lw.px and math.abs(px - lw.px) < 0.5 and math.abs(py - lw.py) < 0.5))
    then
        return
    end
    if not lw then lw = {}; self._lastWorld = lw end
    lw.mapID, lw.cs, lw.w, lw.h = mapID, cs, w, h
    lw.rev, lw.navRev, lw.wp = self._rev, navRev, arrowWp
    lw.showPins, lw.showRoute = showPins, showRoute
    lw.pCont, lw.px, lw.py = pCont, px, py

    if w and w > 0 then
        self:LayoutRoute(showPins and mapID, canvas, cs, w, h, canvas:GetFrameLevel() + 2400, pCont, px, py)
    end
    local usedPools = 0
    if showPins and PoolsOn() and mapID and w and w > 0 then
        local pools = SLG.FishPools:MapPools(mapID)
        local base = canvas:GetFrameLevel() + 2450
        for _, pool in ipairs(pools or {}) do
            if not OnRoute(pool) then
                usedPools = usedPools + 1
                local p = GetPin(self.worldPools, usedPools, canvas)
                Style(p, PoolEntry(pool, mapID), "pool", 1)
                p:SetScale(1 / cs)
                p:ClearAllPoints()
                p:SetPoint("CENTER", canvas, "TOPLEFT", pool.x / 100 * w * cs, -pool.y / 100 * h * cs)
                p:SetFrameLevel(base + (usedPools % 40))
                p:Show()
            end
        end
    end
    HideFrom(self.worldPools, usedPools + 1)

    local used = 0
    if showPins then
        local base = canvas:GetFrameLevel() + 2500
        if mapID and w and w > 0 then
            -- draw the faint ones first so the arrow's target sits on top
            for pass = 1, 2 do
                for _, e in ipairs(self.entries) do
                    local state = StateOf(e)
                    if state and ((pass == 2) == (state == "active")) then
                        local mx, my = MapPosFor(e, mapID)
                        if mx and mx >= 0 and mx <= 1 and my >= 0 and my <= 1 then
                            used = used + 1
                            local p = GetPin(self.world, used, canvas)
                            Style(p, e, state, 1)
                            p:SetScale(1 / cs)
                            p:ClearAllPoints()
                            p:SetPoint("CENTER", canvas, "TOPLEFT", mx * w * cs, -my * h * cs)
                            p:SetFrameLevel(base + used)
                            p:Show()
                        end
                    end
                end
            end
        end
    end
    HideFrom(self.world, used + 1)
end

-- ----------------------------------------------------------------------------
-- Minimap
-- ----------------------------------------------------------------------------
local function MinimapRotates()
    local v = (C_CVar and C_CVar.GetCVar and C_CVar.GetCVar("rotateMinimap")) or (GetCVar and GetCVar("rotateMinimap"))
    return v == "1"
end

-- where a world point sits on the minimap, in pixels from its centre (rotation matrix: zero per-point trig!)
local function MinimapOffsetXY(wx, wy, px, py, scale, sinF, cosF)
    -- world coords: +x north, +y west
    local north, west = wx - px, wy - py
    return (-west * cosF + north * sinF) * scale, (north * cosF + west * sinF) * scale
end

local function Inside(sx, sy, radius, square)
    if square then return math.abs(sx) <= radius and math.abs(sy) <= radius end
    return (sx * sx + sy * sy) <= radius * radius
end

-- Exact minimap radius in yards: prefers C_Minimap.GetViewRadius() (modern/Forever engine,
-- always exact in Ironforge, Undercity, caves, and every zoom level), with CVar + indoor-city fallback.
local INDOOR_CITY_MAPS = { [1455] = true, [1458] = true } -- Ironforge, Undercity
local function GetMinimapViewRadius(mm, zoom, pMapID)
    if C_Minimap and C_Minimap.GetViewRadius then
        local ok, r = pcall(C_Minimap.GetViewRadius)
        if ok and type(r) == "number" and r > 5 and r < 2000 then
            return r
        end
    end
    local indoors = (IsIndoors and IsIndoors()) and true or false
    if not indoors and pMapID and INDOOR_CITY_MAPS[pMapID] then
        indoors = true
    end
    if not indoors and GetCVar then
        local outZ = tonumber(GetCVar("minimapZoom"))
        local inZ = tonumber(GetCVar("minimapInsideZoom"))
        if inZ and outZ and inZ ~= outZ then
            indoors = (zoom == inZ)
        end
    end
    local tbl = indoors and MINIMAP_YARDS.indoor or MINIMAP_YARDS.outdoor
    return (tbl[zoom] or tbl[0]) / 2
end

local function ToEdge(sx, sy, radius, square)
    local m = square and math.max(math.abs(sx), math.abs(sy)) or math.sqrt(sx * sx + sy * sy)
    if m <= 0 then return 0, 0 end
    local inset = math.max(8, radius - 8)
    return sx / m * inset, sy / m * inset
end

-- the part of segment a-b inside the minimap (circle or square of half-size R), or nil (zero allocations!)
local function ClipEdge(p, q, t0, t1)
    if p == 0 then
        if q < 0 then return nil end
        return t0, t1
    end
    local t = q / p
    if p < 0 then
        if t > t1 then return nil end
        if t > t0 then t0 = t end
    else
        if t < t0 then return nil end
        if t < t1 then t1 = t end
    end
    return t0, t1
end

local function ClipSegment(ax, ay, bx, by, R, square)
    local dx, dy = bx - ax, by - ay
    local t0, t1 = 0, 1
    if square then
        t0, t1 = ClipEdge(-dx, ax + R, t0, t1); if not t0 then return nil end
        t0, t1 = ClipEdge( dx, R - ax, t0, t1); if not t0 then return nil end
        t0, t1 = ClipEdge(-dy, ay + R, t0, t1); if not t0 then return nil end
        t0, t1 = ClipEdge( dy, R - ay, t0, t1); if not t0 then return nil end
        if t0 >= t1 then return nil end
    else
        local A = dx * dx + dy * dy
        if A == 0 then return nil end
        local B = 2 * (ax * dx + ay * dy)
        local C = ax * ax + ay * ay - R * R
        local disc = B * B - 4 * A * C
        if disc <= 0 then return nil end
        local sq = math.sqrt(disc)
        local e0, e1 = (-B - sq) / (2 * A), (-B + sq) / (2 * A)
        t0, t1 = math.max(0, e0), math.min(1, e1)
        if t0 >= t1 then return nil end
    end
    return ax + dx * t0, ay + dy * t0, ax + dx * t1, ay + dy * t1
end

local clipLim, clipSquare = 60, false
local function MiniClip(ax, ay, bx, by)
    return ClipSegment(ax, ay, bx, by, clipLim, clipSquare)
end

function Pins:LayoutMinimap(force)
    local mm = _G.Minimap
    if not (mm and mm:IsVisible()) then return end

    local showPins = SLG_DB.showMinimapPins and true or false
    local showRoute = SLG_DB.showRoute and true or false
    local hasEntries = #self.entries > 0
    local poolsOn = showPins and PoolsOn() or false
    local pCont, px, py, pMapID
    if (hasEntries or poolsOn) and (showPins or showRoute) then
        pCont, px, py, pMapID = SLG.MapData:GetPlayerWorldPos()
    end
    local zoom = mm:GetZoom() or 0
    local viewRadius = GetMinimapViewRadius(mm, zoom, pMapID)
    local radius = mm:GetWidth() / 2
    local facing = (MinimapRotates() and GetPlayerFacing and GetPlayerFacing()) or 0
    local square = GetMinimapShape and GetMinimapShape() == "SQUARE" or false
    local navRev = SLG.Nav and SLG.Nav._rev or 0
    local arrowWp = SLG.Arrow and SLG.Arrow.currentTarget

    -- Dirty-check: skip minimap line & pin redraws completely when standing still!
    local lm = self._lastMini
    if not force and lm
        and lm.hasEntries == hasEntries and lm.poolsOn == poolsOn and lm.showPins == showPins and lm.showRoute == showRoute
        and lm.rev == self._rev and lm.navRev == navRev and lm.wp == arrowWp
        and lm.pCont == pCont and lm.zoom == zoom and lm.viewRadius == viewRadius
        and lm.radius == radius and lm.square == square
        and math.abs(facing - (lm.facing or 0)) < 0.002
        and ((not px and not lm.px) or (px and lm.px and math.abs(px - lm.px) < 0.05 and math.abs(py - lm.py) < 0.05))
    then
        return
    end
    if not lm then lm = {}; self._lastMini = lm end
    lm.hasEntries, lm.poolsOn, lm.showPins, lm.showRoute = hasEntries, poolsOn, showPins, showRoute
    lm.rev, lm.navRev, lm.wp = self._rev, navRev, arrowWp
    lm.pCont, lm.px, lm.py = pCont, px, py
    lm.zoom, lm.viewRadius, lm.radius, lm.square, lm.facing = zoom, viewRadius, radius, square, facing

    local used, routeDrawn, usedPools = 0, false, 0
    if poolsOn and pCont and px then
        local pools = SLG.FishPools:ContinentPools(pCont)
        if pools then
            local scale = radius / viewRadius
            local sinF, cosF = math.sin(facing), math.cos(facing)
            local reach = viewRadius * 1.5
            local reach2 = reach * reach
            for _, pool in ipairs(pools) do
                local dx, dy = pool.wx - px, pool.wy - py
                if dx * dx + dy * dy <= reach2 and not OnRoute(pool) then
                    local sx, sy = MinimapOffsetXY(pool.wx, pool.wy, px, py, scale, sinF, cosF)
                    if Inside(sx, sy, radius, square) then
                        usedPools = usedPools + 1
                        local p = GetPin(self.miniPools, usedPools, mm)
                        Style(p, PoolEntry(pool), "pool", 0.75)
                        p:ClearAllPoints()
                        p:SetPoint("CENTER", mm, "CENTER", sx, sy)
                        p:SetFrameLevel(mm:GetFrameLevel() + 5)
                        p:Show()
                    end
                end
            end
        end
    end
    HideFrom(self.miniPools, usedPools + 1)

    if hasEntries and (showPins or showRoute) and pCont and px then
        local scale = radius / viewRadius
        local sinF, cosF = math.sin(facing), math.cos(facing)
        local base = mm:GetFrameLevel() + 10

        -- route: you (the centre) -> breadcrumbs ahead -> the arrow's target -> the next steps
        if showRoute then
            local pts = self._mPts
            local nPts = 0
            local chain, cn = self:RouteChain(pCont, px, py)
            local skipped = false
            for i = 1, cn do
                local q = chain[i]
                if q.cont == pCont then
                    local sx, sy = MinimapOffsetXY(q.wx, q.wy, px, py, scale, sinF, cosF)
                    nPts = PushPt(pts, nPts, sx, sy, skipped and "break" or q.kind)
                    skipped = false
                else
                    skipped = true
                end
            end
            -- minimap y runs up: the offsets are already in that sense
            clipLim, clipSquare = radius - 2, square
            self.miniPoly = self.miniPoly or NewPoly()
            DrawRoute(self.miniPoly, mm, "CENTER", pts, nPts, self.theme, 2, MiniClip)
            routeDrawn = true
        end

        if showPins then
            for pass = 1, 2 do
                for _, e in ipairs(self.entries) do
                    local state = StateOf(e)
                    if state and e.cont == pCont and e.wx and ((pass == 2) == (state == "active")) then
                        local sx, sy = MinimapOffsetXY(e.wx, e.wy, px, py, scale, sinF, cosF)
                        local inside = Inside(sx, sy, radius, square)
                        -- off the minimap only the arrow's target stays, pinned to the edge
                        if not inside and state == "active" then
                            sx, sy = ToEdge(sx, sy, radius, square)
                            inside = true
                        end
                        if inside then
                            used = used + 1
                            local p = GetPin(self.mini, used, mm)
                            Style(p, e, state, 0.75)
                            p:ClearAllPoints()
                            p:SetPoint("CENTER", mm, "CENTER", sx, sy)
                            p:SetFrameLevel(base + used)
                            p:Show()
                        end
                    end
                end
            end
        end
    end
    HideFrom(self.mini, used + 1)
    if not routeDrawn and self.miniPoly then PolyBegin(self.miniPoly); PolyEnd(self.miniPoly) end
end

-- ----------------------------------------------------------------------------
-- The game's own waypoint marker (in the world, with the distance) on the
-- arrow's target. It only replaces a waypoint this addon set: one the player or
-- another addon placed is left alone. The map has to be shut to set it.
-- ----------------------------------------------------------------------------
local SAME = 0.002

local function GetGameWaypoint()
    if not (C_Map and C_Map.GetUserWaypoint) then return nil end
    local ok, p = pcall(C_Map.GetUserWaypoint)
    if ok and type(p) == "table" and p.uiMapID and p.position then
        return p.uiMapID, p.position.x, p.position.y
    end
end

local function IsOurs(map, x, y)
    local o = SLG_CharDB and SLG_CharDB.gameWp
    return o and o.map == map and math.abs(o.x - x) < SAME and math.abs(o.y - y) < SAME
end

function Pins:ApplyGameWaypoint(force)
    local wp = self.wantWp
    if not (C_Map and C_Map.SetUserWaypoint and C_Map.ClearUserWaypoint and _G.UiMapPoint) then return end
    local mapOpen = _G.WorldMapFrame and _G.WorldMapFrame:IsShown()

    local m, x, y = GetGameWaypoint()
    if not force and m and not IsOurs(m, x, y) then return end   -- someone else's waypoint

    local map = wp and not wp.isCorpse and SLG_DB.useGameMarker and SLG.MapData:GetMapID(wp.zone)
    if not map then
        if m then pcall(C_Map.ClearUserWaypoint) end
        SLG_CharDB.gameWp = nil
        self.wpPending = nil
        return
    end
    local tx, ty = wp.x / 100, wp.y / 100
    if m and m == map and math.abs(x - tx) < SAME and math.abs(y - ty) < SAME then
        SLG_CharDB.gameWp = { map = m, x = x, y = y }
        self.wpPending = nil
        return
    end
    if C_Map.CanSetUserWaypointOnMap and not C_Map.CanSetUserWaypointOnMap(map) then
        if mapOpen then self.wpPending = true end
        return
    end
    local ok = pcall(C_Map.SetUserWaypoint, UiMapPoint.CreateFromCoordinates(map, tx, ty))
    local rm, rx, ry = GetGameWaypoint()
    local moved = ok and rm == map and rx and ry and math.abs(rx - tx) < 0.01 and math.abs(ry - ty) < 0.01
    if moved then
        -- read it back: the client may round what it stores
        SLG_CharDB.gameWp = { map = rm, x = rx, y = ry }
        self.wpPending = nil
        self.wpPendingForce = nil
        if C_SuperTrack and C_SuperTrack.SetSuperTrackedUserWaypoint then
            pcall(C_SuperTrack.SetSuperTrackedUserWaypoint, true)
        end
    elseif ok and not mapOpen then
        SLG_CharDB.gameWp = { map = rm or map, x = rx or tx, y = ry or ty }
        self.wpPending = nil
        self.wpPendingForce = nil
        if C_SuperTrack and C_SuperTrack.SetSuperTrackedUserWaypoint then
            pcall(C_SuperTrack.SetSuperTrackedUserWaypoint, true)
        end
    elseif mapOpen then
        -- If the client refuses waypoint changes while the World Map is open, retry on map close
        self.wpPending = true
        self.wpPendingForce = self.wpPendingForce or force
    end
end

function Pins:SetGameWaypoint(wp, force)
    if not force and self.wantWp == wp and not self.wpPending then return end
    self.wantWp = wp
    if self.theme then self:ApplyGameWaypoint(force) end
end

-- At a building the marker goes to the next corner of the way in (the door, then the hallway), not straight
-- through the wall to the target.
function Pins:MarkCorner(wp, R, corner)
    local mark = wp
    if R and corner and corner[3] and R.idx < #R.pts then   -- R is nil while a flight or boat comes first
        mark = corner.mark
        if mark == nil then
            local c0, X0, Y0 = SLG.MapData:GetWaypointWorldPos(wp.zone, 0, 0)
            local c1, X1, Y1 = SLG.MapData:GetWaypointWorldPos(wp.zone, 100, 100)
            mark = false
            if c0 == R.cont and c1 == R.cont and X0 ~= X1 and Y0 ~= Y1 then
                mark = { zone = wp.zone, x = (corner[2] - Y0) / (Y1 - Y0) * 100, y = (corner[1] - X0) / (X1 - X0) * 100 }
            end
            corner.mark = mark
        end
        mark = mark or wp
    end
    if mark == self.cornerMark then return end
    -- the arrow sets the marker itself for a new target: only step in for a corner, or to go back from one
    self.cornerMark = mark
    if mark ~= wp or self.cornerOn then self:SetGameWaypoint(mark) end
    self.cornerOn = mark ~= wp
end

function Pins:Layout()
    if not self.theme then return end   -- before Init (the first chapter loads earlier)
    self:LayoutWorld()
    self:LayoutMinimap()
end

-- ----------------------------------------------------------------------------
-- Tooltip
-- ----------------------------------------------------------------------------
function Pins:ShowTooltip(p)
    local e = p.entry
    if not e then return end
    local T = self.theme
    GameTooltip:SetOwner(p, "ANCHOR_RIGHT")
    if e.kind == "pool" then
        local pool = e.pool
        GameTooltip:AddLine(SLG.FishPools:PoolLabel(pool), T.Section.Teal[1], T.Section.Teal[2], T.Section.Teal[3])
        GameTooltip:AddLine(string.format("Saved fishing pool · fished %d time%s", pool.n or 1, (pool.n or 1) == 1 and "" or "s"),
            T.Text[1], T.Text[2], T.Text[3])
        GameTooltip:Show()
        return
    end
    GameTooltip:AddLine(e.label or "", T.Accent[1], T.Accent[2], T.Accent[3], true)
    local what
    if e.kind == "camp" then
        what = (e.total > 1) and string.format((e.wp and e.wp.pool) and "Pool %d of %d" or "Camp %d of %d", e.idx, e.total) or "Current step"
        if p.state == "visited" then what = what .. " (visited)" end
        if p.state == "active" then what = what .. " (arrow)" end
    elseif e.kind == "path" then
        what = string.format("On the way %d of %d", e.idx, e.total)
    elseif e.kind == "sticky" then
        what = "Along the way"
    else
        what = (e.ahead == 1) and "Next step" or "Step after next"
    end
    GameTooltip:AddLine(what, T.Text[1], T.Text[2], T.Text[3])
    GameTooltip:AddLine(string.format("%s %.1f, %.1f", e.zone, e.x, e.y), T.Muted[1], T.Muted[2], T.Muted[3])
    GameTooltip:Show()
end

-- ----------------------------------------------------------------------------
-- Init
-- ----------------------------------------------------------------------------
function Pins:Init()
    self.theme = SLG.GetTheme and SLG.GetTheme()
    if not self.theme then return end

    local wm = _G.WorldMapFrame
    if wm then
        self.canvas = (wm.GetCanvas and wm:GetCanvas()) or (wm.ScrollContainer and wm.ScrollContainer.Child)
        if self.canvas then
            -- parented to the map, so it only ticks while the map is open (zoom and pan move the pins)
            local t = CreateFrame("Frame", nil, wm)
            local acc = 0
            t:SetScript("OnUpdate", function(_, dt)
                acc = acc + dt
                if acc >= 0.1 then acc = 0; self:LayoutWorld() end
            end)
            wm:HookScript("OnShow", function() self:LayoutWorld(true) end)
            -- a waypoint can't be set while the map is open: set it once it shuts
            wm:HookScript("OnHide", function()
                if self.wpPending and C_Timer then
                    local f = self.wpPendingForce
                    C_Timer.After(0, function() self:ApplyGameWaypoint(f) end)
                end
            end)
        end
    end

    local mm = _G.Minimap
    if mm then
        local t = CreateFrame("Frame", nil, mm)
        local acc = 0
        t:SetScript("OnUpdate", function(_, dt)
            acc = acc + dt
            -- 20 a second: smooth enough on the minimap, and while running it redraws every tick
            if acc >= 0.05 then acc = 0; self:LayoutMinimap() end
        end)
    end

    self:Rebuild()
    self.wantWp = SLG.Arrow and SLG.Arrow.currentTarget
    self:ApplyGameWaypoint()
end

function Pins:RefreshVisibility()
    self._rev = (self._rev or 0) + 1
    self:Layout()
    self:ApplyGameWaypoint()
end
