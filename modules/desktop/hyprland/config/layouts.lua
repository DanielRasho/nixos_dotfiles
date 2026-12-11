-- Layouts, like qtile's settings/layouts.py.
--
-- In qtile every group has its own layout and mod+Tab cycles it. Hyprland
-- has one default layout (general.layout in look.lua), but a workspace rule
-- can give one workspace another; cycling rewrites that rule for the
-- focused workspace. Reloading the config puts every workspace back on the
-- first layout.
--
-- Each monitor's bar shows the layout of the workspace on that monitor:
-- this file writes its name to $XDG_RUNTIME_DIR/hypr-layout-<monitor> and
-- signals waybar (see waybar.nix, "custom/layout").

local M = {}

-- name: what the bar shows (qtile's names). algo: Hyprland's layout.
-- orientation: where the master window goes (master layout only).
M.layouts = {
    { name = "monadtall", algo = "master", orientation = "left" },
    { name = "monadwide", algo = "master", orientation = "top" },
    { name = "max",       algo = "monocle" },
    { name = "bsp",       algo = "dwindle" },
}

-- workspace id -> index in M.layouts. Missing means 1 (the default).
local current = {}

local state_prefix = (os.getenv("XDG_RUNTIME_DIR") or "/tmp") .. "/hypr-layout-"

local function index_of(ws)
    return current[ws.id] or 1
end

-- Tell every monitor's bar which layout its workspace uses. All monitors
-- are rewritten each time, so whichever event comes last leaves them right.
function M.update_bar()
    for _, mon in ipairs(hl.get_monitors()) do
        local ws = mon.active_workspace
        local name = ws and ws.id and M.layouts[index_of(ws)].name or M.layouts[1].name

        local f = io.open(state_prefix .. mon.name, "w")
        if f then
            f:write(name, "\n")
            f:close()
        end
    end
    -- Only signal a waybar that has finished starting (--older 3: running
    -- for 3+ seconds). The signal kills a waybar that hasn't set up its
    -- handler yet, which is what happened at login. A new waybar reads the
    -- file by itself. (No -x: Nix's wrapper renames the process to
    -- ".waybar-wrapped".)
    hl.exec_cmd("pkill --older 3 -RTMIN+8 waybar")
end

local function apply(ws, index)
    local layout = M.layouts[index]
    current[ws.id] = index

    hl.workspace_rule({
        workspace   = tostring(ws.id),
        layout      = layout.algo,
        layout_opts = { orientation = layout.orientation or "left" },
    })

    -- A new workspace rule doesn't swap the layout by itself; setting any
    -- layout option makes Hyprland re-check every workspace's layout. Do it
    -- now, so the orientation change below reaches the new layout.
    hl.config({ general = { layout = M.layouts[1].algo } })
    hl.exec_scheduled_prop_refresh_immediately()

    -- master -> master (monadtall <-> monadwide) keeps the same layout, so
    -- turn it explicitly.
    if layout.orientation then
        hl.dispatch(hl.dsp.layout("orientation" .. layout.orientation))
    end

    M.update_bar()
end

-- mod+Tab / mod+shift+Tab: step = 1 for the next layout, -1 for the previous.
function M.cycle(step)
    return function()
        local ws = hl.get_active_workspace()
        if not ws or not ws.id then
            return
        end
        local n = #M.layouts
        apply(ws, (index_of(ws) - 1 + step) % n + 1)
    end
end

-- mod+shift+l / mod+shift+h (qtile: grow / shrink).
-- Master layouts change the master's share of the screen; the others resize
-- the focused window.
function M.resize(step)
    return function()
        local ws = hl.get_active_workspace()
        if ws and ws.tiled_layout == "master" then
            hl.dispatch(hl.dsp.layout(string.format("mfact %+.2f", 0.05 * step)))
        else
            hl.dispatch(hl.dsp.window.resize({ x = 40 * step, y = 0, relative = true }))
        end
    end
end

-- Keep the bars right when a monitor shows another workspace (switching,
-- or two monitors swapping theirs) or a monitor is plugged in.
hl.on("workspace.active", M.update_bar)
hl.on("workspace.move_to_monitor", M.update_bar)
hl.on("monitor.added", M.update_bar)
hl.on("hyprland.start", M.update_bar)
hl.on("config.reloaded", M.update_bar)

return M
