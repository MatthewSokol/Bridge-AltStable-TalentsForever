-- The demo tour's made-up alts (/astf demo, Tour.lua runs the steps). Four alts with Talents Forever
-- plans, drawn by AltStable's real window. They exist in memory only: added to AltStableDB while the
-- tour runs, your own characters hidden from the window meanwhile, and all of it undone on End tour,
-- /reload and logout, before the game saves anything. While it runs, AltStable sends nothing to your
-- other accounts (its sync would carry the made-up alts) and Talents Forever's Load it is refused.
local _, ns = ...

local GUID = "Player-0-DE00000%d"
local swaps = {}

-- Replace t[k] for the tour. Each replacement passes through to the original once ns.demo is
-- off, so one left behind (another addon wrapped it after us) does nothing.
local function Swap(t, k, fn)
    if type(t) ~= "table" or t[k] == nil then return end
    local orig = t[k]
    local wrapped = function(...) return fn(orig, ...) end
    swaps[#swaps + 1] = { t = t, k = k, orig = orig, fn = wrapped }
    t[k] = wrapped
end
local function Unswap()
    for i = #swaps, 1, -1 do
        local s = swaps[i]
        if s.t[s.k] == s.fn then s.t[s.k] = s.orig end
    end
    wipe(swaps)
end

local function ClassName(cf)
    return (LOCALIZED_CLASS_NAMES_MALE and LOCALIZED_CLASS_NAMES_MALE[cf]) or cf:sub(1, 1) .. cf:sub(2):lower()
end

-- A class's #1 popular build from Talents Forever's own list: a real build, nobody's plan.
local function PopularPlan(tf, cf)
    local pop = tf.Popular and tf.Popular(cf)
    local b = pop and pop.top and pop.top[1]
    local ok, p = pcall(tf.Decode, b and b.code)
    if ok and type(p) == "table" and p.cls == cf and ns.Points(p) > 0 then return p end
end

-- The first n points of the plan, in its levelling order.
local function FirstPoints(p, order, n)
    local r = {}
    for ti, row in ipairs(p.ranks) do r[ti] = {}; for i in ipairs(row) do r[ti][i] = 0 end end
    for k = 1, math.min(n, #order) do local o = order[k]; r[o[1]][o[2]] = r[o[1]][o[2]] + 1 end
    return r
end

local function Spec(cf, ranks, lv)
    local names, out, best, top = ns.TreeNames(cf), { pts = {}, trees = {}, lv = lv }, nil, 0
    for ti = 1, 3 do
        local n = 0
        for _, v in ipairs(ranks[ti] or {}) do n = n + v end
        out.pts[ti], out.trees[ti] = n, names[ti] or "?"
        if n > top then best, top = ti, n end
    end
    out.name = best and out.trees[best]
    return out
end

-- The four alts: your own class on plan (the one the tour opens), one with points to spend,
-- one off plan, one with no plan at all.
local KINDS = {
    { kind = "ok", lv = 60, prefix = "Demo", plan = "Raid plan", money = 1843000 },
    { kind = "spend", lv = 40, prefix = "Sample", plan = "Levelling plan", money = 271500 },
    { kind = "off", lv = 60, prefix = "Demo", plan = "Dungeon plan", money = 956000 },
    { kind = "none", lv = 24, prefix = "Sample", money = 38250 },
}
local POOL = { "WARRIOR", "MAGE", "PRIEST", "ROGUE", "HUNTER", "DRUID", "WARLOCK" }

local function Record(template, guid, name, cf, lv, money)
    local c = {}
    for k, v in pairs(template or {}) do
        -- Your own character's gear, bank, looks and talents stay out; plain fields come along.
        if type(v) ~= "table" and not k:find("^gear") and not k:find("^bank") and not k:find("^legacy")
            and not k:find("look") and not k:find("^drawn") and k ~= "displayid" then c[k] = v end
    end
    c.guid, c.name, c.class, c.level, c.money = guid, name, cf, lv, money
    c.guild, c.zone, c.lastUpdate, c.xpPercent = nil, "Testrealm Square", time() - 3600, lv < 60 and 40 or nil
    c.played, c.playedLevel = lv * 9000, 7200
    return c
end

function ns.BuildDemoAlts()
    local tf = _G.TalentsForeverBook
    local mine = select(2, UnitClass("player"))
    local classes, alts = { mine }, {}
    for _, cf in ipairs(POOL) do if cf ~= mine and #classes < 4 then classes[#classes + 1] = cf end end
    local template = AltStableDB and AltStableDB[UnitGUID("player")]
    for n, k in ipairs(KINDS) do
        local cf = classes[n]
        local a = { guid = GUID:format(n), kind = k.kind, cls = cf, lv = k.lv }
        a.rec = Record(template, a.guid, k.prefix .. " " .. ClassName(cf), cf, k.lv, k.money)
        local p = k.plan and PopularPlan(tf, cf)
        if p then
            local order = tf.FixOrder(ns.CopyPlan(p))
            local real = FirstPoints(p, order, k.kind == "spend" and (k.lv - 9 - 3) or (k.kind == "off" and 50 or #order))
            if k.kind == "off" then -- one point the plan doesn't have
                for ti, row in ipairs(p.ranks) do
                    for i, r in ipairs(row) do if r == 0 and real[ti][i] == 0 then real[ti][i] = 1; break end end
                    if ns.Points({ ranks = real }) > 50 then break end
                end
            end
            a.entry = { plan = p, name = k.plan, count = 1, stale = false }
            a.real = { ranks = real, level = k.lv }
        end
        a.spec = Spec(cf, a.real and a.real.ranks or {}, k.lv)
        alts[n] = a
    end
    return alts
end

function ns.IsDemoChar(char)
    return ns.demo and char and ns.demo.byGuid[char.guid] ~= nil or false
end

-- Puts the made-up alts in; nil and a reason when something the tour needs is missing.
function ns.DemoDataOn()
    local tf = _G.TalentsForeverBook
    if not (AltStable and AltStable.RenderRow and type(AltStableDB) == "table") then return nil, "AltStable isn't loaded." end
    if not (tf and tf.Popular and tf.Decode and tf.FixOrder) then return nil, "Talents Forever isn't loaded." end
    if not AltStable.TalentSpec then return nil, "AltStable's Roster module is off: turn it on in AltStable's Options." end
    local alts = ns.BuildDemoAlts()
    local d = { alts = alts, byGuid = {} }
    for _, a in ipairs(alts) do d.byGuid[a.guid] = a end
    ns.demo = d
    for _, a in ipairs(alts) do AltStableDB[a.guid] = a.rec end
    Swap(ns, "PlanFor", function(orig, guid, cf) local a = ns.demo and ns.demo.byGuid[guid]; if a then return a.entry end return orig(guid, cf) end)
    Swap(ns, "RealFor", function(orig, guid, cf) local a = ns.demo and ns.demo.byGuid[guid]; if a then return a.real end return orig(guid, cf) end)
    Swap(AltStable, "TalentSpec", function(orig, guid) local a = ns.demo and ns.demo.byGuid[guid]; if a then return a.spec end return orig(guid) end)
    Swap(AltStable, "IsCharacterHidden", function(orig, guid) if ns.demo and not ns.demo.byGuid[guid] then return true end return orig(guid) end)
    Swap(AltStable, "LiveSyncOn", function(orig) if ns.demo then return false end return orig() end)
    -- AltStable's sync uses its own "ALTSTABLE" prefix; nothing goes out under it during the tour.
    Swap(ChatThrottleLib, "SendAddonMessage", function(orig, self, prio, prefix, ...) if ns.demo and prefix == "ALTSTABLE" then return end return orig(self, prio, prefix, ...) end)
    -- AltStable answers sync requests through C_ChatInfo directly, so CTL alone is not enough. Not a
    -- protected function, and DemoDataOff puts the original back.
    Swap(C_ChatInfo, "SendAddonMessage", function(orig, prefix, ...) if ns.demo and prefix == "ALTSTABLE" then return end return orig(prefix, ...) end)
    local refuse = function(orig, ...) if ns.demo then ns.Print("Load it is off during the tour: these plans are made up.") return false end return orig(...) end
    Swap(tf, "TrialKeep", refuse)
    Swap(tf, "LoadOver", refuse)
    return d
end

function ns.DemoDataOff()
    if not ns.demo then return end
    for guid in pairs(ns.demo.byGuid) do if type(AltStableDB) == "table" then AltStableDB[guid] = nil end end
    ns.demo = nil
    Unswap()
    local tf = _G.TalentsForeverBook
    if tf and tf.trial and tf.TrialBack then tf.TrialBack() end
    ns.selfRender = true; if AltStable and AltStable.RefreshSheet then pcall(AltStable.RefreshSheet) end; ns.selfRender = nil
end

-- Before the game saves: PLAYER_LEAVING_WORLD comes before PLAYER_LOGOUT, on logout and /reload alike.
local ev = CreateFrame("Frame")
ev:RegisterEvent("PLAYER_LEAVING_WORLD")
ev:RegisterEvent("PLAYER_LOGOUT")
ev:SetScript("OnEvent", function() if ns.DemoEnd then ns.DemoEnd(true) else ns.DemoDataOff() end end)
