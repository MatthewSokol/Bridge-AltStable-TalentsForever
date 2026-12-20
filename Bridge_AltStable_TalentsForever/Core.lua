-- Integration: AltStable + Talents Forever. Core: chat logging, the settings window and /astf.
-- The bridge only reads the other two addons' data and calls their own functions; it never
-- edits their saved data.
local ADDON_NAME, ns = ...
_G.BridgeAltStableTF = ns -- for /dump; not an API

function ns.Print(msg) print("|cff33ff99AltStable + TF|r: " .. msg) end

-- Chat logging: off, basic or verbose (/astf log, the settings dropdown). Routine lines only:
-- warnings and replies to commands always print. Default off on every build; only an explicit
-- choice is saved.
local LOG_LEVEL = { off = 0, basic = 1, verbose = 2 }
local GetMeta = (C_AddOns and C_AddOns.GetAddOnMetadata) or GetAddOnMetadata
function ns.IsDevBuild()
    local v = (GetMeta and GetMeta(ADDON_NAME, "Version")) or ""
    return v == "" or v:find("@project%-version@") ~= nil or v:find("%-g%x+") ~= nil
        or v:find("^candidate/") ~= nil
end
function ns.ChatLevel()
    local v = BridgeAltStableTFDB and BridgeAltStableTFDB.chatLog
    return LOG_LEVEL[v] and v or "off"
end
function ns.SetChatLevel(level)
    if not LOG_LEVEL[level] then return false end
    BridgeAltStableTFDB.chatLog = level
    return true
end
function ns.Log(level, msg)
    if LOG_LEVEL[ns.ChatLevel()] >= LOG_LEVEL[level] then ns.Print(msg) end
end

-- What each side offers right now: the bridge works only with both, and the alts' real talents
-- come from AltStable's Roster module (its "Armory"), which AltStable loads on demand.
function ns.StatusLines()
    local tf = _G.TalentsForeverBook
    local roster = AltStable and AltStable.RosterPlugin and AltStable.RosterPlugin.Talents
    local lines = {
        "AltStable: " .. ((AltStable and AltStable.RenderRow) and "|cff33ff99ready|r" or "|cffff5555missing|r"),
        "Talents Forever: " .. ((tf and tf.OpenLink) and "|cff33ff99ready|r" or "|cffff5555missing|r"),
        "AltStable Roster (alts' real talents): "
            .. (roster and "|cff33ff99loaded|r" or "|cffffd100not loaded - on/off/plan status needs it|r"),
    }
    for _, p in ipairs(ns.problems or {}) do lines[#lines + 1] = "|cffff5555" .. p .. "|r" end
    return lines
end

local function Dropdown(parent, name, y, values, get, set)
    if not UIDropDownMenu_Initialize then return nil end
    local dd = CreateFrame("Frame", name, parent, "UIDropDownMenuTemplate")
    dd:SetPoint("TOPLEFT", 0, y)
    UIDropDownMenu_SetWidth(dd, 160)
    local function Text(v) return v:sub(1, 1):upper() .. v:sub(2) end
    UIDropDownMenu_Initialize(dd, function()
        for _, v in ipairs(values()) do
            local info = UIDropDownMenu_CreateInfo()
            info.text, info.value, info.checked = Text(v), v, get() == v
            info.func = function() set(v); UIDropDownMenu_SetText(dd, Text(get())) end
            UIDropDownMenu_AddButton(info)
        end
    end)
    UIDropDownMenu_SetText(dd, Text(get()))
    return dd
end

-- The settings page: Esc > Options > AddOns > "Integration: AltStable + Talents Forever". It's named after the
-- TOC title, so the Integrations hub (when installed) can show it on this bridge's tab. Registered at
-- PLAYER_LOGIN, after every addon's files have run, so the hub's hooks see it.
local TITLE = "Integration: AltStable + Talents Forever"
local panel, category
local function BuildPanel()
    local f = CreateFrame("Frame")
    f.name = TITLE
    local title = f:CreateFontString(nil, "ARTWORK", "GameFontNormalLarge")
    title:SetPoint("TOPLEFT", 16, -16)
    title:SetText(TITLE)
    local label = f:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    label:SetPoint("TOPLEFT", 16, -50)
    label:SetText("Chat logging")
    Dropdown(f, "BridgeAltStableTFLogDropDown", -66, function()
        local list = { "off", "basic" }
        if ns.IsDevBuild() or ns.ChatLevel() == "verbose" then list[3] = "verbose" end
        return list
    end, ns.ChatLevel, ns.SetChatLevel)
    local status = f:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    status:SetPoint("TOPLEFT", 16, -108)
    status:SetWidth(560)
    status:SetJustifyH("LEFT")
    status:SetSpacing(3)
    f:SetScript("OnShow", function() status:SetText(table.concat(ns.StatusLines(), "\n")) end)
    if Settings and Settings.RegisterCanvasLayoutCategory then
        category = Settings.RegisterCanvasLayoutCategory(f, TITLE)
        Settings.RegisterAddOnCategory(category)
    elseif InterfaceOptions_AddCategory then
        InterfaceOptions_AddCategory(f)
    end
    return f
end
-- /astf settings: this bridge's tab in Integrations when that's loaded, else the Options page.
function ns.OpenOptions()
    if Integrations and Integrations.Open then return Integrations.Open(ADDON_NAME) end
    if category and Settings and Settings.OpenToCategory then
        Settings.OpenToCategory(category.GetID and category:GetID() or category.ID)
    elseif panel and InterfaceOptionsFrame_OpenToCategory then
        InterfaceOptionsFrame_OpenToCategory(panel)
    end
end

local HELP = {
    "/astf - open the settings (also: /astf settings, /astf options)",
    "/astf status - what the bridge can see",
    "/astf log off||basic||verbose - chat logging",
    "/astf demo - a short tour on made-up alts (/astf demo off ends it)",
}
SLASH_BRIDGEALTSTABLETF1 = "/astf"
SlashCmdList.BRIDGEALTSTABLETF = function(msg)
    local cmd, arg = (msg or ""):lower():match("^%s*(%S*)%s*(%S*)")
    if cmd == "" or cmd == "settings" or cmd == "options" then
        ns.OpenOptions()
    elseif cmd == "status" then
        for _, l in ipairs(ns.StatusLines()) do ns.Print(l) end
    elseif cmd == "log" then
        if ns.SetChatLevel(arg) then ns.Print("Chat logging: " .. arg)
        else ns.Print("Chat logging is " .. ns.ChatLevel() .. ". Choose off, basic or verbose.") end
    elseif cmd == "demo" then
        ns.DemoCommand(arg)
    elseif cmd == "help" then
        for _, l in ipairs(HELP) do ns.Print(l) end
    else
        ns.Print("Unknown command: /astf help lists them")
    end
end

local ev = CreateFrame("Frame")
ev:RegisterEvent("ADDON_LOADED")
ev:RegisterEvent("PLAYER_LOGIN")
ev:SetScript("OnEvent", function(_, event, name)
    if event == "PLAYER_LOGIN" then
        panel = panel or BuildPanel()
        return
    end
    if name ~= ADDON_NAME then return end
    BridgeAltStableTFDB = BridgeAltStableTFDB or {}
    ev:UnregisterEvent("ADDON_LOADED")
    if ns.Install then ns.Install() end
end)
