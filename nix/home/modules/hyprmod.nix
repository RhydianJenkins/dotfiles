{ config, lib, pkgs, ... }:

let
  guiConfigRepoPath = "${config.home.homeDirectory}/dotfiles/hypr/.config/hypr/hyprland-gui.lua";
in
{
  home.packages = [ pkgs.hyprmod ];

  xdg.configFile."hypr/hyprland-gui.lua".source = config.lib.file.mkOutOfStoreSymlink guiConfigRepoPath;

  home.activation.hyprmodGuiStraySync = lib.hm.dag.entryBefore [ "checkLinkTargets" ] ''
    live="${config.home.homeDirectory}/.config/hypr/hyprland-gui.lua"
    repo="${guiConfigRepoPath}"
    if [[ -f "$live" && ! -L "$live" ]]; then
      if [[ -s "$live" ]]; then
        run cp "$live" "$repo"
      fi
      run rm -f "$live"
    fi
  '';
}
