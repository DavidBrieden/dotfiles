local terminal = "foot"
local fileManager = "nautilus"
local menu = "noctalia msg panel-toggle launcher"
local mainMod = "SUPER"

-- Keybindings
hl.bind(mainMod .. " + Q", function() hl.exec_cmd(terminal) end)
hl.bind(mainMod .. " + C", function() hl.dispatch(hl.dsp.window.kill()) end)
hl.bind(mainMod .. " + M", hl.dsp.exit())
hl.bind(mainMod .. " + E", function() hl.exec_cmd(fileManager) end)
hl.bind(mainMod .. " + V", function() hl.dispatch(hl.dsp.window.float({ action = "toggle" })) end)
hl.bind(mainMod .. " + R", function() hl.exec_cmd(menu) end)
hl.bind(mainMod .. " + ALT + S", function() hl.exec_cmd("grim -g \"$(slurp)\" - | swappy -f -") end)

-- -- Move focus
hl.bind(mainMod .. " + LEFT", hl.dsp.focus({ direction = "l" }))
hl.bind(mainMod .. " + RIGHT", hl.dsp.focus({ direction = "r" }))
hl.bind(mainMod .. " + UP", hl.dsp.focus({ direction = "u" }))
hl.bind(mainMod .. " + DOWN", hl.dsp.focus({ direction = "d" }))
hl.bind(mainMod .. " + H", hl.dsp.focus({ direction = "l" }))
hl.bind(mainMod .. " + L", hl.dsp.focus({ direction = "r" }))
hl.bind(mainMod .. " + K", hl.dsp.focus({ direction = "u" }))
hl.bind(mainMod .. " + J", hl.dsp.focus({ direction = "d" }))

-- -- Switch workspaces
for i = 1, 10 do
  local ws = tostring(i == 10 and 0 or i)
  hl.bind(mainMod .. " + " .. ws, hl.dsp.focus({ workspace = i }))
end

-- -- Move window to workspace
for i = 1, 10 do
  local ws = tostring(i == 10 and 0 or i)
  hl.bind(mainMod .. " + SHIFT + " .. ws, hl.dsp.window.move({ workspace = i }))
end

-- Scrollrad hoch: vorheriger Workspace
hl.bind("SUPER + mouse_up",
  hl.dsp.focus({ workspace = "m-1" })
)
-- -- Special workspace (scratchpad)
local function toggle_scratchpad()
  local current = hl.get_active_special_workspace()
  local was_open = current and current.name == "special:magic"
  hl.dispatch(hl.dsp.workspace.toggle_special("magic"))
  if not was_open then
    hl.exec_cmd("Telegram")
    hl.exec_cmd("discord")
    hl.exec_cmd("whatsapp-electron")
  end
end
hl.bind(mainMod .. " + S", toggle_scratchpad)
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }))
--
-- -- Cycle workspaces
hl.bind("ALT + TAB", hl.dsp.focus({ workspace = "m+1" }))
hl.bind("ALT + SHIFT + TAB", hl.dsp.focus({ workspace = "m-1" }))

-- Mouse binds
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })
hl.bind("SUPER + mouse_down",
    hl.dsp.focus({ workspace = "m+1" })
)
hl.bind("SUPER + K", hl.dsp.exec_cmd("hyprctl switchxkblayout all next"))

-- Multimedia keys
-- hl.bindel("+XF86AudioRaiseVolume",  "exec, wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%+")
-- hl.bindel("+XF86AudioLowerVolume",  "exec, wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-")
-- hl.bindel("+XF86AudioMute",         "exec, wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle")
-- hl.bindel("+XF86AudioMicMute",      "exec, wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle")
-- hl.bindel("+XF86MonBrightnessUp",   "exec, brightnessctl s 10%+")
-- hl.bindel("+XF86MonBrightnessDown", "exec, brightnessctl s 10%-")
