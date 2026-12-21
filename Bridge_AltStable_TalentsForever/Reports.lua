-- Reports to LagLens (optional: every call does nothing without it). LagLens/API.md describes the calls.
-- The row hook on AltStable.RenderRow runs inside AltStable's own code, so the game's profiler charges
-- its time to AltStable: ns.LagRow reports it as this addon's own time, with a count of rows decorated.
-- No names or chat text: counts and milliseconds only.
local ADDON_NAME, ns = ...
local LL = _G.LagLens
local Clock = GetTimePreciseSec -- seconds; never debugprofilestart(), which resets everyone's clock

-- The slowest row of this 30 s bucket and of the one before, and when: the worst of the last 30 to
-- 60 seconds, and reading it changes nothing (API.md 2.3).
local curK, cur, curAt, prev, prevAt = nil, 0, nil, 0, nil
local function Worst(now)
    local k = math.floor(now / 30)
    if curK == k and prev > cur then return prev, prevAt end
    if curK == k or curK == k - 1 then return cur, curAt end
    return 0, nil
end

-- Called around each RenderRow hook. Returns a start time, or nil when nothing is recording, or when
-- the bridge itself drove the render (ns.selfRender: the profiler already charges that to the bridge).
function ns.LagStart()
    if not ns.selfRender and LL and LL.Time and Clock and (not LL.IsRecording or LL.IsRecording()) then return Clock() end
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
    local k = math.floor(now / 30)
    if curK ~= k then
        if curK == k - 1 then prev, prevAt = cur, curAt else prev, prevAt = 0, nil end
        curK, cur, curAt = k, 0, nil
    end
    if ms > cur then cur, curAt = ms, now end
end

if LL and LL.Provide then
    LL.Provide(ADDON_NAME, function()
        local now = Clock and Clock()
        local ms, at = 0, nil
        if now then ms, at = Worst(now) end
        return {
            ["slowest row ms"] = math.floor(ms * 100 + 0.5) / 100,
            ["slowest row age s"] = at and math.floor(now - at) or nil,
            ["hooks missing"] = #ns.problems,
        }
    end)
end
