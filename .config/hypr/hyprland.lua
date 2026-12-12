hl.config({
    animations = {
        enabled = false,
    },
    decoration = {
        blur = {
            enabled = true,
            passes = 1,
            size = 3,
        },
        rounding = 5,
    },
    general = {
        border_size = 2,
        col = {
            active_border = {
                colors = {"rgba(33ccffee)", "rgba(00ff99ee)"},
                angle = 45,
            },
            inactive_border = "0xaa595959",
        },
        gaps_in = 1,
        gaps_out = 1,
    },
    input = {
        kb_layout = "gb",
        kb_options = "caps:escape",
        repeat_delay = 200,
        repeat_rate = 40,
        sensitivity = -0.5,
        touchpad = {
            clickfinger_behavior = true,
            natural_scroll = true,
            tap_to_click = false,
        },
    },
})

hl.monitor({
    output = "eDP-1",
    disabled = false,
    mode = "2880x1800@90.00Hz",
    position = "5280x1260",
    scale = 2,
    cm = "srgb",
})

hl.layer_rule({
    match = { namespace = "^hypr-network-manager$" },
    blur = true,
})

hl.layer_rule({
    match = { namespace = "^hypr-network-manager-dismiss$" },
    order = 1,
})

hl.unbind("ALT + Return")
hl.bind("ALT + Return", hl.dsp.exec_cmd("wezterm"))
hl.unbind("ALT + space")
hl.bind("ALT + space", hl.dsp.exec_cmd("pkill wofi || wofi --show drun"))
hl.unbind("SUPER + V")
hl.bind("SUPER + V", hl.dsp.exec_cmd("pkill wofi || cliphist list | wofi -S dmenu --pre-display-cmd \"echo '%s' | cut -f 2\" --prompt \"Clipboard History\" | cliphist decode | wl-copy"))
hl.unbind("SHIFT + ALT + Q")
hl.bind("ALT + SHIFT + Q", hl.dsp.window.close())
hl.unbind("SHIFT + ALT + Space")
hl.bind("ALT + SHIFT + Space", hl.dsp.window.float({ action = "toggle" }))
hl.unbind("SHIFT + ALT + S")
hl.bind("ALT + SHIFT + S", hl.dsp.exec_cmd("grim -g \"$(slurp)\" - | wl-copy"))
hl.unbind("ALT + P")
hl.bind("ALT + P", hl.dsp.exec_cmd("pkill wofi || wofi-pass -sic"))
hl.unbind("ALT + BACKSPACE")
hl.bind("ALT + BACKSPACE", hl.dsp.exec_cmd("~/.local/bin/wofi-power"))
hl.unbind("ALT + h")
hl.bind("ALT + h", hl.dsp.focus({ direction = "left" }))
hl.unbind("ALT + j")
hl.bind("ALT + j", hl.dsp.focus({ direction = "down" }))
hl.unbind("ALT + k")
hl.bind("ALT + k", hl.dsp.focus({ direction = "up" }))
hl.unbind("ALT + l")
hl.bind("ALT + l", hl.dsp.focus({ direction = "right" }))
hl.unbind("SHIFT + ALT + h")
hl.bind("ALT + SHIFT + h", hl.dsp.window.move({ direction = "left" }))
hl.unbind("SHIFT + ALT + j")
hl.bind("ALT + SHIFT + j", hl.dsp.window.move({ direction = "down" }))
hl.unbind("SHIFT + ALT + k")
hl.bind("ALT + SHIFT + k", hl.dsp.window.move({ direction = "up" }))
hl.unbind("SHIFT + ALT + l")
hl.bind("ALT + SHIFT + l", hl.dsp.window.move({ direction = "right" }))
hl.unbind("ALT + 1")
hl.bind("ALT + 1", hl.dsp.focus({ workspace = 1 }))
hl.unbind("ALT + 2")
hl.bind("ALT + 2", hl.dsp.focus({ workspace = 2 }))
hl.unbind("ALT + 3")
hl.bind("ALT + 3", hl.dsp.focus({ workspace = 3 }))
hl.unbind("ALT + 4")
hl.bind("ALT + 4", hl.dsp.focus({ workspace = 4 }))
hl.unbind("ALT + 5")
hl.bind("ALT + 5", hl.dsp.focus({ workspace = 5 }))
hl.unbind("ALT + 6")
hl.bind("ALT + 6", hl.dsp.focus({ workspace = 6 }))
hl.unbind("ALT + 7")
hl.bind("ALT + 7", hl.dsp.focus({ workspace = 7 }))
hl.unbind("ALT + 8")
hl.bind("ALT + 8", hl.dsp.focus({ workspace = 8 }))
hl.unbind("ALT + 9")
hl.bind("ALT + 9", hl.dsp.focus({ workspace = 9 }))
hl.unbind("ALT + 0")
hl.bind("ALT + 0", hl.dsp.focus({ workspace = 10 }))
hl.unbind("SHIFT + ALT + 1")
hl.bind("ALT + SHIFT + 1", hl.dsp.window.move({ workspace = 1 }))
hl.unbind("SHIFT + ALT + 2")
hl.bind("ALT + SHIFT + 2", hl.dsp.window.move({ workspace = 2 }))
hl.unbind("SHIFT + ALT + 3")
hl.bind("ALT + SHIFT + 3", hl.dsp.window.move({ workspace = 3 }))
hl.unbind("SHIFT + ALT + 4")
hl.bind("ALT + SHIFT + 4", hl.dsp.window.move({ workspace = 4 }))
hl.unbind("SHIFT + ALT + 5")
hl.bind("ALT + SHIFT + 5", hl.dsp.window.move({ workspace = 5 }))
hl.unbind("SHIFT + ALT + 6")
hl.bind("ALT + SHIFT + 6", hl.dsp.window.move({ workspace = 6 }))
hl.unbind("SHIFT + ALT + 7")
hl.bind("ALT + SHIFT + 7", hl.dsp.window.move({ workspace = 7 }))
hl.unbind("SHIFT + ALT + 8")
hl.bind("ALT + SHIFT + 8", hl.dsp.window.move({ workspace = 8 }))
hl.unbind("SHIFT + ALT + 9")
hl.bind("ALT + SHIFT + 9", hl.dsp.window.move({ workspace = 9 }))
hl.unbind("SHIFT + ALT + 0")
hl.bind("ALT + SHIFT + 0", hl.dsp.window.move({ workspace = 10 }))
hl.unbind("XF86AudioRaiseVolume")
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%+"))
hl.unbind("XF86AudioLowerVolume")
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"))
hl.unbind("XF86AudioMute")
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"))
hl.unbind("XF86AudioMicMute")
hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"))
hl.unbind("ALT + mouse:272")
hl.bind("ALT + mouse:272", hl.dsp.window.drag(), {
    mouse = true,
})
hl.unbind("ALT + mouse:273")
hl.bind("ALT + mouse:273", hl.dsp.window.resize(), {
    mouse = true,
})
hl.unbind("switch:off:Lid Switch")
hl.bind("switch:off:Lid Switch", hl.dsp.exec_cmd("hyprctl keyword monitor \"eDP-1,preferred,auto,auto\""), {
    locked = true,
})
hl.unbind("switch:on:Lid Switch")
hl.bind("switch:on:Lid Switch", hl.dsp.exec_cmd("hyprctl keyword monitor \"eDP-1,disable\""), {
    locked = true,
})

