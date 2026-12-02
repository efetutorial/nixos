{ ... }:

{
  fonts.fontconfig.enable = false;

  xdg.configFile = {
    "mako/config".source = ./mako.conf;
    "gtk-3.0/gtk.css".source = ./gtk.css;
    "gtk-4.0/gtk.css".source = ./gtk4.css;
  };
}
