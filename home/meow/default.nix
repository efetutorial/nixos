{ ... }:

{
  imports = [ ../../modules/desktop/kitty.nix ];

  home.username = "meow";
  home.homeDirectory = "/home/meow";
  home.stateVersion = "26.05";

  programs.home-manager.enable = true;
  # This migration manages application files without changing font rendering.
  fonts.fontconfig.enable = false;
  xdg.enable = true;
  xdg.configFile."fuzzel/fuzzel.ini".source = ./fuzzel.ini;
}
