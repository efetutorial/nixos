{
  config,
  osConfig,
  pkgs,
  ...
}:

let
  wallpaper = "${config.xdg.dataHome}/wallpapers/autumn.jpg";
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
        [ "@primaryOutput@" ]
        [
          osConfig.meow.desktop.primaryOutput
        ]
        (builtins.readFile ./hyprland.lua);
  };

  services.hyprlauncher.enable = true;

  services.hyprpolkitagent.enable = true;

  services.cliphist.enable = true;

  programs.hyprshot = {
    enable = true;
    saveLocation = "${config.home.homeDirectory}/Pictures/Screenshots";
  };

  xdg.dataFile."wallpapers/autumn.jpg".source = ../wallpapers/autumn.jpg;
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
          outline_thickness = 2;
          inner_color = "rgba(0, 0, 0, 0.0)";
          outer_color = "rgba(ececeeee)";
          check_color = "rgba(9a9aa2ee)";
          fail_color = "rgba(e06c75ee)";
          font_color = "rgb(236, 236, 238)";
          fade_on_empty = false;
          rounding = 15;
          font_family = "Inter";
          placeholder_text = "Şifre";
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
          font_family = "Inter";
          position = "-30, 0";
          halign = "right";
          valign = "top";
        }
        {
          monitor = "";
          text = ''cmd[update:60000] date +"%A, %d %B %Y"'';
          font_size = 25;
          font_family = "Inter";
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

  home.packages = with pkgs; [
    hyprpicker
    playerctl
  ];
}
