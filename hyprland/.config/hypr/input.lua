-- Keep only your personal input overrides here. Uncommented settings below
-- replace Omarchy's defaults.

-- Keyboard layout and options.
-- See https://wiki.hypr.land/Configuring/Basics/Variables/#input
-- hl.config({
--   input = {
--     -- Use multiple keyboard layouts and switch between them with Left Alt + Right Alt.
--     kb_layout = "us,dk,eu",
--     kb_options = "compose:caps,shift:both_capslock_cancel,grp:alts_toggle",
--
--     -- Use a specific keyboard variant if needed (e.g. intl for international keyboards).
--     kb_variant = "intl",
--
--     -- Change speed of keyboard repeat.
--     repeat_rate = 40,
--     repeat_delay = 250,
--
--     -- Start with numlock on by default.
--     numlock_by_default = true,
--
--     -- Increase sensitivity for mouse/trackpad (default: 0).
--     sensitivity = 0.35,
--
--     -- Turn off mouse acceleration (default: adaptive).
--     accel_profile = "flat",
--
--     touchpad = {
--       -- Use natural (inverse) scrolling.
--       natural_scroll = true,
--
--       -- Use two-finger clicks for right-click instead of lower-right corner.
--       clickfinger_behavior = true,
--
--       -- Control the speed of your scrolling.
--       scroll_factor = 0.4,
--
--       -- Enable the touchpad while typing.
--       disable_while_typing = false,
--
--       -- Left-click-and-drag with three fingers.
--       drag_3fg = 1,
--     },
--   },
-- })

-- App-specific touchpad scroll speeds.
-- o.window("(Alacritty|kitty|foot)", { scroll_touchpad = 1.5 })
-- o.window("com.mitchellh.ghostty", { scroll_touchpad = 0.2 })

-- Enable touchpad gestures for changing workspaces.
-- See https://wiki.hypr.land/Configuring/Advanced-and-Cool/Gestures/
-- hl.gesture({ fingers = 3, direction = "horizontal", action = "workspace" })

-- Enable touchpad gestures for moving focus (helpful on scrolling layout).
-- hl.gesture({ fingers = 3, direction = "left", action = function() hl.dispatch(hl.dsp.focus({ direction = "l" })) end })
-- hl.gesture({ fingers = 3, direction = "right", action = function() hl.dispatch(hl.dsp.focus({ direction = "r" })) end })

-- Settings ported from dotfiles_2025 hyprland/.config/hypr/input.conf.
hl.config({
  input = {
    kb_options = "omarchy:shift_caps_compose,altwin:swap_alt_win",
    repeat_rate = 40,
    repeat_delay = 600,
    sensitivity = 0.25,

    touchpad = {
      natural_scroll = true,
      clickfinger_behavior = true,
      -- scroll_factor = 0.25, -- (this was slowing it down)
      -- Use 1.04 globally (= 0.4 * 2.6) so Qt Quick apps (Plain, Folio, etc.)
      -- and Omarchy layer-shell plugins (newmarchy, Agents, menu) match Brave's speed.
      scroll_factor = 1.04,
      -- Off while diagnosing the touchpad losing the cursor after unlock (2026-10-05).
      disable_while_typing = false,
    },
  },
})

-- Compensate browsers/Electron and terminals so they keep their original
-- speeds (0.4x for browsers, 0.6x for terminals, 0.08x for Ghostty).
o.window("^(brave-.*|chromium|google-chrome|Bitwarden|bot\\.dusk\\.app|md\\.obsidian\\.Obsidian|ai\\.opencode\\.desktop|grok-bot|discord|Spotify|code|cursor)$", { scroll_touchpad = 0.385 })
o.window("(Alacritty|kitty|foot)", { scroll_touchpad = 0.58 })
o.window("^(org\\.omarchy\\..*|TUI\\..*)$", { scroll_touchpad = 0.58 })
o.window("com.mitchellh.ghostty", { scroll_touchpad = 0.08 })

-- Magic Mouse settings.
hl.device({
  name = "ty_magic_mouse",
  sensitivity = -0.9,
  scroll_factor = 2.0,
})

-- Logitech Pebble Mouse settings.
hl.device({
  name = "logitech-pebble-mouse",
  sensitivity = -0.75,
  scroll_factor = 2.0,
  natural_scroll = true,
})
