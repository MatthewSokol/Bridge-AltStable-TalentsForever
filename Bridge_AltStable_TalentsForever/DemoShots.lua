-- Screenshot mode for the tour (dev only: the TOC loads this file in a #@do-not-package@ block, and
-- the release zip leaves it out). /astf demo shots hides the DEMO label and the tour panel; step with
-- /astf demo next, back or a step's name.
local _, ns = ...

function ns.DemoShots()
    if not ns.demo then ns.DemoGo(1) end
    if not ns.demo then return end
    ns.demo.shots = not ns.demo.shots
    ns.DemoShow()
    ns.Print("Screenshot mode " .. (ns.demo.shots and "on: no DEMO label, no panel. Step with /astf demo next." or "off."))
end
