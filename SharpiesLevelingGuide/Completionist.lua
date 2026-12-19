-- ============================================================================
-- Sharpie's Leveling Guide — Completionist.lua
-- Level-following lazy step compiler, TSP wave builder & live Loremaster tracker
-- Copyright (c) 2026 SuperSharpie. All Rights Reserved.
-- ============================================================================

local _, SLG = ...
local Comp = {}
SLG.Completionist = Comp

Comp.Guides = {}           -- ordered list of registered completionist guides
Comp.Subgroups = {}        -- ordered list of subgroup names
Comp.GuidesBySubgroup = {} -- subgroup -> { guide, ... }

-- Category metadata for the UI Options bar
Comp.CATEGORIES = {
    { key = "openworld",  label = "World",       tip = "Eastern Kingdoms, Kalimdor & WoW Forever open-world zones" },
    { key = "dungeon",    label = "Dungeons",    tip = "Classic dungeons, raids & WoW Forever custom dungeons" },
    { key = "class",      label = "Class",       tip = "Quests specific to your character's class" },
    { key = "profession", label = "Profs",       tip = "Profession & Camping/Survival quests" },
    { key = "event",      label = "Events/PvP",  tip = "Seasonal holidays, Darkmoon Faire, world events & battlegrounds" },
    { key = "repeatable", label = "Repeatables", tip = "Repeatable turn-ins, Craftsman's Writs & reputation quests" },
}

-- ============================================================================
-- Quest Eligibility, Level Gating & Completion Helpers
-- ============================================================================
function Comp:GetQuestReqLevel(q)
    local meta = q[9]
    if meta and meta.rl and meta.rl > 0 then return meta.rl end
    local ql = q[3] or 1
    if ql >= 12 then return math.max(1, ql - 6) end
    return (ql > 4) and (ql - 4) or 1
end

-- First level at which IsQuestAvailableAtLevel lets this quest through
function Comp:GetQuestUnlockLevel(q)
    local req = self:GetQuestReqLevel(q)
    if q[9] and q[9].al then return req end
    return math.max(req, math.min(60, (q[3] or 1) - 5))
end

function Comp:IsQuestEligible(q)
    local meta = q[9]
    if not meta then return true end
    if meta.rm and meta.rm ~= 0 then
        local rBit = SLG:GetPlayerRaceBit()
        if rBit ~= 0 and not SLG.HasBitOverlap(meta.rm, rBit) then
            return false
        end
    end
    if meta.cm and meta.cm ~= 0 then
        local cBit = SLG:GetPlayerClassBit()
        if cBit ~= 0 and not SLG.HasBitOverlap(meta.cm, cBit) then
            return false
        end
    end
    if meta.sk and meta.sk[1] then
        -- Profession-gated open-world/dungeon quest: show if player has that profession, or already accepted/completed it
        if not SLG.IsQuestCompleted(q[1]) and not SLG:IsOnQuest(q[1]) then
            local cur, maxR = SLG:GetProfessionSkill(meta.sk[1])
            local req = meta.sk[2] or 1
            if (maxR or 0) == 0 or (cur or 0) < req then
                return false
            end
        end
    end
    return true
end

function Comp:IsQuestDone(q)
    if SLG.IsQuestCompleted(q[1]) then return true end
    local meta = q[9]
    if meta and meta.ex then
        for _, altQid in ipairs(meta.ex) do
            if SLG.IsQuestCompleted(altQid) then
                return true
            end
        end
    end
    return false
end

-- Returns true if the player can do this quest right now at level pLvl!
-- Lower-level uncompleted quests ALWAYS return true; only quests above pLvl are gated!
function Comp:IsQuestAvailableAtLevel(q, pLvl)
    if SLG_DB and SLG_DB.compOpts and SLG_DB.compOpts.followLevel == false then
        return true
    end
    pLvl = pLvl or (UnitLevel and UnitLevel("player")) or 60
    if pLvl >= 60 then return true end
    if SLG:IsOnQuest(q[1]) then return true end
    local req = self:GetQuestReqLevel(q)
    local ql = q[3] or 1
    if req > pLvl then return false end
    -- al: level 60 on paper, but doable from its required level (holiday quests)
    if q[9] and q[9].al then return true end
    if ql > pLvl + 5 then return false end
    return true
