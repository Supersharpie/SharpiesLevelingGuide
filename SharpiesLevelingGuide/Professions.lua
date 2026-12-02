-- ============================================================================
-- Sharpie's Leveling Guide — Professions.lua
-- Live AH-aware dynamic profession route compiler (TSM + Auctionator + Bags/Bank).
-- Evaluates candidate recipes per skill bracket in real time and automatically
-- builds the cheapest route for your current server economy & bag inventory!
-- Copyright (c) 2026 SuperSharpie. All Rights Reserved.
-- ============================================================================

local _, SLG = ...
local Prof = {}
SLG.Professions = Prof

Prof.Guides = {}

-- Vendor-sold staples (priced at vendor cost and grouped under "Vendor / Recipes" in the Shopping List)
Prof.VendorItems = {
    [159]   = 5,     -- Refreshing Spring Water
    [2678]  = 10,    -- Mild Spices
    [2692]  = 40,    -- Hot Spices
    [3713]  = 160,   -- Soothing Spices
    [8932]  = 2000,  -- Alterac Swiss
    [2320]  = 10,    -- Coarse Thread
    [2321]  = 100,   -- Fine Thread
    [4291]  = 500,   -- Silken Thread
    [8343]  = 2000,  -- Heavy Silken Thread
    [14341] = 5000,  -- Rune Thread
    [2324]  = 25,    -- Bleach
    [2604]  = 50,    -- Red Dye
    [6260]  = 50,    -- Blue Dye
    [4341]  = 500,   -- Yellow Dye
    [4340]  = 350,   -- Gray Dye
    [3371]  = 5,     -- Empty Vial
    [3372]  = 40,    -- Leaded Vial
    [8925]  = 500,   -- Crystal Vial
    [4289]  = 50,    -- Salt
    [4290]  = 250,   -- Curing Salt
    [2880]  = 100,   -- Weak Flux
    [3466]  = 2000,  -- Strong Flux
    [4400]  = 100,   -- Wooden Stock
    [6217]  = 124,   -- Copper Rod
}

