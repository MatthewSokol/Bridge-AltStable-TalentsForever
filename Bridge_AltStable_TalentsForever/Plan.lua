-- Each alt's Talents Forever plan, its real talents from AltStable's Roster, and how the two compare.
-- Read-only: every table handed to Talents Forever's own functions is a copy, since some of them
-- (FixOrder, Encode) rewrite the plan they are given.
local _, ns = ...

local function TF() return _G.TalentsForeverBook end
local function Data() return _G.TalentsForeverBookData end

local function Points(p)
    local n = 0
    for _, row in ipairs(p and p.ranks or {}) do for _, r in ipairs(row) do n = n + (tonumber(r) or 0) end end
    return n
end
ns.Points = Points

function ns.CopyPlan(p)
    local c = { cls = p.cls, level = p.level, ranks = {}, order = {}, orderKnown = p.orderKnown, cv = p.cv }
    for ti, row in ipairs(p.ranks or {}) do c.ranks[ti] = {}; for i, r in ipairs(row) do c.ranks[ti][i] = r end end
    for k, o in ipairs(p.order or {}) do c.order[k] = { o[1], o[2] } end
    return c
end

-- The plan a character keeps open for its own class (cf, "WARRIOR"), with its name and how many
-- plans that class has. nil when Talents Forever has none with any points.
function ns.PlanFor(guid, cf)
    local db = _G.TalentsForeverBookDB
    local cd = type(db) == "table" and type(db.chars) == "table" and db.chars[guid]
    if type(cd) ~= "table" or not cf then return nil end
    local p = (type(cd.plan) == "table" and cd.plan.cls == cf) and cd.plan
        or (type(cd.plans) == "table" and cd.plans[cf]) or nil
    if type(p) ~= "table" or type(p.ranks) ~= "table" or Points(p) == 0 then return nil end
    local shelf = type(cd.shelf) == "table" and type(cd.shelf[cf]) == "table" and cd.shelf[cf] or {}
    local name = type(cd.planNames) == "table" and cd.planNames[cf] or "Plan 1"
    local D = Data()
    -- Saved by an older Talents Forever: its talents are in an old order until the alt logs in.
    local stale = D and D.codeVersion and (p.cv or "7") ~= D.codeVersion or false
    return { plan = p, name = name, count = 1 + #shelf, stale = stale, guid = guid }
end

-- The alt's real talents as Talents Forever ranks, decoded from the build AltStable's Roster
-- saved, and the level it was read at. nil when the Roster isn't loaded or never read them.
function ns.RealFor(guid, cf)
    local T = AltStable and AltStable.RosterPlugin and AltStable.RosterPlugin.Talents
    local tf = TF()
    if not (T and T.Get and tf and tf.DecodeBlizzard and cf) then return nil end
    local e = T.Get(guid)
    local s = e and type(e.specs) == "table" and e.specs[e.active]
    if not (s and type(s.build) == "string") then return nil end
    local ok, p = pcall(tf.DecodeBlizzard, s.build, cf)
    if not ok or type(p) ~= "table" then return nil end
    return { ranks = p.ranks, level = tonumber(e.lv) }
end

local function TalentName(cf, ti, i)
    local D = Data()
    local t = D and D.classes[cf] and D.classes[cf].trees[ti] and D.classes[cf].trees[ti].talents[i]
    return t and t.name or "?"
end
function ns.TreeNames(cf)
    local D = Data()
    local out = {}
    for ti, tree in ipairs(D and D.classes[cf] and D.classes[cf].trees or {}) do out[ti] = tree.name end
    return out
end

-- Compares a plan with the real talents at `level`. Returns a table:
--   kind  "ok" (every point follows the plan), "spend" (free points the plan has a place for),
--         "off" (points the plan doesn't have), "unread" (no real talents), "stale" (old plan)
--   free  points not spent yet; next = { name, rank, max } for the next talent in the plan's order
function ns.Compare(entry, real, level)
    local p = entry.plan
    if entry.stale then return { kind = "stale" } end
    if not real then return { kind = "unread" } end
    local out = { kind = "ok", spent = Points(real) }
    for ti, row in ipairs(real.ranks) do
        for i, r in ipairs(row) do
            local want = p.ranks[ti] and p.ranks[ti][i] or 0
            if r > want then out.kind = "off"; out.offName = TalentName(p.cls, ti, i); return out end
        end
    end
    out.free = math.max(0, math.min(51, (tonumber(level) or 0) - 9) - out.spent)
    -- The next point: the first in the plan's order the alt doesn't have yet.
    local tf = TF()
    local order = (tf and tf.FixOrder) and tf.FixOrder(ns.CopyPlan(p)) or {}
    local seen = {}
    for _, o in ipairs(order) do
        local k = o[1] .. ":" .. o[2]
        seen[k] = (seen[k] or 0) + 1
        local have = real.ranks[o[1]] and real.ranks[o[1]][o[2]] or 0
        if seen[k] > have then
            local D = Data()
            local t = D.classes[p.cls].trees[o[1]].talents[o[2]]
            out.next = { name = t.name, rank = seen[k], max = t.max }
            break
        end
    end
    if out.free > 0 and out.next then out.kind = "spend" end
    return out
end
