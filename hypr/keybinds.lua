-- List of program launch commands
local terminal = "foot"
local tuiFileManager = "yazi"
local fileManager = "dolphin"
local menu = "dms ipc call spotlight toggle"
local powermenu = "dms ipc call powermenu toggle"
local discord = "discord"
local calculator = "qalculate-qt"
local browser = "firefox"
local mail = "thunderbird"
local games = "steam"
local image_editor = "krita"

-- Variables
local MAX_ZOOM = 40
local MIN_ZOOM = 1
local ZOOM_AMOUNT = 0.2
local layout = "workman,us"

local mainMod = "SUPER" -- Sets "Windows" key as main modifier

-- hl.bind(mainMod .. " + SHIFT + ALT + 2", function()
--     local workspace = hl.get_active_workspace()
--     local windows = hl.get_workspace_windows("2")
--     print("IM AGGAYYY!!!!!!!!")
--     print(table.unpack(windows))
-- end)

-- Kill and force kill
hl.bind(mainMod .. " + Q", hl.dsp.window.close())
hl.bind(mainMod .. " + SHIFT + Q", hl.dsp.window.kill())

-- Open power menu
hl.bind(mainMod .. " + escape", hl.dsp.exec_cmd(powermenu))
hl.bind(mainMod .. " + ALT + Q", hl.dsp.exec_cmd(powermenu))

-- Zoom with keyboard
hl.bind(mainMod .. " + minus", function()
    local current_zoom = hl.get_config("cursor.zoom_factor")
    current_zoom = math.max(current_zoom - 0.2, 1)
    hl.config({
        cursor = {
            zoom_factor = current_zoom
        }
    })
end, { repeating = true })

hl.bind(mainMod .. " + equal", function()
    local current_zoom = hl.get_config("cursor.zoom_factor")
    current_zoom = math.min(current_zoom + 0.2, 4)
    hl.config({
        cursor = {
            zoom_factor = current_zoom
        }
    })
end, { repeating = true })

-- Reset zoom with SUPER+0
hl.bind(mainMod .. " + 0", function()
    local current_zoom = hl.get_config("cursor.zoom_factor")
    current_zoom = 1
    hl.config({
        cursor = {
            zoom_factor = current_zoom
        }
    })
end, { repeating = true })

-- Reset zoom with SUPER+KP_0
hl.bind(mainMod .. " + KP_INSERT", function()
    local current_zoom = 1
    hl.config({
        cursor = {
            zoom_factor = current_zoom
        }
    })
end)

-- Kitty shocky zappy
for i = 1, 10 do
    local key = i % 10   -- 10 maps to key 0
    -- Strength is 10 when key is 0
    local strength = key
    if key == 0 then strength = 10 end
    hl.bind("CTRL + K + " .. key, hl.dsp.exec_cmd("/home/sarah/.local/bin/opsh zap " .. strength * 10))
    hl.bind("CTRL + ALT + K + " .. key, hl.dsp.exec_cmd("/home/sarah/.local/bin/opsh warn " .. strength * 10))
end

-- Fullscreen, windowed, and detached
hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen({
    mode = "fullscreen", action = "toggle" }))
hl.bind(mainMod .. " + J", hl.dsp.window.fullscreen({
    mode = "maximized", action = "toggle" }))
hl.bind(mainMod .. " + D", hl.dsp.window.float({ action = "toggle" }))

-- Screenshots
hl.bind(mainMod .. " + S", hl.dsp.exec_cmd(
    "hyprshot -m window -m active --clipboard-only"))
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.exec_cmd(
    "hyprshot -m region -m active --clipboard-only"))
hl.bind(mainMod .. " + CTRL + S", hl.dsp.exec_cmd(
    "hyprshot -m window -m active"))
hl.bind(mainMod .. " + CTRL + SHIFT + S", hl.dsp.exec_cmd(
    "hyprshot -m region -m active"))

-- Media controls
hl.bind(mainMod .. " + comma", hl.dsp.exec_cmd("playerctl next"))
hl.bind(mainMod .. " + period", hl.dsp.exec_cmd("playerctl play-pause"))
hl.bind(mainMod .. " + slash", hl.dsp.exec_cmd("playerctl previous"))

-- hl.dsp.exec_cmd("switch_layout.sh"))

