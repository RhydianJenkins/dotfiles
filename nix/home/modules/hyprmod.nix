{
  config,
  lib,
  pkgs,
  ...
}:

let
  guiConfigRepoPath = "${config.home.homeDirectory}/dotfiles/.config/hypr/hyprland-gui.lua";
in
{
  home.packages = [ pkgs.hyprmod ];

  xdg.configFile."hypr/hyprland-gui.lua".source =
    config.lib.file.mkOutOfStoreSymlink guiConfigRepoPath;

  dconf.settings."io/github/bluemancz/hyprmod" = {
    config-path = guiConfigRepoPath;
  };

  # Fallback for before the dconf value above takes effect (e.g. a brand
  # new profile): if HyprMod ever saves to the default managed path anyway
  # and clobbers the symlink with a plain file, recover the edit into the
  # repo on the next `home-manager switch` instead of losing it.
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
