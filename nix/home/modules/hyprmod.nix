{ config, lib, pkgs, ... }:

let
  guiConfigRepoPath = "${config.home.homeDirectory}/dotfiles/.config/hypr/hyprland-gui.lua";
in
{
  home.packages = [ pkgs.hyprmod ];

  xdg.configFile."hypr/hyprland-gui.lua".source = config.lib.file.mkOutOfStoreSymlink guiConfigRepoPath;

  # HyprMod's Save does an atomic write (temp file + rename) straight onto
  # its managed path. Left at the default ~/.config/hypr/hyprland-gui.lua,
  # that rename replaces the out-of-store symlink above with a plain file,
  # so the repo copy never changes and `git status` stays empty. Pointing
  # HyprMod's own "Config file path" setting at the repo file directly
  # makes it write there instead, so Save produces an immediate Git diff.
  # Hyprland still loads ~/.config/hypr/hyprland-gui.lua via the symlink
  # above, which resolves to this same file.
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