hl.bind(mainMod .. " + X", function()
    hl.notification.create({ text = "we were previously on: " .. layout, timeout = 3000 })
    if layout == "workman" or "workman,us" then
    hl.notification.create({ text = "we were previously on: " .. layout, timeout = 3000 })
        hl.config({input={kb_layout="us,workman"}})
        layout = "us,workman"
        hl.notification.create({ text = "switching to (top branch)): " .. layout, timeout = 3000 })

    elseif layout == "us,workman" or "us" then
        hl.config({input={kb_layout="workman"}})
        layout = "workman"
        hl.notification.create({ text = "switching to (bottom branch): " .. layout, timeout = 3000 })
    end
end)

hl.bind(mainMod .. " + M", function()
    local active_window = hl.get_active_window().pid
    -- local active_window = hl.get_active_window().initial_title
    hl.exec_cmd("wpctl set-mute -p " .. active_window .. " toggle")
end)

hl.bind(mainMod .. " + SHIFT + M", hl.dsp.exec_cmd("wpctl set-mute -p 5443 toggle"))

-- Color picker

hl.bind(mainMod .. " + P", hl.dsp.exec_cmd("hyprpicker -a -u 60"))
hl.bind(mainMod .. " + SHIFT + P", hl.dsp.exec_cmd("hyprpicker -a -u 60 -f rgb"))
-- TODO: Fancy color picker
-- Color picker
-- hl.bind(mainMod .. " + P", function()
--     hl.config({
--         decoration = {
--             blur = {
--                 enabled = false
--             },
--             inactive_opacity = 1.0,
--             active_opacity = 1.0
--         }
--     })
--     hl.dsp.exec_cmd("hyprctl forcenoanims")
--     hl.dsp.exec_cmd("hyprctl forcenoblur")
-- end)

-- Open launcher when letting go of mod+space or mod
hl.bind(mainMod .. " + SPACE", hl.dsp.exec_cmd(menu), { release = true })
hl.bind(mainMod .. " + SUPER_L", hl.dsp.exec_cmd(menu), { release = true })

-- Launch apps
hl.bind(mainMod .. " + return", hl.dsp.exec_cmd(terminal))
hl.bind(mainMod .. " + SPACE + F", hl.dsp.exec_cmd(fileManager))
hl.bind(mainMod .. " + SPACE + D", hl.dsp.exec_cmd(discord))
hl.bind(mainMod .. " + SPACE + C", hl.dsp.exec_cmd(calculator))
hl.bind(mainMod .. " + SPACE + B", hl.dsp.exec_cmd(browser))
hl.bind(mainMod .. " + SPACE + M", hl.dsp.exec_cmd(mail))
hl.bind(mainMod .. " + SPACE + G", hl.dsp.exec_cmd(games))
hl.bind(mainMod .. " + SPACE + I", hl.dsp.exec_cmd(image_editor))

-- Layout
hl.bind(mainMod .. " + U", hl.dsp.window.pseudo())
hl.bind(mainMod .. " + R", hl.dsp.layout("togglesplit"))

