---------------------
---- MY PROGRAMS ----
---------------------

-- Set programs that you use
local terminal = "kitty"
local fileManager = "nautilus"
local menu = "hyprlauncher"

-------------------
---- AUTOSTART ----
-------------------



hl.on("hyprland.start", function()
hl.exec_cmd(terminal)
hl.exec_cmd("waybar")
hl.exec_cmd("openrgb")
hl.exec_cmd("hyprpaper")
end)

hl.config({misc = {disable_splash_rendering = true}})





---------
--Binds--
---------


local mainMod = "SUPER" -- Sets "Windows" key as main modifier

--applications
hl.bind(mainMod .. " + RETURN", hl.dsp.exec_cmd(terminal))
hl.bind("SUPER + B", hl.dsp.exec_cmd("firefox"))
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(fileManager))       --File manager
hl.bind("SUPER + Space", hl.dsp.exec_cmd("fuzzel"))    --App search

--Hyprlock
hl.bind("SUPER + L", hl.dsp.exec_cmd("hyprlock"))


--Media controll
hl.bind(mainMod .. " + D", hl.dsp.exec_cmd("playerctl play-pause"))
hl.bind(mainMod .. " + S", hl.dsp.exec_cmd("playerctl next"))
hl.bind(mainMod .. " + A", hl.dsp.exec_cmd("playerctl previous"))
--requires playerctl
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked = true })
hl.bind("ALT + Z", hl.dsp.exec_cmd([[grim -g "$(slurp)" -t ppm - | satty --filename -]]))

--volume
hl.bind("ALT + bracketright", hl.dsp.exec_cmd("pamixer -i 5"))
hl.bind("ALT + bracketleft", hl.dsp.exec_cmd("pamixer -d 5"))
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("pamixer -i 5"), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("pamixer -d 5"), { locked = true, repeating = true })
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("pamixer -t"), { locked = true })
hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd("pamixer --default-source -t"), { locked = true })


--Brightness--
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl set 5%+"), { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl set 5%-"), { locked = true, repeating = true })


--window actions
hl.bind(mainMod .. " + P", hl.dsp.window.pseudo())
hl.bind(mainMod .. " + V", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + J", hl.dsp.layout("togglesplit")) -- dwindle only

-- Move/resize windows with mainMod + LMB/RMB and dragging
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Move focus with mainMod + arrow keys
hl.bind(mainMod .. " + left", hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + up", hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + down", hl.dsp.focus({ direction = "down" }))

--workspaces
for i = 1, 10 do
    local key = i % 10 -- 10 maps to key 0
    hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ workspace = i }))
    hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
    end

    -- Scroll through existing workspaces with mainMod + scroll
    hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
    hl.bind(mainMod .. " + mouse_up", hl.dsp.focus({ workspace = "e-1" }))


    --hidden workspace
    hl.bind(mainMod .. " + X", hl.dsp.workspace.toggle_special("magic"))
    hl.bind(mainMod .. " + SHIFT + X", hl.dsp.window.move({ workspace = "special:magic" }))
















