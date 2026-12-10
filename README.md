# .dotfiles

These are my dotfiles. There are many like them, but these ones are mine.

## Installing without Nix

Clone the repo, then run the install script:

> :warning: **This will replace your current dot files in your $HOME**. Be very careful here!

```bash
git clone https://github.com/RhydianJenkins/dotfiles.git
cd dotfiles
./install.sh
```

This symlinks everything in `dotfiles/` straight into `$HOME`, and every
app config under `.config/` into `~/.config`. After a shell restart,
functions, aliases, and other personal customisations should be applied.

### Tmuxifier

While Tmuxifier config is present, the binary will need to be manually added to `$PATH`.

```bash
git clone https://github.com/jimeh/tmuxifier.git ~/.tmuxifier.git
sudo ln -s ~/.tmuxifier.git/bin/tmuxifier /usr/local/bin/tmuxifier
```

## Nerd Fonts

If not using nix, you'll need to download a [NerdFont](https://github.com/ryanoasis/nerd-fonts/tree/master/patched-fonts) for icons.

After downloading some `.tff` files, place them in the `$HOME/.local/share/fonts/NerdFonts` directory and set your terminal font to that nerd font.
