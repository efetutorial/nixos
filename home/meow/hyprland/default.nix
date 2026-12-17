{
  config,
  osConfig,
  pkgs,
  ...
}:

let
  wallpaper = "${config.xdg.dataHome}/wallpapers/akame.png";
in
{
  wayland.windowManager.hyprland = {
    enable = true;
    package = osConfig.programs.hyprland.package;
    portalPackage = null;
    configType = "lua";
    systemd.enable = false;

    extraLuaFiles.main =
      builtins.replaceStrings
        [ "@primaryOutput@" "@secondaryOutput@" ]
        [
          osConfig.meow.desktop.primaryOutput
          osConfig.meow.desktop.secondaryOutput
        ]
        (builtins.readFile ./hyprland.lua);
  };

  services.hyprpolkitagent.enable = true;

  services.cliphist.enable = true;

  programs.hyprshot = {
    enable = true;
    saveLocation = "${config.home.homeDirectory}/Pictures/Screenshots";
  };

  xdg.dataFile."wallpapers/akame.png".source = ../wallpapers/akame.png;
  services.hyprpaper = {
    enable = true;
    settings = {
      splash = false;
      wallpaper = [
        {
          monitor = "";
          path = wallpaper;
          fit_mode = "cover";
        }
      ];
    };
  };

  programs.hyprlock = {
    enable = true;
    settings = {
      general.hide_cursor = true;

      background = [
        {
          monitor = "";
          path = "screenshot";
          blur_passes = 3;
        }
      ];

      input-field = [
        {
          monitor = "";
          size = "20%, 5%";
          outline_thickness = 1;
          inner_color = "rgba(0, 0, 0, 0.0)";
          outer_color = "rgb(80a0ff)";
          check_color = "rgb(8cc85f)";
          fail_color = "rgb(ff5d5d)";
          font_color = "rgb(bdbdbd)";
          fade_on_empty = false;
          rounding = 6;
          font_family = "Terminess Nerd Font Mono";
          placeholder_text = "Password";
          fail_text = "$PAMFAIL";
          dots_spacing = 0.3;
          position = "0, -20";
          halign = "center";
          valign = "center";
        }
      ];

      label = [
        {
          monitor = "";
          text = "$TIME";
          font_size = 90;
          font_family = "Terminess Nerd Font Mono";
          position = "-30, 0";
          halign = "right";
          valign = "top";
        }
        {
          monitor = "";
          text = ''cmd[update:60000] LC_TIME=C date +"%A, %d %B %Y"'';
          font_size = 25;
          font_family = "Terminess Nerd Font Mono";
          position = "-30, -150";
          halign = "right";
          valign = "top";
        }
      ];
    };
  };

  services.hypridle = {
    enable = true;
    settings = {
      general = {
        lock_cmd = "pidof hyprlock || hyprlock";
        before_sleep_cmd = "loginctl lock-session";
        after_sleep_cmd = ''hyprctl dispatch 'hl.dsp.dpms({action = "on"})' '';
      };
      listener = [
        {
          timeout = 300;
          on-timeout = "loginctl lock-session";
        }
        {
          timeout = 330;
          on-timeout = ''hyprctl dispatch 'hl.dsp.dpms({action = "off"})' '';
          on-resume = ''hyprctl dispatch 'hl.dsp.dpms({action = "on"})' '';
        }
      ];
    };
  };

  dconf.settings."org/gnome/desktop/interface".color-scheme = "prefer-dark";

  home.pointerCursor = {
    enable = true;
    package = pkgs.kdePackages.breeze;
    name = "breeze_cursors";
    size = 24;
    gtk.enable = true;
    x11.enable = true;
    hyprcursor.enable = true;
  };

  home.packages = with pkgs; [
    hyprpicker
    playerctl
  ];
}