-- Move focus
-- Arrow keys
hl.bind(mainMod .. " + left",     hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + right",    hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + up",       hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + down",     hl.dsp.focus({ direction = "down" }))

-- YNEO
hl.bind(mainMod .. " + Y",        hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + O",        hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + E",        hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + N",        hl.dsp.focus({ direction = "down" }))

-- Numpad
hl.bind(mainMod .. " + KP_Left",  hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + KP_Right", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + KP_Up",    hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + KP_Down",  hl.dsp.focus({ direction = "down" }))
hl.bind(mainMod .. " + KP_Begin", hl.dsp.focus({ direction = "down" }))
hl.bind(mainMod .. " + KP_5",     hl.dsp.focus({ direction = "down" }))

-- Swap windows
-- Arrow keys
hl.bind(mainMod .. " + CTRL + left",     hl.dsp.window.move({ direction = "left" }))
hl.bind(mainMod .. " + CTRL + right",    hl.dsp.window.move({ direction = "right" }))
hl.bind(mainMod .. " + CTRL + up",       hl.dsp.window.move({ direction = "up" }))
hl.bind(mainMod .. " + CTRL + down",     hl.dsp.window.move({ direction = "down" }))

-- YNEO
hl.bind(mainMod .. " + CTRL + Y",        hl.dsp.window.move({ direction = "left" }))
hl.bind(mainMod .. " + CTRL + O",        hl.dsp.window.move({ direction = "right" }))
hl.bind(mainMod .. " + CTRL + E",        hl.dsp.window.move({ direction = "up" }))
hl.bind(mainMod .. " + CTRL + N",        hl.dsp.window.move({ direction = "down" }))

-- Numpad
hl.bind(mainMod .. " + CTRL + KP_Left",  hl.dsp.window.move({ direction = "left" }))
hl.bind(mainMod .. " + CTRL + KP_Right", hl.dsp.window.move({ direction = "right" }))
hl.bind(mainMod .. " + CTRL + KP_Up",    hl.dsp.window.move({ direction = "up" }))
hl.bind(mainMod .. " + CTRL + KP_Down",  hl.dsp.window.move({ direction = "down" }))
hl.bind(mainMod .. " + CTRL + KP_Begin", hl.dsp.window.move({ direction = "down" }))
hl.bind(mainMod .. " + CTRL + KP_5",     hl.dsp.window.move({ direction = "down" }))

-- Resize windows
-- Arrow keys
hl.bind(mainMod .. " + SHIFT + left",
    hl.dsp.window.resize({ x = -150, y = 0, relative=true, window="activewindow" }))
hl.bind(mainMod .. " + SHIFT + right",
    hl.dsp.window.resize({ x = 150, y = 0, relative=true, window="activewindow" }))
hl.bind(mainMod .. " + SHIFT + up",
    hl.dsp.window.resize({ x = 0, y = -150, relative=true, window="activewindow" }))
hl.bind(mainMod .. " + SHIFT + down",
    hl.dsp.window.resize({ x = 0, y = 150, relative=true, window="activewindow" }))

-- YNEO
hl.bind(mainMod .. " + SHIFT + Y",
    hl.dsp.window.resize({ x = -150, y = 0, relative=true, window="activewindow" }))
hl.bind(mainMod .. " + SHIFT + O",
    hl.dsp.window.resize({ x = 150, y = 0, relative=true, window="activewindow" }))
hl.bind(mainMod .. " + SHIFT + E",
    hl.dsp.window.resize({ x = 0, y = -150, relative=true, window="activewindow" }))
hl.bind(mainMod .. " + SHIFT + N",
    hl.dsp.window.resize({ x = 0, y = 150, relative=true, window="activewindow" }))

-- Numpad
hl.bind(mainMod .. " + SHIFT + KP_Left",
    hl.dsp.window.resize({ x = -150, y = 0, relative=true, window="activewindow" }))
hl.bind(mainMod .. " + SHIFT + KP_Right",
    hl.dsp.window.resize({ x = 150, y = 0, relative=true, window="activewindow" }))
hl.bind(mainMod .. " + SHIFT + KP_Up",
    hl.dsp.window.resize({ x = 0, y = -150, relative=true, window="activewindow" }))
hl.bind(mainMod .. " + SHIFT + KP_Down",
    hl.dsp.window.resize({ x = 0, y = 150, relative=true, window="activewindow" }))
hl.bind(mainMod .. " + SHIFT + KP_Begin",
    hl.dsp.window.resize({ x = 0, y = 150, relative=true, window="activewindow" }))
hl.bind(mainMod .. " + SHIFT + KP_5",
    hl.dsp.window.resize({ x = 0, y = 150, relative=true, window="activewindow" }))

-- Switch workspaces with mainMod + [0-9]
-- Move active window to a workspace with mainMod + SHIFT + [0-9]
for i = 1, 9 do
  local key = i % 10   -- 10 maps to key 0
    hl.bind(mainMod .. " + " .. key,        hl.dsp.focus({ workspace = i}))
    hl.bind(mainMod .. " + CTRL + " .. key, hl.dsp.window.move({ workspace = i }))
end

-- -- TODO: Duplicate with numpad
-- for i = 1, 10 do
--     local key = i % 10 -- 10 maps to key 0
--     hl.bind(mainMod .. " + KP_" .. key,             hl.dsp.focus({ workspace = i}))
--     hl.bind(mainMod .. " + SHIFT + KP_" .. key,     hl.dsp.window.move({ workspace = i }))
-- end

-- Scroll through existing workspaces with mainMod + scroll
--hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
--hl.bind(mainMod .. " + mouse_up",   hl.dsp.focus({ workspace = "e-1" }))

-- Move/resize windows with mainMod + LMB/RMB and dragging
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(),   { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Laptop multimedia keys for volume and LCD brightness
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),      { locked = true, repeating = true })
hl.bind("XF86AudioMute",        hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),     { locked = true, repeating = true })
hl.bind("XF86AudioMicMute",     hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),   { locked = true, repeating = true })
hl.bind("XF86MonBrightnessUp",  hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"),                  { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown",hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"),                  { locked = true, repeating = true })

-- Requires playerctl
hl.bind("XF86AudioNext",  hl.dsp.exec_cmd("playerctl next"),       { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay",  hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev",  hl.dsp.exec_cmd("playerctl previous"),   { locked = true })
