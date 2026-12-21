-- What shows in AltStable: a status icon and plan lines on the Spec cell's tooltip, click to open
-- the plan in Talents Forever, shift-click to link it in chat, and the same two in the right-click
-- menu. Hooks only AltStable's own public functions, after they run.
local _, ns = ...

ns.problems = {}
local ICON = {
    ok = "|TInterface\\RaidFrame\\ReadyCheck-Ready:12|t",
    spend = "|TInterface\\RaidFrame\\ReadyCheck-Waiting:12|t",
    off = "|TInterface\\RaidFrame\\ReadyCheck-NotReady:12|t",
}
local STATUS = { ok = "|cff33ff99On plan|r", spend = "|cffffd100Points to spend|r", off = "|cffff5555Off plan|r",
    unread = "|cffaaaaaaTalents not read yet|r", stale = "|cffaaaaaaSaved by an older Talents Forever|r" }

local function Entry(char)
    return char and char.guid and ns.PlanFor(char.guid, char.class)
end

-- Outlines the alt's current talents over the plan Talents Forever shows: its footer then counts the points they
-- share, and those only the plan or only the alt has (the user chose this, 2026-12-22).
local function ShowNow(tf, entry, p)
    local real = entry.guid and ns.RealFor(entry.guid, p.cls)
    if real and tf.TryBuild then
        tf.TryBuild({ cls = p.cls, ranks = real.ranks, level = tonumber(real.level) or p.level }, "its talents now")
        ns.Print("The outlines are its talents now.")
    else
        ns.Print("AltStable hasn't read its talents yet: log in on it once to see them here.")
    end
end

function ns.OpenPlan(entry)
    local tf = _G.TalentsForeverBook
    -- Every way out says why in chat: a silent return looked like a dead click (2026-12-20 sitting).
    if not entry then ns.Print("No Talents Forever plan for this character.") return end
    if not (tf and tf.OpenLink and tf.Encode) then ns.Print("Talents Forever isn't ready: /astf status says why.") return end
    if entry.stale then ns.Print("Log in on that character once so Talents Forever updates its plan.") return end
    local p = ns.CopyPlan(entry.plan)
    -- Another class: Talents Forever outlines a build only over your own plan for the class it shows, which is
    -- usually empty, so the click looked like an empty page (2026-12-22). When your plan for that class has no
    -- points, the plan is loaded instead, through Talents Forever's own Load it (TF.TrialKeep): nothing of yours
    -- is lost, and the alt's plan fills the trees (the user chose this, 2026-12-22). When it has points, Load it
    -- would replace them, so the plan shows as outlines over yours and chat says so.
    local other = tf.plan and tf.plan.cls ~= p.cls
    local load, same = false, false
    if other then
        -- In the tour that would change your saved plans: the tour opens only your own class.
        if ns.demo then ns.Print("In the tour, only the alt of your own class opens in Talents Forever.") return end
        local cd = tf.CharDB and tf.CharDB()
        local mine = type(cd) == "table" and type(cd.plans) == "table" and cd.plans[p.cls]
        load = tf.TrialKeep and not (type(mine) == "table" and ns.Points(mine) > 0) or false
        same = not load and type(mine) == "table" and tf.SamePoints and tf.SamePoints(mine, p) or false
        if not load and tf.SetClass then tf.SetClass(p.cls) end
    elseif tf.plan and tf.SamePoints and p.cls ~= (UnitClassBase and UnitClassBase("player") or select(2, UnitClass("player"))) then
        same = tf.SamePoints(tf.plan, p) -- still on the class an earlier click loaded
    end
    -- Loaded on an earlier click: your plan for that class is this plan, so show it with its talents now.
    if same then
        local cls = p.cls:sub(1, 1) .. p.cls:sub(2):lower()
        ns.Print("Your " .. cls .. " plan in Talents Forever is already this plan.")
        if tf.UI and tf.UI.Show then pcall(tf.UI.Show) end
        ShowNow(tf, entry, p)
        if ns.Viewing then ns.Viewing() end
        return
    end
    local log = type(tf.log) == "table" and tf.log or {}
    local before = #log
    local ok, opened = pcall(function() return tf.OpenLink(tf.Encode(p)) end)
    if not ok then ns.Print("Talents Forever couldn't open the plan: " .. tostring(opened)) return end
    if not opened then ns.Print("Talents Forever couldn't read the plan.") return end
    -- Talents Forever keeps a failing listener's error only in its own log: show it, or the click looks dead.
    for k = before + 1, #log do
        if tostring(log[k]):find("LINK_OPENED", 1, true) then ns.Print("Talents Forever: " .. tostring(log[k])) end
    end
    local cls = p.cls:sub(1, 1) .. p.cls:sub(2):lower()
    if load then
        local kept = tf.trial and pcall(tf.TrialKeep)
        if kept and tf.plan and tf.plan.cls == p.cls then
            ns.Print("Loaded the plan as your " .. cls .. " plan in Talents Forever (yours had no points). Undo there takes you back to your own class.")
            ShowNow(tf, entry, p)
        else
            ns.Print("Talents Forever didn't load the plan: press its Load it to see it.")
        end
    elseif other then
        ns.Print("Your own " .. cls .. " plan has points, so this plan shows as outlines over it. Talents Forever's Load it would replace yours.")
    end
    if ns.Viewing then ns.Viewing() end
    ns.Log("basic", "Opened a " .. p.cls:lower() .. " plan in Talents Forever.")