-- Sensible Forever-US copper baselines when neither TSM nor Auctionator has data for an item
Prof.DefaultCosts = {
    -- Vendor staples (always priced at vendor cost when marked vendor = true)
    [159]   = 5,     -- Refreshing Spring Water
    [2678]  = 10,    -- Mild Spices
    [2692]  = 40,    -- Hot Spices
    [3713]  = 160,   -- Soothing Spices
    [8932]  = 2000,  -- Alterac Swiss (Innkeeper ~20s)
    [2320]  = 10,    -- Coarse Thread
    [2321]  = 100,   -- Fine Thread
    [4291]  = 500,   -- Silken Thread
    [8343]  = 2000,  -- Heavy Silken Thread
    [14341] = 5000,  -- Rune Thread
    [2324]  = 25,    -- Bleach
    [2604]  = 50,    -- Red Dye
    [6260]  = 50,    -- Blue Dye
    [4341]  = 500,   -- Yellow Dye
    [4340]  = 350,   -- Gray Dye
    [3371]  = 5,     -- Empty Vial
    [3372]  = 40,    -- Leaded Vial
    [8925]  = 500,   -- Crystal Vial
    [4289]  = 50,    -- Salt
    [4290]  = 250,   -- Curing Salt (Deeprock Salt / Heavy)
    [2880]  = 100,   -- Weak Flux
    [3466]  = 2000,  -- Strong Flux
    [4400]  = 100,   -- Wooden Stock
    [6217]  = 124,   -- Copper Rod
    -- Cloth & Bolts
    [2589]  = 27,    -- Linen Cloth
    [2996]  = 56,    -- Bolt of Linen Cloth
    [2592]  = 159,   -- Wool Cloth
    [2997]  = 498,   -- Bolt of Woolen Cloth
    [4306]  = 199,   -- Silk Cloth
    [4305]  = 874,   -- Bolt of Silk Cloth
    [4338]  = 536,   -- Mageweave Cloth
    [4339]  = 2657,  -- Bolt of Mageweave
    [14047] = 618,   -- Runecloth
    [14048] = 3278,  -- Bolt of Runecloth
    -- Enchanting
    [10940] = 111,   -- Strange Dust
    [10938] = 159,   -- Lesser Magic Essence
    [10939] = 375,   -- Greater Magic Essence
    [11083] = 453,   -- Soul Dust
    [10998] = 634,   -- Lesser Astral Essence
    [11082] = 1876,  -- Greater Astral Essence
    [11137] = 948,   -- Vision Dust
    [11134] = 982,   -- Lesser Mystic Essence
    [11135] = 2764,  -- Greater Mystic Essence
    [11176] = 2682,  -- Dream Dust
    [11174] = 4268,  -- Lesser Nether Essence
    [11175] = 12871, -- Greater Nether Essence
    [16204] = 3793,  -- Illusion Dust
    [16202] = 11788, -- Lesser Eternal Essence
    [16203] = 33124, -- Greater Eternal Essence
    [10978] = 489,   -- Small Glimmering Shard
    [11138] = 1317,  -- Small Glowing Shard
    [11177] = 10747, -- Small Radiant Shard
    [14343] = 9156,  -- Small Brilliant Shard
    [14344] = 31712, -- Large Brilliant Shard
    -- Herbs & Oils
    [2447]  = 57,    -- Peacebloom
    [765]   = 20,    -- Silverleaf
    [2449]  = 84,    -- Earthroot
    [785]   = 70,    -- Mageroyal
    [2450]  = 133,   -- Briarthorn
    [2452]  = 516,   -- Swiftthistle
    [2453]  = 104,   -- Bruiseweed
    [3820]  = 233,   -- Stranglekelp
    [3355]  = 126,   -- Wild Steelbloom
    [3356]  = 128,   -- Kingsblood
    [3357]  = 259,   -- Liferoot
    [3818]  = 548,   -- Fadeleaf
    [3821]  = 530,   -- Goldthorn
    [3358]  = 417,   -- Khadgar's Whisker
    [3819]  = 1400,  -- Wintersbite
    [8831]  = 719,   -- Purple Lotus
    [8836]  = 2251,  -- Arthas' Tears
    [8838]  = 1685,  -- Sungrass
    [8839]  = 1362,  -- Blindweed
    [8845]  = 4660,  -- Ghost Mushroom
    [8846]  = 2704,  -- Gromsblood
    [13463] = 1881,  -- Dreamfoil
    [13464] = 1465,  -- Golden Sansam
    [13465] = 1459,  -- Mountain Silversage
    [13466] = 2805,  -- Plaguebloom
    [13467] = 1628,  -- Icecap
    [6370]  = 242,   -- Blackmouth Oil
    [6371]  = 53,    -- Fire Oil
    [6358]  = 120,   -- Oily Blackmouth
    [6359]  = 50,    -- Firefin Snapper
    -- Leathers & Hides
    [2934]  = 15,    -- Ruined Leather Scraps
    [2318]  = 45,    -- Light Leather
    [783]   = 140,   -- Light Hide
    [2319]  = 110,   -- Medium Leather
    [4232]  = 345,   -- Medium Hide
    [4234]  = 244,   -- Heavy Leather
    [4235]  = 1226,  -- Heavy Hide
    [4304]  = 648,   -- Thick Leather
    [8169]  = 593,   -- Thick Hide
    [8170]  = 1943,  -- Rugged Leather
    [8171]  = 693,   -- Rugged Hide
    -- Bars, Stones & Engineering Parts
    [2840]  = 127,   -- Copper Bar
    [2841]  = 196,   -- Bronze Bar
    [2842]  = 527,   -- Silver Bar
    [3575]  = 334,   -- Iron Bar
    [3859]  = 924,   -- Steel Bar
    [3577]  = 1020,  -- Gold Bar
    [3860]  = 1159,  -- Mithril Bar
    [6037]  = 1834,  -- Truesilver Bar
    [12359] = 2470,  -- Thorium Bar
    [2835]  = 9,     -- Rough Stone
    [2836]  = 93,    -- Coarse Stone
    [2838]  = 366,   -- Heavy Stone
    [7912]  = 194,   -- Solid Stone
    [12365] = 409,   -- Dense Stone
    [4364]  = 91,    -- Coarse Blasting Powder
    [4377]  = 427,   -- Heavy Blasting Powder
    [10505] = 527,   -- Solid Blasting Powder
    [15992] = 829,   -- Dense Blasting Powder
    [4359]  = 160,   -- Handful of Copper Bolts
    [4371]  = 350,   -- Bronze Tube
    [4382]  = 600,   -- Bronze Framework
    [10559] = 1200,  -- Mithril Tube
    [10560] = 1200,  -- Unstable Trigger
    [10561] = 1800,  -- Mithril Casing
    [15994] = 2600,  -- Thorium Widget
    [16000] = 3200,  -- Thorium Tube
    [1210]  = 292,   -- Shadowgem
    [1705]  = 630,   -- Lesser Moonstone
    [3864]  = 1060,  -- Citrine
    [7909]  = 1565,  -- Aquamarine
    [7910]  = 6004,  -- Star Ruby
    -- Cooking Fish
    [6291]  = 44,    -- Raw Brilliant Smallfish
    [6289]  = 5,     -- Raw Longjaw Mud Snapper
    [6308]  = 19,    -- Raw Bristle Whisker Catfish
    [8365]  = 91,    -- Raw Mithril Head Trout
    [4603]  = 57,    -- Raw Spotted Yellowtail
    [13759] = 339,   -- Raw Nightfin Snapper
    [13760] = 363,   -- Raw Sunscale Salmon
    [13893] = 2485,  -- Large Raw Mightfish
    -- Cooking Meats / Eggs / Clams
    [2672]  = 102,   -- Stringy Wolf Meat
    [769]   = 104,   -- Chunk of Boar Meat
    [2673]  = 100,   -- Coyote Meat
    [3173]  = 39,    -- Bear Meat
    [2251]  = 40,    -- Gooey Spider Leg
    [5503]  = 80,    -- Clam Meat
    [1015]  = 120,   -- Lean Wolf Flank
    [3730]  = 140,   -- Big Bear Meat
    [12037] = 270,   -- Mystery Meat
    [3685]  = 109,   -- Raptor Egg
    [12184] = 307,   -- Raptor Flesh
    [12203] = 296,   -- Red Wolf Meat
    [12202] = 600,   -- Tiger Meat
    [12204] = 775,   -- Heavy Kodo Meat
    [12205] = 271,   -- White Spider Meat
    [12208] = 278,   -- Tender Wolf Meat
    [12207] = 1434,  -- Giant Egg
    [7974]  = 91,    -- Zesty Clam Meat
}

