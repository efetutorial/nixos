{ ... }:

{
  fonts.fontconfig.enable = false;

  xdg.configFile = {
    "gtk-3.0/gtk.css".source = ./gtk.css;
    "gtk-4.0/gtk.css".source = ./gtk4.css;
  };
}
