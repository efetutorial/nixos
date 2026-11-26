{ ... }:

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
  xdg.configFile."gtk-3.0/gtk.css".source = ./gtk.css;
  xdg.configFile."gtk-4.0/gtk.css".source = ./gtk4.css;
}
