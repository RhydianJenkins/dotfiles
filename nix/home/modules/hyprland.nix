{
  config,
  pkgs,
  ...
}:

{
  imports = [
    ./wofi.nix
    ./waybar.nix
    ./hyprpaper.nix
    ./hypr-network-manager.nix
  ];

  home.packages = with pkgs; [
    grim
    slurp
  ];

  # Hand-edited Hyprland Lua settings, kept in the dotfiles repo so they're
  # git tracked. Symlinked out-of-store (rather than copied into the Nix
  # store) so editing the file in place and running `hyprctl reload` picks
  # up changes immediately, with no rebuild needed.
  #
  # This overrides the `hypr/hyprland.lua` entry that Home Manager's
  # Hyprland module generates itself (it only sets `text`, which falls
  # back to a `source` derived from it at `mkDefault` priority; our
  # `source` here, at normal priority, wins). That's why the systemd
  # session startup/shutdown hooks it would normally template in are
  # instead hand-written directly in hyprland.lua below.
  xdg.configFile."hypr/hyprland.lua".source =
    config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/dotfiles/.config/hypr/hyprland.lua";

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

    # Unused (the generated hyprland.lua this would appear in is replaced
    # by the xdg.configFile override above) — just non-empty so the
    # module doesn't warn that systemd.enable is set with no configuration.
    extraConfig = "-- see .config/hypr/hyprland.lua in the dotfiles repo";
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