function Prof:FormatCopper(c)
    c = math.floor((c or 0) + 0.5)
    if c <= 0 then return "0c" end
    local g = math.floor(c / 10000)
    local s = math.floor((c % 10000) / 100)
    local cp = c % 100
    if g > 0 then
        return (s > 0) and string.format("%dg %ds", g, s) or string.format("%dg", g)
    elseif s > 0 then
        return (cp > 0 and s < 10) and string.format("%ds %dc", s, cp) or string.format("%ds", s)
    end
    return string.format("%dc", cp)
end

-- Query live AH price in copper + source tag ("Vendor" | "TSM" | "Auctionator" | "Est.")
function Prof:GetItemPrice(itemId, vendorCost)
    if vendorCost and vendorCost > 0 then
        return vendorCost, "Vendor"
    end
    itemId = tonumber(itemId)
    if not itemId then return 0, "Est." end

    -- 1. TradeSkillMaster live price
    local tsm = _G.TSM_API
    if tsm and type(tsm.GetCustomPriceValue) == "function" then
        local itemStr = "i:" .. tostring(itemId)
        local sources = { "min(dbminbuyout, dbmarket)", "dbmarket", "dbregionmarketavg", "dbregionhistorical" }
        for _, src in ipairs(sources) do
            local ok, val = pcall(tsm.GetCustomPriceValue, src, itemStr)
            if ok and type(val) == "number" and val > 0 then
                return val, "TSM"
            end
        end
    end

    -- 2. Auctionator live price
    local auc = _G.Auctionator
    if auc and auc.API and auc.API.v1 and type(auc.API.v1.GetAuctionPriceByItemID) == "function" then
        local ok, val = pcall(auc.API.v1.GetAuctionPriceByItemID, "SharpiesLevelingGuide", itemId)
        if ok and type(val) == "number" and val > 0 then
            return val, "Auctionator"
        end
    end

    -- 3. Standalone fallback baseline
    return self.DefaultCosts[itemId] or 500, "Est."
