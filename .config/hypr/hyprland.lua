require("config.keybinds")
require("config.window-rules")

-- Monitors
hl.monitor({
  output = "DP-6",
  mode = "highrr",
  position = "0x0",
  scale = "auto"
});
hl.monitor({
  output = "DP-4",
  mode = "preferred",
  position = "auto-left",
  scale = "auto",
  transform = 1
});
hl.monitor({
  output = "DP-5",
  mode = "preferred",
  position = "auto-right",
  scale = "auto",
  transform = 3
});

-- General
hl.config({
  general = {
    gaps_in = 5,
    gaps_out = 20,
    border_size = 2,
    col = {
      active_border = "rgba(006300ff)",
      inactive_border = "rgba(595959aa)",
    },
    resize_on_border = false,
    allow_tearing = false,
    layout = "dwindle",
  },

  decoration = {
    rounding = 10,
    active_opacity = 1.0,
    inactive_opacity = 1.0,
    blur = {
      enabled = true,
      size = 10,
      passes = 1,
      vibrancy = 0.1696,
    },
  }
})

-- Master layout
hl.config({
  master = {
    new_status = "master",
  }
})

-- Misc
hl.config({
  misc = {
    force_default_wallpaper = 1,
    disable_hyprland_logo = true,
  }
})

-- Input
hl.config({
  input = {
    kb_layout = "de,us",
    kb_variant = "",
    kb_model = "",
    kb_options = "",
    kb_rules = "",
    follow_mouse = 1,
    sensitivity = 0,
    touchpad = {
      natural_scroll = false,
    },
  }
})

-- xCursor
hl.config({
  cursor = {
    no_hardware_cursors = true,
  }
})
hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_THEME", "Nordzy-cursors-white")
hl.env("XCURSOR_THEME", "Nordzy-cursors-white")

-- Debug
hl.config({
  debug = {
    disable_logs = false,
    enable_stdout_logs = true,
  }
})


-- Autostart
hl.on("hyprland.start", function()
  hl.exec_cmd("hyprpaper")
  hl.exec_cmd("noctalia")
end)
