{ pkgs, ... }:

{
  imports = [
    ./wofi.nix
    ./waybar.nix
    ./hyprpaper.nix
    ./hyprmod.nix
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

    # All real settings live in the hand-written, git-tracked
    # ../../../hypr/.config/hypr/hyprland-gui.lua, out-of-store symlinked by
    # ./hyprmod.nix so HyprMod's GUI can edit it live. This just points
    # Hyprland's generated entrypoint at it.
    extraConfig = ''
      require("hyprland-gui")
    '';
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
