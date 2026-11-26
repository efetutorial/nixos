{ pkgs, ... }:

{
  imports = [ ./kitty.nix ];

  home.username = "meow";
  home.homeDirectory = "/home/meow";
  home.stateVersion = "26.05";

  programs.home-manager.enable = true;
  # This migration manages application files without changing font rendering.
  fonts.fontconfig.enable = false;
  xdg.enable = true;
  xdg.configFile."mako/config".source = ./mako.conf;

  # LazyVim: config from ./nvim, tools it expects from Nix.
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
      nixfmt
      lua-language-server
      stylua
    ];
  };
  xdg.configFile."nvim" = {
    source = ./nvim;
    recursive = true;
  };
  xdg.configFile."gtk-3.0/gtk.css".source = ./gtk.css;
  xdg.configFile."gtk-4.0/gtk.css".source = ./gtk4.css;
}
