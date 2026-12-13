-- ============================================================================
-- Sharpie's Leveling Guide — Arrow.lua
-- Zero-dependency 3D compass arrow with dynamic proximity & TomTom sync.
-- Copyright (c) 2026 SuperSharpie. All Rights Reserved.
-- ============================================================================

local _, SLG = ...
local Arrow = {}
SLG.Arrow = Arrow

local TWO_PI = math.pi * 2
local tomtomUid = nil

function Arrow:Init()
    local f = CreateFrame("Frame", "SLG_ArrowFrame", UIParent)
    f:SetSize(84, 96)
    f:SetClampedToScreen(true)
    f:SetMovable(true)
    f:EnableMouse(true)
    f:RegisterForDrag("LeftButton")
    f:SetScript("OnDragStart", function(self)
        if not SLG_DB.locked then self:StartMoving() end
    end)
    f:SetScript("OnDragStop", function(self)
        self:StopMovingOrSizing()
        local p, _, rp, x, y = self:GetPoint()
        SLG_DB.arrowPoint = { p, "UIParent", rp, math.floor(x + 0.5), math.floor(y + 0.5) }
    end)

    local pt = SLG_DB.arrowPoint or { "CENTER", "UIParent", "CENTER", 0, 160 }
    f:SetPoint(pt[1], UIParent, pt[3], pt[4], pt[5])
    f:SetScale(SLG_DB.arrowScale or 1.0)

    local T = SLG.GetTheme()
    self.theme = T

    -- Dark round halo behind the arrow (Gear Judge's window colour)
    local bg = f:CreateTexture(nil, "BACKGROUND")
    bg:SetSize(56, 56)
    bg:SetPoint("TOP", f, "TOP", 0, -4)
    bg:SetTexture("Interface\\Minimap\\UI-Minimap-Background")
    bg:SetVertexColor(T.Window[1], T.Window[2], T.Window[3], 0.8)
    f.bg = bg

    -- Crisp rotating arrow using native WoW MinimapArrow (zero external art files!)
    local tex = f:CreateTexture(nil, "OVERLAY")
    tex:SetSize(48, 48)
    tex:SetPoint("CENTER", bg, "CENTER", 0, 0)
    tex:SetTexture("Interface\\Minimap\\MinimapArrow")
    f.tex = tex

    -- Target title (NPC / Camp / Object)
    local title = f:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    title:SetPoint("TOP", bg, "BOTTOM", 0, -2)
    title:SetWidth(180)
    title:SetJustifyH("CENTER")
    title:SetTextColor(unpack(T.Text))
    f.title = title

    -- Distance + camp index readout
    local distText = f:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    distText:SetPoint("TOP", title, "BOTTOM", 0, -1)
    distText:SetJustifyH("CENTER")
    f.distText = distText

    -- Proximity alert line (when a nearby inline 1-click object is within 95yd!)
    local proxText = f:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    proxText:SetPoint("TOP", distText, "BOTTOM", 0, -2)
    proxText:SetWidth(210)
    proxText:SetJustifyH("CENTER")
    proxText:SetTextColor(unpack(T.Section.Gold))
    f.proxText = proxText

    local T = self.theme
    local function toHex(c)
        return string.format("|cff%02x%02x%02x", math.floor(c[1] * 255 + 0.5), math.floor(c[2] * 255 + 0.5), math.floor(c[3] * 255 + 0.5))
    end
    self.hexMuted = toHex(T.Muted)
    self.hexValue = toHex(T.Value)
    self.hexGreen = toHex(T.Section.Green)
    self.hexBlue  = toHex(T.Section.Blue)

    self.frame = f
    self.elapsed = 0
    self.dynElapsed = 0
    f:SetScript("OnUpdate", function(_, dt)
        self.elapsed = self.elapsed + dt
        if self.elapsed >= 0.05 then
            local stepDt = self.elapsed
            self.elapsed = 0
            self:OnTick(stepDt)
        end
    end)

    self:RefreshVisibility()
end

function Arrow:RefreshVisibility()
    if not self.frame then return end
    if SLG_DB.showArrow and self.currentTarget then
        self.frame:Show()
    else
        self.frame:Hide()
    end
end

function Arrow:SyncTomTom(wp, label)
    if not SLG_DB.useTomTom or not _G.TomTom then return end
    if tomtomUid and _G.TomTom.RemoveWaypoint then
        pcall(_G.TomTom.RemoveWaypoint, _G.TomTom, tomtomUid)
        tomtomUid = nil
    end
    if wp and _G.TomTom.AddWaypoint then
        local mapID = SLG.MapData:GetMapID(wp.zone)
        if mapID then
            local ok, uid = pcall(_G.TomTom.AddWaypoint, _G.TomTom, mapID, wp.x / 100, wp.y / 100, {
                title = label or wp.zone,
                persistent = false,
                minimap = true,
                world = true,
            })
            if ok then tomtomUid = uid end
        end
    end
end

function Arrow:SetTarget(wp, label, campIdx, campTotal, proxHint)
    local changed = (not self.currentTarget)
        or (not wp)
        or (self.currentTarget.zone ~= wp.zone)
        or (self.currentTarget.x ~= wp.x)
        or (self.currentTarget.y ~= wp.y)

    self.currentTarget = wp
    self.currentLabel = label or (wp and wp.zone) or ""
    self.campIdx = campIdx or 1
    self.campTotal = campTotal or 1
    self.proxHint = proxHint

    if changed then
        self:SyncTomTom(wp, self.currentLabel)
        if SLG.Pins then SLG.Pins:SetGameWaypoint(wp) end
    end
    self:RefreshVisibility()
end

function Arrow:OnTick(dt)
    if not SLG_DB.showArrow or not self.currentTarget then
        if self.frame and self.frame:IsShown() then self.frame:Hide() end
        return
    end

    -- Re-evaluate multi-camp proximity at 2 Hz (every 0.5s) instead of 20 Hz!
    self.dynElapsed = (self.dynElapsed or 0) + (dt or 0.05)
    if self.dynElapsed >= 0.5 then
        self.dynElapsed = 0
        if SLG.Engine and SLG.Engine.RefreshDynamicWaypoint then
            SLG.Engine:RefreshDynamicWaypoint()
        end
    end

    local wp = self.currentTarget
    if not wp then return end

    local dist, angle, sameCont = SLG.MapData:GetVectorToWaypoint(wp.zone, wp.x, wp.y)
    -- with a walking route: point at its next corner, and show the distance left along it
    local R, rpx, rpy = nil, nil, nil
    if SLG.Nav then R, rpx, rpy = SLG.Nav:Update(wp) end
    -- a flight or boat goes first: the route leads to where it leaves from
    local travel = SLG.Nav and SLG.Nav:JourneyHint(wp)
    local corner = R and R.pts[R.idx]
    if SLG.Pins and SLG.Pins.MarkCorner then SLG.Pins:MarkCorner(wp, not travel and R or nil, corner) end
    -- close by as the crow flies, but the way in is round a wall
    local around = corner and corner[3] and SLG.Nav:Remaining(R, rpx, rpy) > 12
    if R and (travel or around or (sameCont and dist and dist > 12)) then
        local d2, a2 = SLG.MapData:GetVectorToWorld(R.cont, corner[1], corner[2])
        if d2 then
            angle = a2
            local rem = SLG.Nav:Remaining(R, rpx, rpy)
            dist = travel and rem or math.max(dist, rem)
            sameCont = true
        end
    end
    local facing = GetPlayerFacing and GetPlayerFacing()

    local T = self.theme
    local muted, value = self.hexMuted, self.hexValue

    local campTag = (self.campTotal and self.campTotal > 1)
        and string.format("  %sCamp %d of %d|r", muted, self.campIdx, self.campTotal)
        or ""
    local newTitle = self.currentLabel .. campTag
    if newTitle ~= self._lastTitle then
        self._lastTitle = newTitle
        self.frame.title:SetText(newTitle)
    end
    local newProx = travel and (self.hexBlue .. travel .. "|r") or self.proxHint or ""
    if newProx ~= self._lastProx then
        self._lastProx = newProx
        self.frame.proxText:SetText(newProx)
    end

    if not sameCont or not dist then
        if self._lastRot ~= 0 then
            self._lastRot = 0
            self.frame.tex:SetRotation(0)
        end
        if self._lastColor ~= T.Muted then
            self._lastColor = T.Muted
            self.frame.tex:SetVertexColor(T.Muted[1], T.Muted[2], T.Muted[3])
        end
        local newDist = string.format("%s%s %.1f, %.1f|r", muted, wp.zone, wp.x, wp.y)
        if newDist ~= self._lastDist then
            self._lastDist = newDist
            self.frame.distText:SetText(newDist)
        end
        return
    end

    local distInt = math.floor(dist + 0.5)
    if dist <= 12 then
        if self._lastColor ~= T.Section.Green then
            self._lastColor = T.Section.Green
            self.frame.tex:SetVertexColor(T.Section.Green[1], T.Section.Green[2], T.Section.Green[3])
        end
        local newDist = string.format("%sArrived|r  %s%d yd|r", self.hexGreen, muted, distInt)
        if newDist ~= self._lastDist then
            self._lastDist = newDist
            self.frame.distText:SetText(newDist)
        end
    else
        local rel = 0
        if facing and angle then
            rel = angle - facing
            rel = ((rel + math.pi) % TWO_PI) - math.pi
        end
        if not self._lastRot or math.abs(rel - self._lastRot) > 0.005 then
            self._lastRot = rel
            self.frame.tex:SetRotation(rel)
        end

        local absRel = math.abs(rel)
        local c = (absRel < 0.35 and T.Accent) or (absRel < 1.25 and T.Section.Gold) or T.Section.Red
        if self._lastColor ~= c then
            self._lastColor = c
            self.frame.tex:SetVertexColor(c[1], c[2], c[3])
        end
        local newDist = string.format("%s%d yd|r  %s%s %.1f, %.1f|r", value, distInt, muted, wp.zone, wp.x, wp.y)
        if newDist ~= self._lastDist then
            self._lastDist = newDist
            self.frame.distText:SetText(newDist)
        end
    end
end
