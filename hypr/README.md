# Hyprland config

[Hyprland](https://hyprland.org) settings, edited either by hand or live with
[HyprMod](https://github.com/BlueManCZ/hyprmod).

## How this fits together

- `.config/hypr/hyprland-gui.lua` is the single real settings file: monitors,
  binds, decoration, input, etc. It's plain Hyprland Lua, so you can edit it
  directly in a text editor.
- `nix/home/modules/hyprland.nix` has Home Manager generate Hyprland's actual
  entrypoint, `~/.config/hypr/hyprland.lua`, which just does
  `require("hyprland-gui")` to load this file. That keeps Hyprland's packaging
  and systemd session wiring managed by Nix, without putting the settings
  themselves in Nix.
- `nix/home/modules/hyprmod.nix` symlinks `~/.config/hypr/hyprland-gui.lua`
  out-of-store to `hypr/.config/hypr/hyprland-gui.lua` in this repo, and
  installs the `hyprmod` package.

Open the HyprMod app (or run `hyprmod`) to tweak settings with live preview.
Every "Save" in the GUI writes straight to this file, so `git status` will
show the diff — review and commit it like any other change.

Note: HyprMod rewrites the sections it manages (binds, window rules, etc.) as
flat, explicit entries. If you hand-edit this file with loops or other Lua
cleverness, expect HyprMod to flatten them back out the next time you hit
Save in the GUI.
