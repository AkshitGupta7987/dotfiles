-- Per-workspace layouts + persistence
hl.workspace_rule({ workspace = "1", persistent = true })
hl.workspace_rule({ workspace = "2", layout = "dwindle",   default_name = "2:dwindle",   persistent = true })
hl.workspace_rule({ workspace = "3", layout = "scrolling", default_name = "3:scrolling", persistent = true })
hl.workspace_rule({ workspace = "4", layout = "master",    default_name = "4:master",    persistent = true })
-- Scrolling layout config (base 0.5 width, fit instead of auto-center on every move)
hl.config({
    scrolling = {
        fullscreen_on_one_column = true,
        column_width             = 0.5,
        focus_fit_method         = 1, -- 1 = fit (no forced auto-center on focus change)
        follow_focus             = true,
        explicit_column_widths   = "0.5, 0.75, 0.9, 1.0",
        wrap_focus               = true,
        direction                = "right",
    },
})

---@param bind_table table<HL.LayoutNamespace, HL.Dispatcher | fun()>
---@return fun()
local function layout_bind(bind_table)
    return function()
        local workspace = hl.get_active_special_workspace() or hl.get_active_workspace()
        if not workspace then return end

        local action = bind_table[workspace.tiled_layout]
        if type(action) == "function" then
            action()
        elseif action then
            hl.dispatch(action)
        end
    end
end

-- SUPER + H: flip horizontal/vertical split (dwindle) | stack/unstack column (scrolling)
hl.bind(mainMod .. " + H", layout_bind({
    dwindle   = hl.dsp.layout("togglesplit"),
    scrolling = hl.dsp.layout("consume_or_expel next"),
    master = hl.dsp.layout("swapwithmaster master"),
}))

-- SUPER + J: swap halves of split (dwindle) | shrink active column width (scrolling)
hl.bind(mainMod .. " + J", layout_bind({
    dwindle   = hl.dsp.layout("swapsplit"),
    scrolling = hl.dsp.layout("colresize -0.1"),
    master = hl.dsp.layout("swapprev loop"),
}))

-- SUPER + K: promote window to root half (dwindle) | grow active column width (scrolling)
hl.bind(mainMod .. " + K", layout_bind({
    dwindle   = hl.dsp.layout("movetoroot"),
    scrolling = hl.dsp.layout("colresize +0.1"),
    master = hl.dsp.layout("swapnext loop")
}))

-- SUPER + SHIFT + J / K: swap columns left/right on the scrolling strip
hl.bind(mainMod .. " + SHIFT + J", layout_bind({
    scrolling = hl.dsp.layout("swapcol l"),
}))

hl.bind(mainMod .. " + SHIFT + K", layout_bind({
    scrolling = hl.dsp.layout("swapcol r"),
}))

-- SUPER + SHIFT + C: manually center active column on the scrolling strip
hl.bind(mainMod .. " + SHIFT + C", layout_bind({
    scrolling = hl.dsp.layout("center"),
}))

-- scrolling with super 3 fingers to scroll the strip of scroll
hl.gesture({
    fingers   = 3,
    direction = "horizontal",
    mods      = "SUPER",
    action    = "scroll_move",
    scale     = 1.0, -- bump to 1.5 or 2.0 if you want faster strip travel
})

-- same thing but for mouse: super shift scrolling
-- SUPER + SHIFT + Scroll wheel: pan the scrolling strip left/right without changing focus
hl.bind(mainMod .. " + SHIFT + mouse_down", layout_bind({
    scrolling = hl.dsp.layout("move +col"),
}), { mouse = true })

hl.bind(mainMod .. " + SHIFT + mouse_up", layout_bind({
    scrolling = hl.dsp.layout("move -col"),
}), { mouse = true })

-- A pure float workspace
-- Workspace 5: dedicated gaming / floating workspace
hl.workspace_rule({
    workspace    = "5",
    default_name = "5:float",
    persistent   = true,
})

-- Force every window opened on Workspace 5 to float automatically
hl.window_rule({
    name  = "ws5_all_float",
    match = { workspace = "5" },
    float = true,
})

-- Cycle through floating windows and bring the focused one to the front
hl.bind("ALT + Tab", function()
    hl.dispatch(hl.dsp.window.cycle_next({ floating = true }))
    hl.dispatch(hl.dsp.window.alter_zorder({ mode = "top" }))
end)
