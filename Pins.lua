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
local SIZE = { active = 18, camp = 14, visited = 11, path = 10, sticky = 12, next = 12 }

Pins.entries = {}
Pins.world = {}
Pins.mini = {}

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
    if not step then self:Layout(); return end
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
        AddEntry(list, wps[i], "camp", { gid = gid, stepIdx = sIdx, idx = i, total = count, label = label })
    end

    -- objectives with a spot of their own (act.at or ObjectiveSpots), while still open
    for _, act in ipairs(step.actions or {}) do
        local spot = SLG.SpotFor and SLG.SpotFor(act)
        if spot and E.EvalAction and not E:EvalAction(act, sIdx) then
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
        if not st.stickyUntil then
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
        or T.Muted
    local sz = math.floor(SIZE[state] * mult + 0.5)
    p:SetSize(sz, sz)
    p.edge:SetVertexColor(T.Window[1], T.Window[2], T.Window[3], 0.95)
    p.dot:SetVertexColor(col[1], col[2], col[3], (state == "visited" or state == "next") and 0.75 or 1)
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
local function NewPoly() return { lines = {}, joints = {}, n = 0, j = 0 } end

local function PolyBegin(P) P.n, P.j = 0, 0 end

local function PolyEnd(P)
    for i = P.n + 1, #P.lines do P.lines[i]:Hide() end
    for i = P.j + 1, #P.joints do P.joints[i]:Hide() end
end

local function PolyLine(P, parent, anchor, ax, ay, bx, by, thick, col, alpha, edge)
    if not parent.CreateLine then return end
    for pass = 1, 2 do
        P.n = P.n + 1
        local l = P.lines[P.n]
        if not l then
            l = parent:CreateLine(nil, "OVERLAY")
            l:SetTexture(WHITE)
            P.lines[P.n] = l
        end
        l:SetDrawLayer("OVERLAY", pass == 1 and 1 or 3)
        l:SetStartPoint(anchor, parent, ax, ay)
        l:SetEndPoint(anchor, parent, bx, by)
        if pass == 1 then
            l:SetThickness(thick + 3)
            l:SetVertexColor(edge[1], edge[2], edge[3], 0.85)
        else
            l:SetThickness(thick)
            l:SetVertexColor(col[1], col[2], col[3], alpha)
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
            Circle(d, parent)
            P.joints[P.j] = d
        end
        d:SetDrawLayer("OVERLAY", pass == 1 and 2 or 4)
        local sz = (pass == 1) and (thick + 3) or thick
        d:SetSize(sz, sz)
        if pass == 1 then
            d:SetVertexColor(edge[1], edge[2], edge[3], 0.85)
        else
            d:SetVertexColor(col[1], col[2], col[3], alpha)
        end
        d:ClearAllPoints()
        d:SetPoint("CENTER", parent, anchor, x, y)
        d:Show()
    end
end

