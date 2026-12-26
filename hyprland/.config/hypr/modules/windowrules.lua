--------------------------------
---- WINDOWS AND WORKSPACES ----
--------------------------------

-- See https://wiki.hypr.land/Configuring/Basics/Window-Rules/
-- and https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/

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

hl.window_rule({
    name    = "rustdesk_set",
    match   = {class = "rustdesk"},
    float   = true,
    opacity = "1.0 override 1.0 override 1.0 override",
    size = {960, 540},
})

hl.window_rule({
    name    = "youtube",
    match   = {class = "WebApp-youtube8565"},
    float   = false,
    opacity = "1.0 override 1.0 override 1.0 override",
    border_size = 0,
    size    = "{1920, 1080}",
})
hl.window_rule({
    name    = "steam_game",
    match   = {class = "steam_app_.*"},
    opacity = "1.0 override 1.0 override 1.0 override",
    border_size = 0,
    fullscreen  = true,
})
hl.window_rule({
    name    = "immich",
    match   = {class = "WebApp-Immich2929"},
    float = false,
    opacity = "1.0 override 1.0 override 1.0 override",
    border_size = 0,
})
hl.window_rule({
    name    = "thunar",
    match   = {class = "thunar"},
    float   = true,
    opacity = "1.0 override 1.0 override 1.0 override",
    size = {1500, 1080},
})

hl.window_rule({
    name    = "hookshot",
    match   = {class = "io.github.NotRexed.Hookshot"},
    opacity = "1.0 override 1.0 override 1.0 override",
    border_size = 0,
    fullscreen  = true,
})

