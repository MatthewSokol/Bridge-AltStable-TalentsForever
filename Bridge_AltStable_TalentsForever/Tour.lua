-- The demo tour: /astf demo walks through the bridge on four made-up alts (Demo.lua) in AltStable's
-- real window. A small panel beside the window has each step's lines, Back, Next and End tour; the
-- same lines go to chat. A DEMO label sits on AltStable's window while the tour runs.
local _, ns = ...

local function Alt(kind) for _, a in ipairs(ns.demo and ns.demo.alts or {}) do if a.kind == kind then return a end end end
local function Name(kind) local a = Alt(kind); return a and a.rec.name or "?" end

local function ShowSheet()
    if not (AltStableSheet and AltStableSheet:IsShown()) and AltStable.ShowSheet then AltStable.ShowSheet() end
    if AltStable._OpenSection then pcall(AltStable._OpenSection, "summary") end
    if AltStable.RefreshSheet then pcall(AltStable.RefreshSheet) end
end

local STEPS = {
    { id = "marks", run = ShowSheet, lines = function() return {
        "These four alts are made up. The mark after each Spec says how its talents compare with its Talents Forever plan:",
        "green check: on plan. Yellow question mark: points to spend. Red cross: a point the plan doesn't have.",
        Name("none") .. " has no plan, so no mark." } end },
    { id = "tooltip", run = ShowSheet, lines = function() return {
        "Hover " .. Name("spend") .. "'s Spec cell.",
        "The tooltip shows the plan, its points per tree, the free points and the next talent to take." } end },
    { id = "open", run = function() ShowSheet(); local a = Alt("ok"); if a and a.entry then ns.OpenPlan(a.entry) end end,
      lines = function() return {
        "Clicking " .. Name("ok") .. "'s Spec cell opens its plan in Talents Forever, outlined in gold next to yours.",
        "Stop takes the outline off. Load it is off in the tour: these plans are made up." } end },
    { id = "menu", run = ShowSheet, lines = function() return {
        "Right-click an alt: Open plan in Talents Forever and Link plan in chat sit above Forget.",
        "Shift-click a Spec cell to put a link to the plan in the chat box." } end },
    { id = "done", run = ShowSheet, lines = function() return {
        "That's the tour. For real: open AltStable (/alts), Account Summary.",
        "An alt shows its mark once it has a Talents Forever plan and you've logged in on it with AltStable's Roster on.",
        "/astf demo replays this tour." } end },
}

local panel, marker, step
local function Marker()
    if not marker and AltStableSheet then
        marker = CreateFrame("Frame", nil, AltStableSheet)
        marker:SetSize(80, 20); marker:SetPoint("TOP", 0, -4); marker:SetFrameLevel(AltStableSheet:GetFrameLevel() + 50)
        local t = marker:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
        t:SetPoint("CENTER"); t:SetText("|cffff3333DEMO|r")
    end
    return marker
end

local function Button(text, x, fn)
    local b = CreateFrame("Button", nil, panel, "UIPanelButtonTemplate")
    b:SetSize(72, 22); b:SetPoint("BOTTOMLEFT", x, 10); b:SetText(text); b:SetScript("OnClick", fn)
    return b
end
local function Panel()
    if panel then return panel end
    panel = CreateFrame("Frame", "BridgeAltStableTFTour", UIParent, "BackdropTemplate")
    panel:SetSize(300, 150); panel:SetFrameStrata("DIALOG"); panel:SetClampedToScreen(true)
    panel:SetBackdrop({ bgFile = "Interface\\Buttons\\WHITE8x8", edgeFile = "Interface\\Tooltips\\UI-Tooltip-Border", edgeSize = 14,
        insets = { left = 3, right = 3, top = 3, bottom = 3 } })
    panel:SetBackdropColor(0.05, 0.05, 0.08, 0.95)
    panel:EnableMouse(true); panel:SetMovable(true); panel:RegisterForDrag("LeftButton")
    panel:SetScript("OnDragStart", panel.StartMoving)
    panel:SetScript("OnDragStop", function(f) f:StopMovingOrSizing(); f.moved = true end)
    panel.title = panel:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    panel.title:SetPoint("TOPLEFT", 12, -10); panel.title:SetText("AltStable + Talents Forever tour")
    panel.count = panel:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall"); panel.count:SetPoint("TOPRIGHT", -12, -11)
    panel.text = panel:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    panel.text:SetPoint("TOPLEFT", 12, -30); panel.text:SetWidth(276); panel.text:SetJustifyH("LEFT")
    Button("Back", 10, function() ns.DemoGo(step - 1) end)
    Button("Next", 86, function() ns.DemoGo(step + 1) end)
    local e = Button("End tour", 0, function() ns.DemoEnd() end); e:ClearAllPoints(); e:SetPoint("BOTTOMRIGHT", -10, 10); e:SetWidth(84)
    return panel
end

local function Place()
    if panel.moved then return end
    panel:ClearAllPoints()
    if AltStableSheet and AltStableSheet:IsShown() then panel:SetPoint("TOPLEFT", AltStableSheet, "TOPRIGHT", 8, 0)
    else panel:SetPoint("TOP", UIParent, "TOP", 0, -120) end
end

function ns.DemoShow()
    local shots = ns.demo and ns.demo.shots
    if panel then panel:SetShown(ns.demo ~= nil and not shots) end
    local m = Marker(); if m then m:SetShown(ns.demo ~= nil and not shots) end
end

function ns.DemoGo(n)
    if not ns.demo then
        local ok, why = ns.DemoDataOn()
        if not ok then ns.Print("The tour can't start: " .. why) return end
        ns.Print("Tour started: the alts below are made up, yours are back when it ends.")
    end
    step = math.max(1, math.min(#STEPS, n or 1))
    local s = STEPS[step]
    -- The profiler already charges this to the bridge (its own button), so ns.LagStart skips it.
    ns.selfRender = true; local ok, err = pcall(s.run); ns.selfRender = nil
    if not ok then ns.Log("verbose", "Tour step " .. s.id .. ": " .. tostring(err)) end
    local lines = s.lines()
    Panel(); Place()
    panel.count:SetText(step .. "/" .. #STEPS)
    panel.text:SetText(table.concat(lines, "\n\n"))
    panel:SetHeight(math.max(120, panel.text:GetStringHeight() + 76))
    for _, l in ipairs(lines) do ns.Print(l) end
    ns.DemoShow()
end

function ns.DemoEnd(quiet)
    if not ns.demo then return end
    ns.DemoDataOff()
    ns.DemoShow()
    if not quiet then ns.Print("Tour ended: your own alts are back.") end
end

function ns.DemoCommand(arg)
    if arg == "" then return ns.DemoGo(1) end
    if arg == "off" or arg == "end" then return ns.DemoEnd() end
    if arg == "next" then return ns.DemoGo((step or 0) + 1) end
    if arg == "back" then return ns.DemoGo((step or 2) - 1) end
    if arg == "shots" and ns.DemoShots then return ns.DemoShots() end
    local ids = {}
    for i, s in ipairs(STEPS) do
        if s.id == arg then return ns.DemoGo(i) end
        ids[i] = s.id
    end
    ns.Print("Tour steps: " .. table.concat(ids, ", ") .. ". Also: next, back, off.")
end
