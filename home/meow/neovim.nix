{ pkgs, ... }:

{
  programs.neovim = {
    enable = true;
    defaultEditor = true;
    viAlias = true;
    vimAlias = true;
    extraPackages = with pkgs; [
      gcc
      gnumake
      tree-sitter
      ripgrep
      fd
      fzf
      lazygit
      nodejs
      unzip
      curl
      nil
      statix
      nixfmt
      lua-language-server
      stylua
    ];
  };
  xdg.configFile."nvim" = {
    source = ./nvim;
    recursive = true;
  };
}