end
function ns.LinkPlan(entry)
    local tf = _G.TalentsForeverBook
    if entry and tf and tf.InsertLink then tf.InsertLink(ns.CopyPlan(entry.plan)) end
end

local function TipLines(entry, cmp)
    if not entry then return { "|cffaaaaaaNo Talents Forever plan for this character.|r" } end
    local p, trees, parts = entry.plan, ns.TreeNames(entry.plan.cls), {}
    for ti, row in ipairs(p.ranks) do
        local n = 0
        for _, r in ipairs(row) do n = n + r end
        parts[ti] = (trees[ti] or "?") .. " " .. n
    end
    local lines = { "|cffffd100Talents Forever plan|r",
        { "Plan:", entry.name .. (entry.count > 1 and (" (1 of " .. entry.count .. ")") or "") },
        { "Points:", table.concat(parts, " \194\183 ") },
        { "Status:", STATUS[cmp.kind] } }
    if cmp.kind == "off" then lines[#lines + 1] = { "Not in the plan:", cmp.offName } end
    if cmp.free and cmp.free > 0 then lines[#lines + 1] = { "Free points:", tostring(cmp.free) } end
    if cmp.next then lines[#lines + 1] = { "Next:", cmp.next.name .. " " .. cmp.next.rank .. "/" .. cmp.next.max } end
    lines[#lines + 1] = "|cff33ff99Click: open in Talents Forever. Shift-click: link in chat.|r"
    return lines
end

local function OnClick(tip)
    local entry = tip.astfEntry
    ns.Log("verbose", "Spec cell clicked" .. (entry and "" or " (no plan)") .. ".")
    if not entry then return end
    if IsShiftKeyDown() then ns.LinkPlan(entry) else ns.OpenPlan(entry) end
end

local function Decorate(row, i, char)
    local tip, cell = row.cellTips and row.cellTips[i], row.cells and row.cells[i]
    local entry = Entry(char)
    -- Hook and set the entry before anything that can fail, so the click always works.
    if tip then
        tip.astfEntry = entry
        if not tip.astfHooked then
            tip.astfHooked = true
            tip:RegisterForClicks("LeftButtonUp")
            tip:HookScript("OnClick", OnClick)
        end
    end
    local cmp = entry and ns.Compare(entry, ns.RealFor(char.guid, char.class), char.level) or {}
    if cell and ICON[cmp.kind] then cell:SetText((cell:GetText() or "") .. " " .. ICON[cmp.kind]) end
    if not tip then return end
    -- AltStable shows cdLines under its own Spec lines; nothing else uses them on this cell.
    tip.cdLines = TipLines(entry, cmp)
end

local function AddMenuEntries(out, char)
    local entry = Entry(char)
    local why = (not entry and "No Talents Forever plan for this character.")
        or (entry.stale and "Log in on this character once so Talents Forever updates its plan.") or nil
    local at = #out -- just above Forget, the menu's last entry
    table.insert(out, at, { id = "astf_link", text = "Link plan in chat", disabled = why and true or nil, why = why })
    table.insert(out, at, { id = "astf_open", text = "Open plan in Talents Forever", disabled = why and true or nil, why = why })
end

function ns.Install()
    if not (AltStable and type(AltStable.RenderRow) == "function") then
        ns.problems[#ns.problems + 1] = "AltStable.RenderRow is missing: no plan on the Spec cell."
    else
        hooksecurefunc(AltStable, "RenderRow", function(row, char, _, columns)
            for i, col in ipairs(columns or {}) do
                if col.field == "talentSpec" then
                    local t0 = ns.LagStart and ns.LagStart()
                    local ok, err = pcall(Decorate, row, i, char)
                    if t0 then ns.LagRow(t0, not ok) end
                    if not ok then ns.Log("verbose", "Spec cell: " .. tostring(err)) end
                end
            end
        end)
    end
    local entries, invoke = AltStable and AltStable.CharacterMenuEntries, AltStable and AltStable.CharacterMenuInvoke
    if type(entries) ~= "function" or type(invoke) ~= "function" then
        ns.problems[#ns.problems + 1] = "AltStable's character menu is missing: no menu entries."
        return
    end
    AltStable.CharacterMenuEntries = function(char)
        local out = entries(char)
        if type(out) == "table" and #out > 0 then pcall(AddMenuEntries, out, char) end
        return out
    end
    AltStable.CharacterMenuInvoke = function(id, char)
        -- The tour's alts are made up: AltStable's own actions (forget, hide, favourite) would save them.
        if ns.IsDemoChar and ns.IsDemoChar(char) and id ~= "astf_open" and id ~= "astf_link" then
            ns.Print("Not on the tour's made-up alts.") return true
        end
        if id == "astf_open" then ns.OpenPlan(Entry(char)) return true end
        if id == "astf_link" then ns.LinkPlan(Entry(char)) return true end
        return invoke(id, char)
    end
end