end

-- Evaluate a single candidate recipe option for a bracket [fromSkill -> toSkill]
function Prof:EvaluateOption(opt, fromSkill, toSkill, curSkill, faction)
    if opt.faction and opt.faction ~= faction then
        return nil
    end
    local span = math.max(1, toSkill - fromSkill)
    local startAt = math.max(fromSkill, curSkill)
    local remPts = math.max(0, toSkill - startAt)
    local baseCrafts = opt.crafts or span
    local needCrafts = (remPts <= 0) and baseCrafts or math.max(1, math.ceil(baseCrafts * (remPts / span)))

    local buyCost, fullCost = 0, 0
    local primarySrc = nil
    local matDetails = {}

    for _, mat in ipairs(opt.mats or {}) do
        local qty = math.max(1, math.ceil((mat.perCraft or 1) * needCrafts))
        local have = SLG.GetItemCount(mat.itemId, true) or 0
        local missing = math.max(0, qty - have)
        local unitPrice, src = self:GetItemPrice(mat.itemId, mat.vendorCost)
        if src == "TSM" or src == "Auctionator" then
            primarySrc = src
        elseif not primarySrc then
            primarySrc = src
        end
        buyCost = buyCost + missing * unitPrice
        fullCost = fullCost + qty * unitPrice
        table.insert(matDetails, {
            itemId = mat.itemId,
            name = mat.name,
            qty = qty,
            have = have,
            missing = missing,
            unitPrice = unitPrice,
            vendorCost = mat.vendorCost,
        })
    end

    -- Include one-time vendor recipe scroll cost if specified (only when you don't own the recipe / haven't passed bracket)
    local recipeFee = (remPts > 0 and opt.recipeCost) or 0
    return {
        opt = opt,
        needCrafts = needCrafts,
        buyCost = buyCost + recipeFee,
        fullCost = fullCost + recipeFee,
        src = primarySrc or "Est.",
        mats = matDetails,
    }
end