-- Startup / shutdown
--
-- This is what Home Manager's Hyprland module normally generates itself
-- (wayland.windowManager.hyprland.systemd.enable), reproduced by hand here
-- since this file now replaces its generated entrypoint. One deliberate
-- change from the generated version: "start" only *starts*
-- hyprland-session.target, it never stops it first.
--
-- hyprland-session.target binds graphical-session.target, which waybar,
-- hyprpaper, dunst, cliphist, the portals etc. are all PartOf=. Starting an
-- already-active target is a harmless no-op, but stopping it tears down
-- that whole session (PropagatesStopTo=graphical-session.target). The
-- generated version did "stop && start" unconditionally, which is fine the
-- first time hyprland.start fires (nothing to stop yet) but is destructive
-- if it ever fires again later in the session — which is exactly what used
-- to make waybar vanish whenever HyprMod was opened. Starting only avoids
-- that trap entirely.
hl.on("hyprland.start", function()
    hl.exec_cmd("dbus-update-activation-environment --systemd DISPLAY HYPRLAND_INSTANCE_SIGNATURE WAYLAND_DISPLAY XDG_CURRENT_DESKTOP XDG_SESSION_TYPE && systemctl --user start hyprland-session.target")
end)

hl.on("hyprland.shutdown", function()
    os.execute("systemctl --user stop hyprland-session.target && sleep 0.1")
end)
