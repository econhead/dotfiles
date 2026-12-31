local hl          = hl
local terminal    = "kitty"
local fileManager = "luciole"
local menu        = "noctalia msg panel-toggle launcher"
local mainMod     = "ALT" -- Sets "Windows" key as main modifier

-- Noctalia
hl.bind(
  mainMod .. " + SHIFT + R",
  hl.dsp.exec_cmd("noctalia msg plugin noctalia/screen_recorder:service all toggle")
)
hl.bind(
  mainMod .. " + SHIFT+ Q",
  hl.dsp.exec_cmd("systemctl suspend")
)
hl.bind(
  mainMod .. " + Q",
  hl.dsp.exec_cmd("loginctl lock-session")
)
hl.bind(
  mainMod .. " + SHIFT + C",
  hl.dsp.exec_cmd("noctalia msg panel-toggle clipboard")
)
hl.bind(
  mainMod .. " + SHIFT + N",
  hl.dsp.exec_cmd("noctalia msg panel-toggle control-center notifications")
)
hl.bind(
  mainMod .. " + SHIFT + A",
  hl.dsp.exec_cmd("noctalia msg screenshot-fullscreen")
)
hl.bind(
  mainMod .. " + CTRL + P",
  hl.dsp.exec_cmd(
    [[mkdir -p ~/Pictures/Screenshots && grim -g "$(slurp)" ~/Pictures/Screenshots/$(date +'%Y-%m-%d_%H-%M-%S').png]])
)
hl.bind(
  mainMod .. " + SHIFT + P",
  hl.dsp.exec_cmd("noctalia msg screenshot-annotate")
)
hl.bind(
  mainMod .. " + A",
  hl.dsp.exec_cmd("noctalia msg screenshot-region")
)
hl.bind(
  mainMod .. "+ SHIFT + X",
  hl.dsp.exec_cmd("noctalia msg settings-toggle")
)
hl.bind(
  mainMod .. " + Z",
  hl.dsp.exec_cmd("noctalia msg panel-toggle control-center")
)
hl.bind(
  mainMod .. " + Escape",
  hl.dsp.exec_cmd("wlogout -b 5 -c 12 -T 420 -B 420 -L 250 -R 250")
)
hl.bind(
  mainMod .. " + S",
  hl.dsp.exec_cmd("/home/econhead/.local/bin/sioyek --new-window")
)
hl.bind(
  mainMod .. "+ SHIFT + B",
  hl.dsp.exec_cmd("noctalia msg bar-toggle")
)
hl.bind(
  mainMod .. "+ W",
  hl.dsp.exec_cmd("zapfast")
)
hl.bind(
  mainMod .. "+ M",
  hl.dsp.exec_cmd("spotifast")
)
-- Example binds, see https://wiki.hypr.land/Configuring/Basics/Binds/ for more

hl.bind(mainMod .. " + T", hl.dsp.exec_cmd(terminal))
local closeWindowBind = hl.bind(mainMod .. " + C", hl.dsp.window.close())

-- closeWindowBind:set_enabled(false)
-- hl.bind(mainMod .. " + M",
--   hl.dsp.exec_cmd("command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'"))
hl.bind(mainMod .. " + F", hl.dsp.exec_cmd(fileManager))
hl.bind(mainMod .. " + V", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + SPACE", hl.dsp.exec_cmd(menu))
hl.bind(mainMod .. " + P", hl.dsp.window.pseudo())
hl.bind(mainMod .. " + O", hl.dsp.layout("togglesplit")) -- dwindle only

-- Move focus with mainMod + arrow keys
hl.bind(mainMod .. " + left", hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + up", hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + down", hl.dsp.focus({ direction = "down" }))
hl.bind(mainMod .. " + H", hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + L", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + K", hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + J", hl.dsp.focus({ direction = "down" }))

-- Swap/shuffle tiles
hl.bind(mainMod .. " + SHIFT + H", hl.dsp.window.swap({ direction = "left" }))
hl.bind(mainMod .. " + SHIFT + L", hl.dsp.window.swap({ direction = "right" }))
hl.bind(mainMod .. " + SHIFT + K", hl.dsp.window.swap({ direction = "up" }))
hl.bind(mainMod .. " + SHIFT + J", hl.dsp.window.swap({ direction = "down" }))

-- Swap/Shuffle workspaces
hl.bind(mainMod .. "+ TAB", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. "+ SHIFT + TAB", hl.dsp.focus({ workspace = "e-1" }))
-- App shortcuts
hl.bind(mainMod .. " + B", hl.dsp.exec_cmd("/home/econhead/.local/bin/qutebrowser"))
hl.bind(mainMod .. " + X", hl.dsp.exec_cmd("firefox"))
hl.bind(
  mainMod .. " + G",
  hl.dsp.exec_cmd("/usr/bin/chatgpt --ozone-platform=wayland")
)
hl.bind(mainMod .. " +SHIFT + W", hl.dsp.exec_cmd("noctalia msg plugin yngwe/wallpaperCarousel:service all toggle"))

-- Switch workspaces with mainMod + [0-9]
-- Move active window to a workspace with mainMod + SHIFT + [0-9]

-- ALT + 1–9 → BenQ workspaces 1–9
for i = 1, 9 do
  hl.bind(mainMod .. " + " .. i, hl.dsp.focus({ workspace = i }))
  hl.bind(mainMod .. " + SHIFT + " .. i, hl.dsp.window.move({ workspace = i }))
end

hl.bind(mainMod .. " + 0", hl.dsp.focus({ workspace = 10 }))
hl.bind(mainMod .. " + SHIFT + 0", hl.dsp.window.move({ workspace = 10 }))

-- Example special workspace (scratchpad)
hl.bind(mainMod .. " +CTRL + S", hl.dsp.workspace.toggle_special("magic"))
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }))

-- Scroll through existing workspaces with mainMod + scroll
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up", hl.dsp.focus({ workspace = "e-1" }))

-- Move/resize windows with mainMod + LMB/RMB and dragging
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Laptop multimedia keys for volume and LCD brightness
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"),
  { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),
  { locked = true, repeating = true })
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),
  { locked = true, repeating = true })
hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),
  { locked = true, repeating = true })
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 1%+"), { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 1%-"), { locked = true, repeating = true })

-- Keyboard backlight
hl.bind(
  mainMod .. " + bracketleft",
  hl.dsp.exec_cmd("brightnessctl -d kbd_backlight set 1%-"),
  { locked = true, repeating = true }
)

hl.bind(
  mainMod .. " + bracketright",
  hl.dsp.exec_cmd("brightnessctl -d kbd_backlight set +1%"),
  { locked = true, repeating = true }
)
-- Requires playerctl
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked = true })
