-- Back to your own plan after the bridge opened an alt's plan in Talents Forever: on closing its window, and with a
-- "Back to mine" button in its title bar while the alt's plan shows (the user asked for both, 2026-12-22).
-- It clears the outlines and shows your own class again, through Talents Forever's own functions. The alt's plan
-- stays saved as your plan for its class, as Talents Forever saved it when it was loaded.
local _, ns = ...

local button, hooked

local function Mine()
    ns.viewing = nil
    if button then button:Hide() end
    local tf = _G.TalentsForeverBook
    if not tf then return end
    if tf.trial and tf.TrialBack then pcall(tf.TrialBack) end
    local own = tf.PlayerClass and tf.PlayerClass()
    if own and tf.plan and tf.plan.cls ~= own and tf.SetClass then pcall(tf.SetClass, own) end
end
ns.BackToMine = Mine

-- Called once the bridge has opened a plan in Talents Forever.
function ns.Viewing()
    local f = _G.TalentsForeverBookFrame
    if not f then return end -- Talents Forever makes its window on first open; nothing to come back from without it
    ns.viewing = true
    if not hooked then
        hooked = true
        f:HookScript("OnHide", function() if ns.viewing then Mine() end end)
    end
    if not button then
        button = CreateFrame("Button", nil, f, "UIPanelButtonTemplate")
        button:SetSize(110, 20)
        button:SetPoint("TOPLEFT", f, "TOPLEFT", 64, -4)
        button:SetText("Back to mine")
        button:SetScript("OnClick", Mine)
        button:SetScript("OnEnter", function(self)
            GameTooltip:SetOwner(self, "ANCHOR_BOTTOM")
            GameTooltip:AddLine("Back to mine")
            GameTooltip:AddLine("Shows your own class and plan again. Closing the window does the same.", 1, 1, 1, true)
            GameTooltip:Show()
        end)
        button:SetScript("OnLeave", function() GameTooltip:Hide() end)
    end
    button:Show()
end
