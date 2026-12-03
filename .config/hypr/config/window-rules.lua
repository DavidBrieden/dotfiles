-- Smart Gaps
hl.workspace_rule({workspace = "w[tv1]",  gaps_out = 0, gaps_in = 0})
hl.workspace_rule({workspace = "f[1]", gaps_out = 0, gaps_in = 0})

hl.window_rule({
    name  = "no-gaps-wtv1",
    match = { float = false, workspace = "w[tv1]" },
    border_size = 0,
    rounding    = 0,
})
hl.window_rule({
    name  = "no-gaps-f1",
    match = { float = false, workspace = "f[1]" },
    border_size = 0,
    rounding    = 0,
})

-- scratchpad
hl.window_rule({
  name = "scratch-telegram",
  match = { class = "^org.telegram.desktop$" },
  workspace = "special:magic",
})
hl.window_rule({
  name = "scratch-whatsapp",
  match = { class = "^com.github.dagmoller.whatsapp-electron$" },
  workspace = "special:magic",
})
hl.window_rule({
  name = "scratch-discord",
  match = { class = "^discord$" },
  workspace = "special:magic",
})

-- spotify right
hl.window_rule({
  name = "spotify-scratch",
  match = { class = "^Spotify$" },
  workspace = "2",
})

-- Minecraft only on main monitor
hl.window_rule({
    match = { class = ".*Minecraft.*" },
    workspace = "emptyn",
    monitor = "DP-6",
})