-- draw pts = { {x, y, kind}, ... } (offsets from anchor); clip(ax, ay, bx, by) may shorten or drop a segment
local function DrawRoute(P, parent, anchor, pts, theme, thick, clip)
    PolyBegin(P)
    local edge = theme.Window
    for i = 2, #pts do
        local a, b = pts[i - 1], pts[i]
        local now = b[3] == "now"
        local col = now and theme.Accent or theme.Muted
        local alpha = now and 1 or 0.8
        local t = now and thick or math.max(1, thick - 1)
        local ax, ay, bx, by = a[1], a[2], b[1], b[2]
        if clip then ax, ay, bx, by = clip(ax, ay, bx, by) end
        if ax then
            PolyLine(P, parent, anchor, ax, ay, bx, by, t, col, alpha, edge)
            if i < #pts and bx == b[1] and by == b[2] then
                PolyJoint(P, parent, anchor, bx, by, t, col, alpha, edge)
            end
        end
    end
    PolyEnd(P)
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
function Pins:RouteChain()
    local pCont, px, py = SLG.MapData:GetPlayerWorldPos()
    local chain = {}
    if pCont and px then chain[1] = { cont = pCont, wx = px, wy = py, kind = "now" } end
    local Nv = SLG.Nav
    local R = Nv and Nv.route
    local arrowWp = SLG.Arrow and SLG.Arrow.currentTarget
    if R and R.wp ~= arrowWp then R = nil end
    local passed = false   -- the walking route already covers everything up to its target
    if R then
        for i = R.idx, #R.pts do
            chain[#chain + 1] = { cont = R.cont, wx = R.pts[i][1], wy = R.pts[i][2], kind = "now" }
        end
        -- the route only reaches the flight master / dock: no straight line on from there across the sea
        local J = Nv.journey
        if J and J.wp == R.wp then return chain end
    end
    local target
    for _, e in ipairs(self.entries) do
        local st = StateOf(e)
        if e.kind == "path" and st then
            if R and not passed then
                if e.wp == R.wp then passed = true end
            elseif e.wx then
                chain[#chain + 1] = { cont = e.cont, wx = e.wx, wy = e.wy, kind = "now" }
            end
        elseif e.kind == "camp" and st == "active" then
            target = e
        end
    end
    if target and target.wx and not (R and R.wp == target.wp) then
        chain[#chain + 1] = { cont = target.cont, wx = target.wx, wy = target.wy, kind = "now" }
    end
    -- the next steps, along their walking routes once those are worked out (straight until then)
    local prev = (target and target.wx) and target or (R and { cont = R.cont, wx = R.pts[#R.pts][1], wy = R.pts[#R.pts][2] })
    for _, e in ipairs(self.entries) do
        if e.kind == "next" and e.wx then
            local leg = prev and prev.cont == e.cont and Nv and Nv:Leg(e.cont, prev.wx, prev.wy, e.wx, e.wy)
            if leg then
                for i = 2, #leg - 1 do
                    chain[#chain + 1] = { cont = e.cont, wx = leg[i][1], wy = leg[i][2], kind = "later" }
                end
            end
            chain[#chain + 1] = { cont = e.cont, wx = e.wx, wy = e.wy, kind = "later" }
            prev = e
        end
    end
    return chain
end

local function WorldToMap(cont, wx, wy, mapID)
    if not (C_Map and C_Map.GetMapPosFromWorldPos and CreateVector2D) then return nil end
    local ok, _, pos = pcall(C_Map.GetMapPosFromWorldPos, cont, CreateVector2D(wx, wy), mapID)
    if ok and pos then return pos.x, pos.y end
end

-- Dotted route: you -> breadcrumbs still ahead -> the arrow's target -> next step -> step after.
-- The line keeps the same thickness on screen at every zoom.

function Pins:LayoutRoute(mapID, canvas, cs, w, h, level)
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

        -- the points, in route order, as offsets in the route frame
        local pts = {}
        local W, H = w * cs, h * cs
        for _, q in ipairs(self:RouteChain()) do
            local mx, my = WorldToMap(q.cont, q.wx, q.wy, mapID)
            if mx then table.insert(pts, { mx * W, my * H, q.kind }) end
        end

        -- route frame offsets run down from the top-left corner
        for _, q in ipairs(pts) do q[2] = -q[2] end
        self.routePoly = self.routePoly or NewPoly()
        DrawRoute(self.routePoly, rf, "TOPLEFT", pts, self.theme, 3)
        used = #pts
    end
    if used < 2 then
        if self.routePoly then PolyBegin(self.routePoly); PolyEnd(self.routePoly) end
        rf:Hide()
    end
end

function Pins:LayoutWorld()
    local wm = _G.WorldMapFrame
    if not (wm and wm:IsShown() and self.canvas) then return end
    do
        local canvas = self.canvas
        local cs = canvas:GetScale() or 1
        if cs <= 0 then cs = 1 end
        local w, h = canvas:GetWidth(), canvas:GetHeight()
        if w and w > 0 then
            self:LayoutRoute(SLG_DB.showMapPins and wm.GetMapID and wm:GetMapID(), canvas, cs, w, h, canvas:GetFrameLevel() + 2400)
        end
    end
    local used = 0
    if SLG_DB.showMapPins then
        local mapID = wm.GetMapID and wm:GetMapID()
        local canvas = self.canvas
        local cs = canvas:GetScale() or 1
        if cs <= 0 then cs = 1 end
        local w, h = canvas:GetWidth(), canvas:GetHeight()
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

-- where an entry sits on the minimap, in pixels from its centre
local function MinimapOffset(e, px, py, scale, facing)
    -- world coords: +x north, +y west
    local north, west = e.wx - px, e.wy - py
    local dist = math.sqrt(north * north + west * west)
    local rel = math.atan2(west, north) - facing
    return -math.sin(rel) * dist * scale, math.cos(rel) * dist * scale
end

local function Inside(sx, sy, radius, square)
    if square then return math.abs(sx) <= radius and math.abs(sy) <= radius end
    return (sx * sx + sy * sy) <= radius * radius
end

local function ToEdge(sx, sy, radius, square)
    local m = square and math.max(math.abs(sx), math.abs(sy)) or math.sqrt(sx * sx + sy * sy)
    if m <= 0 then return 0, 0 end
    return sx / m * (radius - 4), sy / m * (radius - 4)
end

-- the part of segment a-b inside the minimap (circle or square of half-size R), or nil
local function ClipSegment(ax, ay, bx, by, R, square)
    local dx, dy = bx - ax, by - ay
    local t0, t1 = 0, 1
    if square then
        local p = { -dx, dx, -dy, dy }
        local q = { ax + R, R - ax, ay + R, R - ay }
        for i = 1, 4 do
            if p[i] == 0 then
                if q[i] < 0 then return nil end
            else
                local t = q[i] / p[i]
                if p[i] < 0 then
                    if t > t1 then return nil end
                    if t > t0 then t0 = t end
                else
                    if t < t0 then return nil end
                    if t < t1 then t1 = t end
                end
            end
        end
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


function Pins:LayoutMinimap()
    local mm = _G.Minimap
    local used, routeDrawn = 0, false
    if mm and mm:IsVisible() and #self.entries > 0 and (SLG_DB.showMinimapPins or SLG_DB.showRoute) then
        local pCont, px, py = SLG.MapData:GetPlayerWorldPos()
        if pCont and px then
            local zoom = mm:GetZoom() or 0
            local tbl = (IsIndoors and IsIndoors()) and MINIMAP_YARDS.indoor or MINIMAP_YARDS.outdoor
            local yards = tbl[zoom] or tbl[0]
            local radius = mm:GetWidth() / 2
            local scale = radius / (yards / 2)
            local facing = (MinimapRotates() and GetPlayerFacing and GetPlayerFacing()) or 0
            local square = GetMinimapShape and GetMinimapShape() == "SQUARE"
            local base = mm:GetFrameLevel() + 10

            -- route: you (the centre) -> breadcrumbs ahead -> the arrow's target -> the next steps
            if SLG_DB.showRoute then
                local pts = {}
                for _, q in ipairs(self:RouteChain()) do
                    if q.cont == pCont then
                        local sx, sy = MinimapOffset(q, px, py, scale, facing)
                        table.insert(pts, { sx, sy, q.kind })
                    end
                end
                -- minimap y runs up: the offsets are already in that sense
                local lim = radius - 2
                local function clip(ax, ay, bx, by)
                    return ClipSegment(ax, ay, bx, by, lim, square)
                end
                self.miniPoly = self.miniPoly or NewPoly()
                DrawRoute(self.miniPoly, mm, "CENTER", pts, self.theme, 2, clip)
                routeDrawn = true
            end

            if SLG_DB.showMinimapPins then
                for pass = 1, 2 do
                    for _, e in ipairs(self.entries) do
                        local state = StateOf(e)
                        if state and e.cont == pCont and e.wx and ((pass == 2) == (state == "active")) then
                            local sx, sy = MinimapOffset(e, px, py, scale, facing)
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

function Pins:ApplyGameWaypoint()
    local wp = self.wantWp
    if not (C_Map and C_Map.SetUserWaypoint and C_Map.ClearUserWaypoint and _G.UiMapPoint) then return end
    if _G.WorldMapFrame and _G.WorldMapFrame:IsShown() then self.wpPending = true; return end
    self.wpPending = nil

    local m, x, y = GetGameWaypoint()
    if m and not IsOurs(m, x, y) then return end   -- someone else's waypoint

    local map = wp and SLG_DB.useGameMarker and SLG.MapData:GetMapID(wp.zone)
    if not map then
        if m then pcall(C_Map.ClearUserWaypoint) end
        SLG_CharDB.gameWp = nil
        return
    end
    local tx, ty = wp.x / 100, wp.y / 100
    if m and IsOurs(map, tx, ty) then return end
    if C_Map.CanSetUserWaypointOnMap and not C_Map.CanSetUserWaypointOnMap(map) then return end
    local ok = pcall(C_Map.SetUserWaypoint, UiMapPoint.CreateFromCoordinates(map, tx, ty))
    if ok then
        -- read it back: the client may round what it stores
        local rm, rx, ry = GetGameWaypoint()
        SLG_CharDB.gameWp = { map = rm or map, x = rx or tx, y = ry or ty }
        if C_SuperTrack and C_SuperTrack.SetSuperTrackedUserWaypoint then
            pcall(C_SuperTrack.SetSuperTrackedUserWaypoint, true)
        end
    end
end

function Pins:SetGameWaypoint(wp)
    if self.wantWp == wp and not self.wpPending then return end
    self.wantWp = wp
    if self.theme then self:ApplyGameWaypoint() end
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
    GameTooltip:AddLine(e.label or "", T.Accent[1], T.Accent[2], T.Accent[3], true)
    local what
    if e.kind == "camp" then
        what = (e.total > 1) and string.format("Camp %d of %d", e.idx, e.total) or "Current step"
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
            wm:HookScript("OnShow", function() self:LayoutWorld() end)
            -- a waypoint can't be set while the map is open: set it once it shuts
            wm:HookScript("OnHide", function()
                if self.wpPending and C_Timer then C_Timer.After(0, function() self:ApplyGameWaypoint() end) end
            end)
        end
    end

    local mm = _G.Minimap
    if mm then
        local t = CreateFrame("Frame", nil, mm)
        local acc = 0
        t:SetScript("OnUpdate", function(_, dt)
            acc = acc + dt
            if acc >= 0.1 then acc = 0; self:LayoutMinimap() end
        end)
    end

    self:Rebuild()
    self.wantWp = SLG.Arrow and SLG.Arrow.currentTarget
    self:ApplyGameWaypoint()
end

function Pins:RefreshVisibility()
    self:Layout()
    self:ApplyGameWaypoint()
end
