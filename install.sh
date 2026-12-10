#!/usr/bin/env bash

SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" &> /dev/null && pwd )"

read -r -p "WARNING: You're about to relace your current dotfiles with these new ones. Are you sure? [y/N] " response
if ! [[ "$response" =~ ^([yY][eE][sS]|[yY])$ ]]; then
    echo "Exiting without executing"
    exit 1
fi

# Just link and erase all dotfiles to $HOME
ln -sf $SCRIPT_DIR/dotfiles/.[a-z]* ~/
ln -sf $SCRIPT_DIR/scripts ~/.scripts

# Link each app's config under .config (hypr, i3, nvim, tmux, nano,
# wezterm, zsh, ...) straight into ~/.config
mkdir -p ~/.config
for dir in "$SCRIPT_DIR"/.config/*/; do
    ln -sfn "$dir" ~/.config/"$(basename "$dir")"
done

# zsh only reads $ZDOTDIR/.zshrc if something points ZDOTDIR there first,
# and ~/.zshenv is the one file zsh always reads regardless of ZDOTDIR.
echo 'export ZDOTDIR="$HOME/.config/zsh"' > ~/.zshenv

echo "Dotfiles linked. "

read -r -p "Install all packages listed in pkglist? [y/N] " response
if ! [[ "$response" =~ ^([yY][eE][sS]|[yY])$ ]]; then
    echo "Exiting without installing packages"
    exit 1
fi

sudo apt-get update && sudo apt-get install $(cat "$SCRIPT_DIR/pkglist")
