{ config, pkgs, ... }:

{
  imports = [
    ./editors.nix
    ./git.nix
  ];

  home.packages = with pkgs; [
    fzf
    tmux
    (writeShellScriptBin "git-workspace" (builtins.readFile ../../../scripts/git-workspace))
    (writeShellScriptBin "go-replace" (builtins.readFile ../../../scripts/go-replace))
    (writeShellScriptBin "mux" (builtins.readFile ../../../scripts/mux))
  ];

  home.file = {
    ".aliases".source = ../../../dotfiles/.aliases;
    ".functions".source = ../../../dotfiles/.functions;
    ".inputrc".source = ../../../dotfiles/.inputrc;
    ".tmuxifier".source = ../../../dotfiles/.tmuxifier;
    # tmux and nano both look under $XDG_CONFIG_HOME themselves, so these
    # live in ../../../.config alongside the other XDG app configs.
    ".config/tmux/tmux.conf".source = ../../../.config/tmux/tmux.conf;
    ".config/nano/nanorc".source = ../../../.config/nano/nanorc;
  };

  home.shell.enableZshIntegration = true;

  # auto-suggests `nix shell nixpkgs#pkg -c cmd` for commands not on PATH
  programs.nix-index-database.comma.enable = true;

  programs.wezterm = {
    enable = true;
    extraConfig = builtins.readFile ../../../.config/wezterm/wezterm.lua;
  };

  programs.zsh = {
    enable = true;
    enableCompletion = true;
    syntaxHighlighting.enable = true;

    # Relocates .zshrc (and the ZDOTDIR shim) to ~/.config/zsh, matching
    # the repo source at ../../../.config/zsh/.zshrc.
    dotDir = "${config.xdg.configHome}/zsh";

    initContent = builtins.readFile ../../../.config/zsh/.zshrc;

    oh-my-zsh = {
      enable = true;
      theme = "gallois";

      plugins = [
        "fzf"
        "z"
        "sudo"
        "colored-man-pages"
        "command-not-found"
        "aliases"
        "extract"
        "kubectl"
        "tmux"
      ];
    };
  };
}