-- Build live steps for a dynamic profession guide definition
function Prof:CompileGuide(def)
    local faction = SLG:GetPlayerFaction()
    local curSkill = SLG:GetProfessionSkill(def.profName)
    local steps = {}
    local totalEstCost = 0
    local liveSource = nil

    for _, entry in ipairs(def.entries or {}) do
        if entry.kind == "step" then
            -- Static step (trainers, books, Artisan unlock quests)
            if not entry.faction or entry.faction == faction then
                table.insert(steps, entry.step)
            end
        elseif entry.kind == "bracket" then
            local fromS = entry.fromSkill or 1
            local toS = entry.toSkill or 75
            local scored = {}
            for idx, opt in ipairs(entry.options or {}) do
                local res = self:EvaluateOption(opt, fromS, toS, curSkill, faction)
                if res then
                    res._ord = idx
                    table.insert(scored, res)
                end
            end
            table.sort(scored, function(a, b)
                if a.buyCost ~= b.buyCost then return a.buyCost < b.buyCost end
                if a.fullCost ~= b.fullCost then return a.fullCost < b.fullCost end
                return a._ord < b._ord
            end)

            local best = scored[1]
            local runner = scored[2]
            if best then
                local opt = best.opt
                if curSkill < toS then
                    totalEstCost = totalEstCost + best.buyCost
                end
                if best.src == "TSM" or best.src == "Auctionator" then
                    liveSource = best.src
                end

                -- Optional vendor recipe pickup step (faction-matched vendor if the winning option needs one)
                local vendor = opt.vendor
                if vendor and vendor[faction] then vendor = vendor[faction] end
                if vendor and vendor.zone and curSkill < toS then
                    local vNotes = {
                        string.format("Buy |cSLG_LOOT_%s|r from |cSLG_NPC_%s|r%s.",
                            opt.recipeItem or ("Recipe: " .. opt.name),
                            vendor.npc,
                            vendor.note and (" (" .. vendor.note .. ")") or "")
                    }
                    local vActions = {}
                    if opt.recipeItemId then
                        table.insert(vActions, {
                            type = "collect",
                            itemId = opt.recipeItemId,
                            count = 1,
                            includeBank = true,
                            prof = def.profName,
                            untilSkill = toS,
                            fromSkill = fromS,
                            isVendor = true,
                            vendorCost = opt.recipeCost or 0,
                            vendorNpc = vendor.npc,
                            vendorZone = vendor.zone,
                            text = opt.recipeItem or ("Buy " .. opt.name .. " recipe"),
                        })
                    else
                        table.insert(vActions, {
                            type = "skill",
                            prof = def.profName,
                            level = math.min(toS, math.max(fromS + 1, curSkill + 1)),
                            text = "Learn " .. (opt.recipeItem or opt.name) .. " (or click to check off)",
                        })
                    end
                    table.insert(steps, {
                        target = vendor.npc,
                        notes = vNotes,
                        waypoints = { { zone = vendor.zone, x = vendor.x, y = vendor.y } },
                        actions = vActions,
                    })
                end

                -- Build live cost summary & runner-up line
                local priceTag
                if best.buyCost <= 0 then
                    priceTag = string.format("|cSLG_OBJ_FREE IN BAGS/BANK:|r %s (0c to buy for ~%d crafts!)", opt.name, best.needCrafts)
                else
                    priceTag = string.format("|cSLG_OBJ_CHEAPEST (%s):|r %s (~%s for ~%d crafts)",
                        best.src, opt.name, self:FormatCopper(best.buyCost), best.needCrafts)
                end
                if runner then
                    priceTag = priceTag .. string.format("\nAlt: %s (~%s)", runner.opt.name, self:FormatCopper(runner.buyCost))
                end

                local notes = {}
                if entry.headerNote then table.insert(notes, entry.headerNote) end
                table.insert(notes, priceTag)
                if opt.tip then table.insert(notes, opt.tip) end

                local actions = {}
                for _, md in ipairs(best.mats) do
                    table.insert(actions, {
                        type = "collect",
                        itemId = md.itemId,
                        count = md.qty,
                        includeBank = true,
                        prof = def.profName,
                        untilSkill = toS,
                        fromSkill = fromS,
                        isVendor = (md.vendorCost and md.vendorCost > 0) and true or false,
                        vendorCost = md.vendorCost,
                        text = md.name,
                    })
                end
                table.insert(actions, {
                    type = "skill",
                    prof = def.profName,
                    level = toS,
                    text = string.format("Craft %s to %s %d", opt.name, def.profName, toS),
                })

                table.insert(steps, {
                    notes = notes,
                    actions = actions,
                })
            end
        end
    end

    def._lastCost = totalEstCost
    def._lastPriceSource = liveSource or "Est."
    return steps
