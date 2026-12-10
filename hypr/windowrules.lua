--------------------------------
---- WINDOWS AND WORKSPACES ----
--------------------------------

-- See https://wiki.hypr.land/Configuring/Basics/Window-Rules/
-- and https://wiki.hypr.land/Configuring/Basics/Workspace-Rules/

-- Example window rules that are useful

local suppressMaximizeRule = hl.window_rule({
  -- Ignore maximize requests from all apps. You'll probably like this.
  name           = "suppress-maximize-events",
  match          = { class = ".*" },

  suppress_event = "maximize",
})
-- suppressMaximizeRule:set_enabled(false)

hl.window_rule({
  -- Fix some dragging issues with XWayland
  name     = "fix-xwayland-drags",
  match    = {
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
  name = "inkscape-nvim-popup",
  match = {
    initial_class = "^popup-bottom-center$",
  },
  float = true,
  size = { 800, 200 },
  center = true,
})

hl.window_rule({
  name = "bitwarden password manager",
  match = {
    class = "bitwarden", },
  float = true,
  center = true,
})

hl.window_rule({
  name = "inkscape-x11-workspace",
  match = {
    class = "^Inkscape$",
  },
  workspace = "7",
})

hl.window_rule({
  name = "inkscape-wayland-workspace",
  match = {
    class = "^org\\.inkscape\\.Inkscape$",
  },
  workspace = "7",
})

-- hl.window_rule({
--   name = "qutebrowser",
--   match = {
--     class = "^org.qutebrowser.qutebrowser$",
--   },
--   workspace = "1",
-- })

hl.config({
  xwayland = {
    force_zero_scaling = true,
  },
})

-- BenQ: workspaces 1–9
for i = 1, 8 do
  hl.workspace_rule({
    workspace  = tostring(i),
    persistent = true,
    monitor    = "DP-1",
    default    = (i == 1),
  })
end

-- Macbook workspace 0
hl.workspace_rule({
  workspace  = "9",
  persistent = true,
  monitor    = "eDP-1",
  default    = true,
})

-- MacBook Air (eDP-1)
hl.workspace_rule({
  workspace = "m[eDP-1]",
  gaps_in = 3,
  gaps_out = { top = 33, right = 32, bottom = 33, left = 32 },
})

-- BenQ external monitor (DP-1)
hl.workspace_rule({
  workspace = "m[DP-1]",
  gaps_in = 3,
  gaps_out = { top = 27, right = 27, bottom = 27, left = 27 },
})

hl.window_rule({
  name = "bitwarden master popup",
  match = { class = "chrome-nngceckbapebfimnlniiiahkandclblb-Default" },
  float = true,
  center = true,
})
hl.window_rule({
  name = "Windscribe",
  match = { class = "Windscribe" },
  float = true,
  center = true,
})
hl.layer_rule({

  name = "noctalia",

  match = {

    namespace = "^noctalia-(bar-.+|notification|dock|panel|attached-panel|osd|window-switcher)$",

  },

  no_anim = true,

  ignore_alpha = 0.5,

  blur = true,

  blur_popups = true,

})

-- Wlogout background blur
hl.layer_rule({
  match = {
    namespace = "^logout_dialog$",
  },
  blur = true,
  ignore_alpha = 0.1,
})

hl.window_rule {
  match = {
    class = "^org.qutebrowser.qutebrowser$",
  },
  opacity = 0.9
  ,

}

hl.window_rule({
  name = "btop-workspace",
  match = { class = "^btop$" },
  workspace = "9",
})

hl.window_rule({
  name = "cliamp-workspace",
  match = { class = "^cliamp$" },
  workspace = "9",
})
