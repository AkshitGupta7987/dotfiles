--------------------------------
---- WINDOWS AND WORKSPACES ----
--------------------------------

-- See https://wiki.hypr.land/configuring/core/rules/

-- noctalia layer rule fix
hl.layer_rule({
  name = "noctalia-no-anim",
  match = {
    namespace = "^noctalia-(bar-.+|notification|dock|panel|attached-panel|osd|window-switcher)$",
  },
  no_anim = true,
})

-- Example window rules that are useful

local suppressMaximizeRule = hl.window_rule({
    -- Ignore maximize requests from all apps. You'll probably like this.
    name  = "suppress-maximize-events",
    match = { class = ".*" },

    suppress_event = "maximize",
})
-- suppressMaximizeRule:set_enabled(false)

hl.window_rule({
    -- Fix some dragging issues with XWayland
    name  = "fix-xwayland-drags",
    match = {
        class      = "^$",
        title      = "^$",
        xwayland   = true,
        float      = true,
        fullscreen = false,
        pin        = false,
    },

    no_focus = true,
})

-- Layer rules also return a handle.
-- local overlayLayerRule = hl.layer_rule({
--     name  = "no-anim-overlay",
--     match = { namespace = "^my-overlay$" },
--     no_anim = true,
-- })
-- overlayLayerRule:set_enabled(false)

-- Hyprland-run windowrule
hl.window_rule({
    name  = "move-hyprland-run",
    match = { class = "hyprland-run" },

    move  = "20 monitor_h-120",
    float = true,
})

-- Noctalia Settings
hl.window_rule({
    match = { class = "dev.noctalia.Noctalia" },
    float = true,
    size = "monitor_w*0.5625 monitor_h*0.85",
})

-- screenshot service full that grim and slurp whatever rule
hl.window_rule({
    match = { class = "^(com\\.gabm\\.satty)$"},
    float = true,
    center = true,
})

-- Games rules:
-- Heroic Games Launcher main window (optional: float = true if you prefer it floating)
hl.window_rule({
    match = { class = "^(heroic)$" },
    float = true,
    size = { 1200, 760 },
    center = true,
})

-- Heroic file pickers / prefix dialogs
hl.window_rule({
    match = { class = "^(heroic)$", title = "^(Open|Select|Choose|Add).*$" },
    float = true,
    center = true,
})

-- Float all Steam windows (Friends List, Settings, dialogs)
hl.window_rule({
    match = { class = "^(steam)$" },
    float = true,
})

-- Give the main Steam library window a clean centered size
hl.window_rule({
    match = { class = "^(steam)$", initial_title = "^(Steam)$" },
    size = { 1280, 800 },
    center = true,
})

-- Wine / Proton / Windows game executables (prevents forced half-screen tiling & cursor escape)
hl.window_rule({
    match = { class = "^(steam_app_.*|.*\\.exe)$" },
    float = true,
    fullscreen = true,
    immediate = true,
})

-- OTD opens floating
hl.window_rule({
    match = { class = "OpenTabletDriver.UX" },
    workspace = "special:magic silent",
    float = true,
    center = true,
    size = "960 640", -- optional: adjust width/height to preference
})

-- windows maximising
-- Maximize (keeps Waybar and gaps)
hl.bind(mainMod .. " + M", hl.dsp.window.fullscreen({ action = "toggle", mode = "maximized" }))

-- True fullscreen (fills entire screen)
--hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen({ action = "toggle", mode = "fullscreen" }))
-- just press F11 for this option (the option just above)

-- Decoupled fullscreen_state (e.g., Hyprland fullscreens window, app stays windowed)
hl.bind(mainMod .. " + SHIFT + F", hl.dsp.window.fullscreen_state({ action = "toggle", internal = 2, client = 0 }))
