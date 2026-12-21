-- Reports to LagLens (optional: every call does nothing without it). LagLens/API.md describes the calls.
-- The row hook on AltStable.RenderRow runs inside AltStable's own code, so the game's profiler charges
-- its time to AltStable: ns.LagRow reports it as this addon's own time, with a count of rows decorated.
-- No names or chat text: counts and milliseconds only.
local ADDON_NAME, ns = ...
local LL = _G.LagLens
local Clock = GetTimePreciseSec -- seconds; never debugprofilestart(), which resets everyone's clock

local worstMs, worstAt = 0, 0 -- the slowest row of the last 60 seconds, and when

-- Called around each RenderRow hook. Returns a start time, or nil when nothing is recording.
function ns.LagStart()
    if LL and LL.Time and Clock and (not LL.IsRecording or LL.IsRecording()) then return Clock() end
end

function ns.LagRow(t0, failed)
    if not t0 then return end
    local now = Clock()
    local ms = (now - t0) * 1000
    LL.Time(ADDON_NAME, ms)
    if LL.Count then
        LL.Count(ADDON_NAME, "rows")
        if failed then LL.Count(ADDON_NAME, "errors") end
    end
    if ms >= worstMs or now - worstAt > 60 then worstMs, worstAt = ms, now end
end

if LL and LL.Provide then
    LL.Provide(ADDON_NAME, function()
        local age = Clock and worstAt > 0 and (Clock() - worstAt) or nil
        local recent = age and age <= 60
        return {
            ["slowest row ms"] = recent and math.floor(worstMs * 100 + 0.5) / 100 or 0,
            ["slowest row age s"] = recent and math.floor(age) or nil,
            ["hooks missing"] = #ns.problems,
        }
    end)
end