end

function Prof:RegisterDynamicGuide(def)
    def.pack = "professions"
    def.isDynamicProf = true
    def.buildSteps = function(g)
        return Prof:CompileGuide(g)
    end
    table.insert(self.Guides, def)
    SLG:RegisterGuide(def)
end

function Prof:RefreshAll(announce)
    for _, g in ipairs(self.Guides) do
        g._dirty = true
    end
    local Engine = SLG.Engine
    if Engine and Engine.currentGuide and Engine.currentGuide.isDynamicProf then
        local g = Engine.currentGuide
        g.steps = g:buildSteps() or {}
        g._dirty = nil
        Engine.stepIdx = 1
        Engine:Evaluate(true)
        if announce then
            SLG:Print(string.format("Re-priced |cff00ff00%s|r (%s · est. remaining: |cffffff00%s|r).",
                g.name, g._lastPriceSource or "Est.", self:FormatCopper(g._lastCost or 0)))
        end
    elseif announce then
        SLG:Print("Profession AH prices refreshed for all dynamic guides.")
    end
    if SLG.UI and SLG.UI.menu and SLG.UI.menu:IsShown() then
        SLG.UI:RebuildChapterList()
    end
    if SLG.UI and SLG.UI.shopFrame and SLG.UI.shopFrame:IsShown() then
        SLG.UI:RefreshShoppingList()
    end
end