end

function Comp:GetZoneProgress(guide, pLvl)
    if not guide or not guide.quests then return 0, 0, 0, 0, nil end
    pLvl = pLvl or (UnitLevel and UnitLevel("player")) or 60
    local done, total, readyNow, locked = 0, 0, 0, 0
    local lowestReady = nil
    for _, q in ipairs(guide.quests) do
        if self:IsQuestEligible(q) then
            total = total + 1
            if self:IsQuestDone(q) then
                done = done + 1
            elseif self:IsQuestAvailableAtLevel(q, pLvl) then
                readyNow = readyNow + 1
                local ql = q[3] or self:GetQuestReqLevel(q) or 1
                if not lowestReady or ql < lowestReady then
                    lowestReady = ql
                end
            else
                locked = locked + 1
            end
        end
    end
    return done, total, readyNow, locked, lowestReady
end

function Comp:IsGuideVisible(guide)
    if not guide or guide.pack ~= "completionist" then return false end
    if not SLG:IsGuideEligible(guide) then return false end
    local opts = SLG_DB and SLG_DB.compOpts
    if opts and guide.category and not opts[guide.category] then
        return false
    end
    return true
end

function Comp:GetGlobalProgress()
    local done, total = 0, 0
    for _, g in ipairs(self.Guides) do
        if self:IsGuideVisible(g) then
            local d, t = self:GetZoneProgress(g)
            done = done + d
            total = total + t
        end
    end
    return done, total
end

