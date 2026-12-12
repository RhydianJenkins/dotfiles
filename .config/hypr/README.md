# Hyprland config

[Hyprland](https://hyprland.org) settings, hand-edited.

## How this fits together

- `.config/hypr/hyprland.lua` is the single real settings file: monitors, binds, decoration, input, the systemd session startup/shutdown hooks, etc. It's plain Hyprland Lua, so you can edit it directly in a text editor.
- `nix/home/modules/hyprland.nix` symlinks it out-of-store to `~/.config/hypr/hyprland.lua` — the exact path Hyprland loads, and the same path Home Manager's Hyprland module would otherwise generate itself. That override means edits here take effect immediately with `hyprctl reload`, no `home-manager switch` needed, while Nix still manages Hyprland's packaging and the `hyprland-session.target` systemd unit.

After editing, run `hyprctl reload` to apply, then `git status`/`git diff` in this repo to review and commit the change.