-- ============================================================================
-- Profession Shopping List Aggregator (works for ALL 12 dynamic & static guides)
-- scope = "all" (current skill -> 300) | "next" (current/next skill bracket only)
-- ============================================================================
function Prof:BuildShoppingList(guide, scope)
    scope = (scope == "next") and "next" or "all"
    local out = {
        guide = guide,
        profName = guide and guide.profName or "Profession",
        curSkill = 0,
        maxRank = 300,
        scope = scope,
        ahItems = {},
        vendorItems = {},
        totalNeedCount = 0,
        totalMissingCount = 0,
        ahCost = 0,
        vendorCost = 0,
        totalCost = 0,
        priceSource = "Est.",
        bracketLabel = nil,
    }
    if not guide or guide.pack ~= "professions" then return out end

    -- Ensure dynamic guides are compiled before aggregating
    if guide.isDynamicProf and (guide._dirty or not guide.steps or #guide.steps == 0) and guide.buildSteps then
        guide.steps = guide:buildSteps() or {}
        guide._dirty = nil
    end

    local faction = SLG:GetPlayerFaction()
    local curSkill, maxRank = SLG:GetProfessionSkill(guide.profName)
    out.curSkill = curSkill or 0
    out.maxRank = math.max(maxRank or 0, 300)

    -- Determine bracket cap when scope == "next"
    local targetUntil = nil
    if scope == "next" then
        for _, st in ipairs(guide.steps or {}) do
            if not st.faction or st.faction == faction then
                for _, act in ipairs(st.actions or {}) do
                    if act.type == "collect" and act.itemId and (not act.untilSkill or out.curSkill < act.untilSkill) then
                        local u = act.untilSkill or 300
                        if not targetUntil or u < targetUntil then
                            targetUntil = u
                        end
                    end
                end
            end
        end
        if targetUntil then
            out.bracketLabel = string.format("%d-%d", math.max(1, out.curSkill), targetUntil)
        end
    end

    local byId = {}
    local order = {}
    local seenLiveSrc = nil

    for _, st in ipairs(guide.steps or {}) do
        if not st.faction or st.faction == faction then
            for _, act in ipairs(st.actions or {}) do
                if act.type == "collect" and act.itemId then
                    local untilS = act.untilSkill
                    local stillNeeded = (not untilS) or (out.curSkill < untilS)
                    if stillNeeded and (not targetUntil or not untilS or untilS <= targetUntil) then
                        local id = tonumber(act.itemId)
                        if id then
                            local qty = math.max(1, math.floor((act.count or 1) + 0.5))
                            local vendorUnit = act.vendorCost
                            if (not vendorUnit or vendorUnit <= 0) and self.VendorItems[id] then
                                vendorUnit = self.VendorItems[id]
                            end
                            local isVendor = (act.isVendor == true) or (vendorUnit and vendorUnit > 0)
                            local entry = byId[id]
                            if not entry then
                                local unitPrice, src = self:GetItemPrice(id, isVendor and vendorUnit or nil)
                                if src == "TSM" or src == "Auctionator" then seenLiveSrc = src end
                                local itemName = act.text
                                if (not itemName or itemName == "") and SLG.GetItemInfo then
                                    itemName = SLG.GetItemInfo(id)
                                end
                                entry = {
                                    itemId = id,
                                    name = itemName or ("Item #" .. tostring(id)),
                                    need = 0,
                                    have = SLG.GetItemCount(id, true) or 0,
                                    missing = 0,
                                    unitPrice = unitPrice or 0,
                                    src = isVendor and "Vendor" or (src or "Est."),
                                    isVendor = isVendor and true or false,
                                    vendorNpc = act.vendorNpc,
                                    vendorZone = act.vendorZone,
                                    minUntil = untilS or 300,
                                }
                                byId[id] = entry
                                table.insert(order, entry)
                            end
                            entry.need = entry.need + qty
                            if isVendor then entry.isVendor = true; entry.src = "Vendor" end
                            if act.vendorNpc and not entry.vendorNpc then
                                entry.vendorNpc = act.vendorNpc
                                entry.vendorZone = act.vendorZone
                            end
                            if untilS and untilS < entry.minUntil then entry.minUntil = untilS end
                        end
                    end
                end
            end
        end
    end

    for _, e in ipairs(order) do
        e.missing = math.max(0, e.need - e.have)
        e.totalCost = e.missing * (e.unitPrice or 0)
        out.totalNeedCount = out.totalNeedCount + 1
        if e.missing > 0 then
            out.totalMissingCount = out.totalMissingCount + 1
        end
        if e.isVendor then
            out.vendorCost = out.vendorCost + e.totalCost
            table.insert(out.vendorItems, e)
        else
            out.ahCost = out.ahCost + e.totalCost
            table.insert(out.ahItems, e)
        end
    end

    out.totalCost = out.ahCost + out.vendorCost
    out.priceSource = seenLiveSrc or (guide._lastPriceSource or "Est.")
    return out
end

-- Build a clean copyable shopping string (plain checklist + Auctionator/TSM-friendly AH lines)
function Prof:BuildExportText(list, onlyMissing)
    if not list then return "" end
    local lines = {}
    local title = string.format("== %s Shopping List (%s) ==",
        list.profName or "Profession",
        list.scope == "next" and ("Next: " .. (list.bracketLabel or "Current")) or (tostring(list.curSkill or 0) .. " -> 300"))
    table.insert(lines, title)

    local function appendSection(heading, items)
        local sec = {}
        for _, it in ipairs(items or {}) do
            local qty = onlyMissing and it.missing or it.need
            if qty > 0 then
                table.insert(sec, string.format("%dx %s", qty, it.name))
            end
        end
        if #sec > 0 then
            table.insert(lines, "")
            table.insert(lines, heading)
            for _, l in ipairs(sec) do table.insert(lines, l) end
        end
    end

    appendSection("[Auction House]", list.ahItems)
    appendSection("[Vendor / Recipes]", list.vendorItems)

    if list.totalCost and list.totalCost > 0 then
        table.insert(lines, "")
        table.insert(lines, string.format("Est. remaining cost: %s (%s)", self:FormatCopper(list.totalCost), list.priceSource or "Est."))
    end
    return table.concat(lines, "\n")
end
