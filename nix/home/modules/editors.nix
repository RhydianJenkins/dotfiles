{ pkgs, ... }:

{
  home.packages = with pkgs; [
    ripgrep
    fd
    luarocks
    luajit
    tree-sitter
    rPackages.treesitter
    julia
    openjdk
    neovim-unwrapped
  ];

  # make .config/nvim directory writable for vim.pack lockfile
  home.file.".config/nvim/after".source = ../../../.config/nvim/after;
  home.file.".config/nvim/init.lua".source = ../../../.config/nvim/init.lua;
  home.file.".config/nvim/lua".source = ../../../.config/nvim/lua;
  home.file.".vimrc".source = ../../../dotfiles/.vimrc;

  home.sessionVariables = {
    EDITOR = "nvim";
    VISUAL = "nvim";
  };
}
