{ config, lib, pkgs, ... }:

let
  inherit (lib.generators) mkLuaInline;

  # Builds a raw Lua expression that concatenates the "mod" local variable
  # (defined below via `_var`) with a literal suffix, e.g. modKey " + SHIFT + Q"
  # becomes the Lua expression `mod .. " + SHIFT + Q"`.
  modKey = suffix: mkLuaInline ''mod .. "${suffix}"'';

  # A bind entry: `_args` are rendered as separate arguments to `hl.bind(...)`.
  bind = args: { _args = args; };
in

{
  imports = [
    ./wofi.nix
    ./waybar.nix
    ./hyprpaper.nix
  ];

  home.packages = with pkgs; [
    grim
    slurp
  ];

  home.pointerCursor = {
    enable = true;
    name = "Vanilla-DMZ";
    package = pkgs.vanilla-dmz;
    hyprcursor.enable = true;
  };

  wayland.windowManager.hyprland = {
    enable = true;
    configType = "lua";
    package = pkgs.hyprland;
    xwayland.enable = true;

    settings = {
      mod = {
        _var = "ALT";
      };

      monitor = [
        { output = ""; mode = "preferred"; position = "auto"; scale = "auto"; }
      ];

      config = {
        general = {
          gaps_in = 1;
          gaps_out = 2;
          border_size = 2;
          col = {
            active_border = {
              colors = [ "rgba(33ccffee)" "rgba(00ff99ee)" ];
              angle = 45;
            };
            inactive_border = "rgba(595959aa)";
          };
        };

        decoration = {
          rounding = 5;
          blur = {
            enabled = true;
            size = 3;
            passes = 1;
          };
        };

        animations = {
          enabled = false;
        };

        input = {
          kb_layout = "gb";
          kb_options = "caps:escape";
          repeat_delay = 200;
          repeat_rate = 40;
          sensitivity = -0.5; # mouse sensitivity; range is -1.0 to 1.0
          touchpad = {
            natural_scroll = true;
            tap_to_click = false;
            clickfinger_behavior = true;
          };
        };
      };

      on = {
        _args = [
          "hyprland.start"
          (mkLuaInline ''
            function()
              hl.exec_cmd("systemctl --user start waybar")
            end
          '')
        ];
      };

      bind = [
        (bind [ (modKey " + Return") (mkLuaInline ''hl.dsp.exec_cmd("wezterm")'') ])
        (bind [ (modKey " + space") (mkLuaInline ''hl.dsp.exec_cmd("pkill wofi || wofi --show drun")'') ])
        (bind [ "SUPER + V" (mkLuaInline ''hl.dsp.exec_cmd([[pkill wofi || cliphist list | wofi -S dmenu --pre-display-cmd "echo '%s' | cut -f 2" --prompt "Clipboard History" | cliphist decode | wl-copy]])'') ])
        (bind [ (modKey " + SHIFT + Q") (mkLuaInline ''hl.dsp.window.close()'') ])
        (bind [ (modKey " + SHIFT + Space") (mkLuaInline ''hl.dsp.window.float()'') ])
        (bind [ (modKey " + SHIFT + S") (mkLuaInline ''hl.dsp.exec_cmd([[grim -g "$(slurp)" - | wl-copy]])'') ])
        (bind [ (modKey " + P") (mkLuaInline ''hl.dsp.exec_cmd("pkill wofi || wofi-pass -sic")'') ])
        (bind [ (modKey " + BACKSPACE") (mkLuaInline ''hl.dsp.exec_cmd("~/.local/bin/wofi-power")'') ])

        # Move focus with hjkl
        (bind [ (modKey " + h") (mkLuaInline ''hl.dsp.focus({ direction = "l" })'') ])
        (bind [ (modKey " + j") (mkLuaInline ''hl.dsp.focus({ direction = "d" })'') ])
        (bind [ (modKey " + k") (mkLuaInline ''hl.dsp.focus({ direction = "u" })'') ])
        (bind [ (modKey " + l") (mkLuaInline ''hl.dsp.focus({ direction = "r" })'') ])
        (bind [ (modKey " + SHIFT + h") (mkLuaInline ''hl.dsp.window.move({ direction = "l" })'') ])
        (bind [ (modKey " + SHIFT + j") (mkLuaInline ''hl.dsp.window.move({ direction = "d" })'') ])
        (bind [ (modKey " + SHIFT + k") (mkLuaInline ''hl.dsp.window.move({ direction = "u" })'') ])
        (bind [ (modKey " + SHIFT + l") (mkLuaInline ''hl.dsp.window.move({ direction = "r" })'') ])

        # Switch workspaces (0-9)
        (bind [ (modKey " + 1") (mkLuaInline ''hl.dsp.focus({ workspace = 1 })'') ])
        (bind [ (modKey " + 2") (mkLuaInline ''hl.dsp.focus({ workspace = 2 })'') ])
        (bind [ (modKey " + 3") (mkLuaInline ''hl.dsp.focus({ workspace = 3 })'') ])
        (bind [ (modKey " + 4") (mkLuaInline ''hl.dsp.focus({ workspace = 4 })'') ])
        (bind [ (modKey " + 5") (mkLuaInline ''hl.dsp.focus({ workspace = 5 })'') ])
        (bind [ (modKey " + 6") (mkLuaInline ''hl.dsp.focus({ workspace = 6 })'') ])
        (bind [ (modKey " + 7") (mkLuaInline ''hl.dsp.focus({ workspace = 7 })'') ])
        (bind [ (modKey " + 8") (mkLuaInline ''hl.dsp.focus({ workspace = 8 })'') ])
        (bind [ (modKey " + 9") (mkLuaInline ''hl.dsp.focus({ workspace = 9 })'') ])
        (bind [ (modKey " + 0") (mkLuaInline ''hl.dsp.focus({ workspace = 10 })'') ])

        # Move active window to workspace (0-9)
        (bind [ (modKey " + SHIFT + 1") (mkLuaInline ''hl.dsp.window.move({ workspace = 1 })'') ])
        (bind [ (modKey " + SHIFT + 2") (mkLuaInline ''hl.dsp.window.move({ workspace = 2 })'') ])
        (bind [ (modKey " + SHIFT + 3") (mkLuaInline ''hl.dsp.window.move({ workspace = 3 })'') ])
        (bind [ (modKey " + SHIFT + 4") (mkLuaInline ''hl.dsp.window.move({ workspace = 4 })'') ])
        (bind [ (modKey " + SHIFT + 5") (mkLuaInline ''hl.dsp.window.move({ workspace = 5 })'') ])
        (bind [ (modKey " + SHIFT + 6") (mkLuaInline ''hl.dsp.window.move({ workspace = 6 })'') ])
        (bind [ (modKey " + SHIFT + 7") (mkLuaInline ''hl.dsp.window.move({ workspace = 7 })'') ])
        (bind [ (modKey " + SHIFT + 8") (mkLuaInline ''hl.dsp.window.move({ workspace = 8 })'') ])
        (bind [ (modKey " + SHIFT + 9") (mkLuaInline ''hl.dsp.window.move({ workspace = 9 })'') ])
        (bind [ (modKey " + SHIFT + 0") (mkLuaInline ''hl.dsp.window.move({ workspace = 10 })'') ])

        # Volume control
        (bind [ "XF86AudioRaiseVolume" (mkLuaInline ''hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%+")'') ])
        (bind [ "XF86AudioLowerVolume" (mkLuaInline ''hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-")'') ])
        (bind [ "XF86AudioMute" (mkLuaInline ''hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle")'') ])
        (bind [ "XF86AudioMicMute" (mkLuaInline ''hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle")'') ])

        # Mouse move/resize
        (bind [ (modKey " + mouse:272") (mkLuaInline ''hl.dsp.window.drag()'') { mouse = true; } ])
        (bind [ (modKey " + mouse:273") (mkLuaInline ''hl.dsp.window.resize()'') { mouse = true; } ])

        # Lid switch. As of Hyprland 0.57.2 these never fire (libinput sees
        # the switch, but it doesn't reach Hyprland's bind dispatch), and
        # "hyprctl keyword" itself returns "unknown request" under the Lua
        # config system anyway. The actual handling happens via the
        # hypr-lid-switch service below, which watches logind's LidClosed
        # property and uses "hyprctl eval" instead. Left in place in case
        # both issues get fixed in a future Hyprland release.
        (bind [ "switch:off:Lid Switch" (mkLuaInline ''hl.dsp.exec_cmd([[hyprctl keyword monitor "eDP-1,preferred,auto,auto"]])'') { locked = true; } ])
        (bind [ "switch:on:Lid Switch" (mkLuaInline ''hl.dsp.exec_cmd([[hyprctl keyword monitor "eDP-1,disable"]])'') { locked = true; } ])
      ];
    };
  };

  # Workaround for the above: turn the laptop panel off/on based on
  # logind's lid state directly, since Hyprland's own switch bind doesn't
  # currently fire for the lid switch.
  systemd.user.services.hypr-lid-switch = {
    Unit = {
      After = [ "graphical-session.target" ];
      StartLimitBurst = 10;
      StartLimitIntervalSec = 30;
    };
    Install.WantedBy = [ "graphical-session.target" ];
    Service = {
      ExecStart = "%h/.local/bin/hypr-lid-switch";
      Restart = "on-failure";
      RestartSec = 2;
    };
  };

  home.file.".local/bin/hypr-lid-switch" = {
    text = ''
      #!/usr/bin/env bash
      # Turns the laptop panel off/on in response to the lid switch.
      #
      # Works around two Hyprland 0.57.2 issues: the "switch:on/off:Lid
      # Switch" bind never fires (libinput sees the switch, Hyprland's
      # bind dispatch doesn't), and "hyprctl keyword" itself returns
      # "unknown request" under the Lua config system. So this polls
      # logind's LidClosed property directly and reconfigures the
      # monitor via "hyprctl eval" instead.
      set -euo pipefail

      state=""
      while true; do
        closed=$(busctl get-property org.freedesktop.login1 /org/freedesktop/login1 \
          org.freedesktop.login1.Manager LidClosed 2>/dev/null | awk '{print $2}')

        if [[ -n "$closed" && "$closed" != "$state" ]]; then
          state="$closed"
          if [[ "$state" == "true" ]]; then
            hyprctl eval 'hl.monitor({output = "eDP-1", disabled = true})'
          else
            hyprctl eval 'hl.monitor({output = "eDP-1", disabled = false, mode = "preferred", position = "auto", scale = "auto"})'
          fi
        fi

        sleep 1
      done
    '';
    executable = true;
  };
}