-- Recommend top 2 open-world zones in True Loremaster order:
-- Always finish lowest-level zones with ready quests first (never skip unfinished starter/lower zones!),
-- preferring same-continent zones within the same 5-level bracket to minimize travel.
function Comp:GetRecommendedZonesForLevel(pLvl, excludeId, preferSubgroup)
    pLvl = pLvl or (UnitLevel and UnitLevel("player")) or 60
    local cands = {}
    for _, g in ipairs(self.Guides) do
        if g.id ~= excludeId and g.category == "openworld" and self:IsGuideVisible(g) then
            local _, _, readyNow, _, lowestReady = self:GetZoneProgress(g, pLvl)
            if readyNow > 0 then
                local low = lowestReady or g.minLevel or 1
                local tier = math.floor(math.max(0, low - 1) / 5)
                local sameSub = (preferSubgroup and g.subgroup == preferSubgroup) and 1 or 0
                table.insert(cands, {
                    guide = g,
                    ready = readyNow,
                    lowest = low,
                    tier = tier,
                    sameSub = sameSub,
                })
            end
        end
    end
    table.sort(cands, function(a, b)
        if a.tier ~= b.tier then return a.tier < b.tier end
        if a.sameSub ~= b.sameSub then return a.sameSub > b.sameSub end
        if a.ready ~= b.ready then return a.ready > b.ready end
        if a.lowest ~= b.lowest then return a.lowest < b.lowest end
        return (a.guide.minLevel or 1) < (b.guide.minLevel or 1)
    end)
    local out = {}
    for i = 1, math.min(2, #cands) do
        table.insert(out, cands[i])
    end
    return out
end

-- ============================================================================
-- Registration API (called by Guides\Completionist_*.lua)
-- ============================================================================
function SLG:RegisterCompletionistZone(spec)
    if type(spec) ~= "table" or not spec.id or not spec.name then return end
    local guide = {
        id = spec.id,
        name = spec.name,
        pack = "completionist",
        group = "Completionist (" .. (spec.faction or "All") .. ")",
        subgroup = spec.subgroup or "Zones",
        category = spec.category or "openworld",
        faction = spec.faction,
        classMask = spec.classMask,
        minLevel = spec.minLevel,
        maxLevel = spec.maxLevel,
        zone = spec.zone or spec.name,
        quests = spec.quests or {},
        steps = {},
        buildSteps = function(g) return Comp:CompileZoneSteps(g) end,
    }

    SLG:RegisterGuide(guide)

    local exists = false
    for _, existing in ipairs(Comp.Guides) do
        if existing.id == guide.id then exists = true; break end
    end
    if not exists then
        table.insert(Comp.Guides, guide)
    end

    if not Comp.GuidesBySubgroup[guide.subgroup] then
        Comp.GuidesBySubgroup[guide.subgroup] = {}
        table.insert(Comp.Subgroups, guide.subgroup)
    end
    local subExists = false
    for _, existing in ipairs(Comp.GuidesBySubgroup[guide.subgroup]) do
        if existing.id == guide.id then subExists = true; break end
    end
    if not subExists then
        table.insert(Comp.GuidesBySubgroup[guide.subgroup], guide)
    end
end

-- ============================================================================
-- Spatial Helpers (Nearest-Neighbor NPC ordering inside each wave phase)
-- ============================================================================
local function FormatTagBadge(tg)
    if not tg or tg == "" then return "" end
    return "|cSLG_WARN_[" .. tg .. "]|r "
end

local function MakeWp(z, x, y)
    if not z or not x or not y or (x == 0 and y == 0) then return nil end
    return { zone = z, x = x, y = y }
end

local function GroupDist(ax, ay, az, grp)
    local gx, gy, gz = grp.x or 50, grp.y or 50, grp.zone or ""
    local dx, dy = gx - (ax or 50), gy - (ay or 50)
    local d = math.sqrt(dx * dx + dy * dy)
    if az and az ~= "" and gz ~= "" and az ~= gz then
        d = d + 200
    end
    return d
end

local function OrderGroupsNearest(keys, groups, startX, startY, startZ)
    if #keys <= 1 then return keys end
    local rem = {}
    for i, k in ipairs(keys) do rem[i] = k end
    local ordered = {}
    local cx, cy, cz = startX, startY, startZ
    while #rem > 0 do
        local bestIdx, bestDist = 1, 1e9
        for i, k in ipairs(rem) do
            local d = GroupDist(cx, cy, cz, groups[k])
            if d < bestDist then
                bestDist = d
                bestIdx = i
            end
        end
        local pick = table.remove(rem, bestIdx)
        table.insert(ordered, pick)
        local g = groups[pick]
        if g.x and g.y and (g.x ~= 0 or g.y ~= 0) then
            cx, cy, cz = g.x, g.y, g.zone
        end
    end
    return ordered
end

-- ============================================================================
-- On-Demand Level-Following Lazy Step Compiler
-- 1. Lower-level & current-level uncompleted quests ALWAYS show first!
-- 2. Quests above player level stay cleanly gated until you ding up!
-- 3. Accept -> Objectives -> Turn-In phases are all spatially TSP-ordered!
-- ============================================================================
function Comp:CompileZoneSteps(guide, overrideLevel)
    local steps = {}
    local pLvl = overrideLevel or (UnitLevel and UnitLevel("player")) or 60
    guide._compiledAtLevel = pLvl

    local activeQuests = {}
    local lockedQuests = {}
    local eligibleCount = 0

    for _, q in ipairs(guide.quests or {}) do
        if self:IsQuestEligible(q) then
            eligibleCount = eligibleCount + 1
            if self:IsQuestDone(q) or self:IsQuestAvailableAtLevel(q, pLvl) then
                table.insert(activeQuests, q)
            else
                table.insert(lockedQuests, q)
            end
        end
    end

    if eligibleCount == 0 then
        table.insert(steps, {
            notes = { "|cSLG_OBJ_" .. guide.name .. "|r has no quests eligible for your current race/class." },
            actions = {},
        })
        return steps
    end

    -- Sticky intro banner showing level range + live available/locked split
    local lvlSpan = (guide.minLevel and guide.maxLevel)
        and string.format("L%d-%d · ", guide.minLevel, guide.maxLevel) or ""
    local introText
    if #lockedQuests > 0 then
        local nextUnlock = 60
        for _, q in ipairs(lockedQuests) do
            local r = self:GetQuestUnlockLevel(q)
            if r < nextUnlock then nextUnlock = r end
        end
        introText = string.format(
            "|cSLG_OBJ_%s|r (%s%d quests total · |cSLG_WARN_%d unlock at L%d+|r). Lower-level missed quests show first.",
            guide.name, lvlSpan, eligibleCount, #lockedQuests, nextUnlock
        )
    else
        introText = string.format(
            "|cSLG_OBJ_%s|r (%s%d quests). Completed quests auto-skip.",
            guide.name, lvlSpan, eligibleCount
        )
    end
    table.insert(steps, {
        stickyUntil = "next",
        notes = { introText },
        actions = {},
    })

    -- Partition active (lower-level + at-level) quests into pre-computed spatial/topological waves
    local waveOrder = {}
    local waves = {}
    for _, q in ipairs(activeQuests) do
        local w = q[4] or 1
        if not waves[w] then
            waves[w] = {}
            table.insert(waveOrder, w)
        end
        table.insert(waves[w], q)
    end

    local curX, curY, curZ = 50, 50, guide.zone

    for _, wKey in ipairs(waveOrder) do
        local wQuests = waves[wKey]

        -- 1. ACCEPT PHASE: Group pickups by (startNpc, startZone, startKind), ordered nearest-neighbor!
        local acceptKeys = {}
        local acceptGroups = {}
        for _, q in ipairs(wQuests) do
            local s = q[5] or {}
            local sName = s[1] or "Quest Giver"
            local sZone = s[2] or guide.zone
            local sKind = s[5] or "npc"
            local gk = sKind .. "|" .. sZone .. "|" .. sName
            if not acceptGroups[gk] then
                acceptGroups[gk] = { name = sName, zone = sZone, x = s[3], y = s[4], kind = sKind, list = {} }
                table.insert(acceptKeys, gk)
            end
            table.insert(acceptGroups[gk].list, q)
        end

        local acceptOrder = OrderGroupsNearest(acceptKeys, acceptGroups, curX, curY, curZ)
        for _, gk in ipairs(acceptOrder) do
            local grp = acceptGroups[gk]
            local notes, actions = {}, {}
            local wp = MakeWp(grp.zone, grp.x, grp.y)
            if wp then curX, curY, curZ = wp.x, wp.y, wp.zone end
            local locTag = (grp.zone and grp.zone ~= guide.zone) and (" (" .. grp.zone .. ")") or ""

            if grp.kind == "item" then
                table.insert(notes, "Loot and use |cSLG_LOOT_" .. grp.name .. "|r" .. locTag .. " to start:")
            elseif grp.kind == "obj" then
                table.insert(notes, "Click |cSLG_OBJ_" .. grp.name .. "|r" .. locTag .. ":")
            else
                table.insert(notes, "Talk to |cSLG_NPC_" .. grp.name .. "|r" .. locTag .. ":")
            end

            for _, q in ipairs(grp.list) do
                local meta = q[9]
                local badge = FormatTagBadge(meta and meta.tg)
                local qLabel = string.format("%sAccept |cSLG_OBJ_%s|r (L%d)", badge, q[2], q[3] or 0)
                table.insert(actions, {
                    type = "accept",
                    qid = q[1],
                    text = qLabel,
                    altDone = meta and meta.ex,
                })
                if meta and meta.pz then
                    if not meta.pq or not SLG.IsQuestCompleted(meta.pq) then
                        table.insert(notes, "|cSLG_WARN_Prereq:|r " .. meta.pz)
                    end
                end
            end

            table.insert(steps, {
                notes = notes,
                actions = actions,
                waypoints = wp and { wp } or nil,
                target = (grp.kind == "npc") and grp.name or nil,
            })
        end

        -- 2. OBJECTIVE PHASE: Already in 2-Opt TSP loop order from generator!
        for _, q in ipairs(wQuests) do
            local objWps = q[7]
            local objText = q[8]
            local meta = q[9]
            local oc = (meta and meta.oc) or 0
            local hasObj = (oc > 0) or (objWps and #objWps > 0)

            if hasObj then
                local wps = {}
                if objWps then
                    for _, pt in ipairs(objWps) do
                        local wp = MakeWp(pt[1], pt[2], pt[3])
                        if wp then table.insert(wps, wp) end
                    end
                end
                if #wps > 0 then
                    local lastWp = wps[#wps]
                    curX, curY, curZ = lastWp.x, lastWp.y, lastWp.zone
                end

                local notes, actions = {}, {}
                local badge = FormatTagBadge(meta and meta.tg)
                local headLine = string.format("%sComplete |cSLG_OBJ_%s|r (L%d)", badge, q[2], q[3] or 0)
                if objText and objText ~= "" then
                    headLine = headLine .. ": " .. objText
                end
                table.insert(notes, headLine)

                local count = math.max(1, oc)
                for idx = 1, count do
                    table.insert(actions, {
                        type = "complete",
                        qid = q[1],
                        idx = idx,
                        text = (count == 1 and objText and objText ~= "") and objText or (q[2] .. " (Obj " .. idx .. ")"),
                        altDone = meta and meta.ex,
                    })
                end

                table.insert(steps, {
                    notes = notes,
                    actions = actions,
                    waypoints = (#wps > 0) and wps or nil,
                    useItemId = meta and meta.si,
                })
            end
        end

        -- 3. TURN-IN PHASE: Group turn-ins by (endNpc, endZone, endKind), ordered nearest-neighbor!
        local turnKeys = {}
        local turnGroups = {}
        for _, q in ipairs(wQuests) do
            local e = q[6] or {}
            local eName = e[1] or "Quest Finisher"
            local eZone = e[2] or guide.zone
            local eKind = e[5] or "npc"
            local gk = eKind .. "|" .. eZone .. "|" .. eName
            if not turnGroups[gk] then
                turnGroups[gk] = { name = eName, zone = eZone, x = e[3], y = e[4], kind = eKind, list = {} }
                table.insert(turnKeys, gk)
            end
            table.insert(turnGroups[gk].list, q)
        end

        local turnOrder = OrderGroupsNearest(turnKeys, turnGroups, curX, curY, curZ)
        for _, gk in ipairs(turnOrder) do
            local grp = turnGroups[gk]
            local notes, actions = {}, {}
            local wp = MakeWp(grp.zone, grp.x, grp.y)
            if wp then curX, curY, curZ = wp.x, wp.y, wp.zone end
            local locTag = (grp.zone and grp.zone ~= guide.zone) and (" (" .. grp.zone .. ")") or ""

            if grp.kind == "obj" then
                table.insert(notes, "Turn in at |cSLG_OBJ_" .. grp.name .. "|r" .. locTag .. ":")
            else
                table.insert(notes, "Turn in to |cSLG_NPC_" .. grp.name .. "|r" .. locTag .. ":")
            end

            for _, q in ipairs(grp.list) do
                local meta = q[9]
                table.insert(actions, {
                    type = "turnin",
                    qid = q[1],
                    text = "Turn in |cSLG_OBJ_" .. q[2] .. "|r",
                    altDone = meta and meta.ex,
                })
            end

            table.insert(steps, {
                notes = notes,
                actions = actions,
                waypoints = wp and { wp } or nil,
                target = (grp.kind == "npc") and grp.name or nil,
            })
        end
    end

    -- 4. LEVEL GATE / NEXT RECOMMENDED ZONE SUMMARY STEP
    local recs = self:GetRecommendedZonesForLevel(pLvl, guide.id, guide.subgroup)
    local recParts = {}
    for _, r in ipairs(recs) do
        local g = r.guide
        table.insert(recParts, string.format("|cSLG_OBJ_%s|r (L%d-%d · %d ready)", g.name, g.minLevel or 1, g.maxLevel or 60, r.ready))
    end

    if #lockedQuests > 0 then
        table.sort(lockedQuests, function(a, b)
            local ra, rb = self:GetQuestUnlockLevel(a), self:GetQuestUnlockLevel(b)
            if ra ~= rb then return ra < rb end
            return (a[3] or 0) < (b[3] or 0)
        end)
        local nextLvl = self:GetQuestUnlockLevel(lockedQuests[1])
        local preview = {}
        for i = 1, math.min(3, #lockedQuests) do
            table.insert(preview, string.format("%s (L%d)", lockedQuests[i][2], lockedQuests[i][3] or 0))
        end
        local notes = {
            string.format("|cSLG_OBJ_Caught up for Level %d in %s!|r", pLvl, guide.name),
            string.format("|cSLG_WARN_%d higher-level quests locked|r — next unlocks at |cSLG_OBJ_Level %d|r: %s.",
                #lockedQuests, nextLvl, table.concat(preview, ", ")),
            "New quests in this zone will unlock automatically as you level up.",
        }
        if #recParts > 0 then
            table.insert(notes, "Next for Level " .. pLvl .. ": " .. table.concat(recParts, "  ·  "))
        end
        table.insert(steps, { notes = notes, actions = {} })
    else
        local notes = {
            string.format("|cSLG_OBJ_%s Complete!|r All %d eligible quests finished.", guide.name, eligibleCount),
        }
        if #recParts > 0 then
            table.insert(notes, "Suggested next for Level " .. pLvl .. ": " .. table.concat(recParts, "  ·  "))
        end
        table.insert(steps, { notes = notes, actions = {} })
    end

    return steps
end

-- ============================================================================
-- Automatic Live Unlock on Level Up!
-- ============================================================================
local lvlFrame = CreateFrame("Frame")
lvlFrame:RegisterEvent("PLAYER_LEVEL_UP")
lvlFrame:SetScript("OnEvent", function(_, _, newLevel)
    local pLvl = tonumber(newLevel) or (UnitLevel and UnitLevel("player")) or 1
    -- Mark all compiled completionist chapters dirty so their next open reflects the new level
    for _, g in ipairs(Comp.Guides) do
        if g._compiledAtLevel and g._compiledAtLevel < pLvl then
            g._dirty = true
        end
    end
    local cur = SLG.Engine and SLG.Engine.currentGuide
    if cur and cur.pack == "completionist" then
        local beforeDone, _, beforeReady = Comp:GetZoneProgress(cur, pLvl - 1)
        local _, _, afterReady = Comp:GetZoneProgress(cur, pLvl)
        cur.steps = Comp:CompileZoneSteps(cur, pLvl)
        cur._dirty = nil
        -- New quests shift the step numbers: ticks saved by step number would land on other quests.
        for _, t in ipairs({ "manualDone", "manualActions", "visitedCamps", "visitedPath" }) do
            if SLG_CharDB[t] then SLG_CharDB[t][cur.id] = nil end
        end
        if afterReady > beforeReady then
            SLG:Print(string.format("Level %d reached! |cff00ff00+%d quest(s)|r unlocked in |cffffff00%s|r.",
                pLvl, afterReady - beforeReady, cur.name))
        end
        SLG.Engine.stepIdx = 1
        SLG.Engine:Evaluate(true)
    end
end)
