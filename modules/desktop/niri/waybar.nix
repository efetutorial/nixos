{ pkgs, ... }:

let
  gammastepToggle = pkgs.writeShellApplication {
    name = "gammastep-toggle";
    runtimeInputs = [ pkgs.systemd ];
    text = ''
      if [ "''${1:-status}" = "toggle" ]; then
        if systemctl --user is-active --quiet gammastep.service; then
          systemctl --user stop gammastep.service
        else
          systemctl --user start gammastep.service
        fi
      fi

      if systemctl --user is-active --quiet gammastep.service; then
        printf '{"text":"","class":"on","tooltip":"Sari isik filtresi acik"}\n'
      else
        printf '{"text":"","class":"off","tooltip":"Sari isik filtresi kapali"}\n'
      fi
    '';
  };
in
{
  environment.systemPackages = [ pkgs.waybar ];

  environment.etc."xdg/gammastep/config.ini".text = ''
    [general]
    temp-day=4000
    temp-night=3000
    fade=1
    adjustment-method=wayland
    location-provider=manual

    [manual]
    lat=41.01
    lon=28.98
  '';

  systemd.user.services.gammastep = {
    description = "Display colour temperature adjustment";
    wantedBy = [ "graphical-session.target" ];
    partOf = [ "graphical-session.target" ];
    after = [ "graphical-session.target" ];
    serviceConfig = {
      ExecStart = "${pkgs.gammastep}/bin/gammastep -c /etc/xdg/gammastep/config.ini";
      Restart = "on-failure";
    };
  };

  environment.etc."xdg/waybar/config.jsonc".text = ''
    {
      "layer": "top",
      "position": "top",
      "height": 28,
      "spacing": 0,
      "modules-left": ["niri/workspaces"],
      "modules-center": ["clock"],
      "modules-right": ["mpris", "tray", "custom/bluetooth", "custom/nightlight", "pulseaudio", "cpu", "memory"],
      "niri/workspaces": {
        "format": "{icon}",
        "format-icons": {
          "default": "󰄰",
          "active": "󰄯",
          "focused": "󰄯",
          "urgent": "󰀦"
        }
      },
      "custom/nix": {
        "format": "",
        "tooltip": false,
        "on-click": "rofi -config /etc/xdg/rofi/config.rasi -theme /etc/xdg/rofi/power-menu.rasi -show powermenu -modi 'powermenu:bash /etc/niri/scripts/rofi-power-menu'"
      },
      "mpris": {
        "format": "{title}",
        "format-paused": "{title}",
        "format-stopped": "{title}",
        "title-len": 34,
        "artist-len": 24,
        "tooltip-format": "{artist}  •  {album}",
        "on-click": "playerctl play-pause",
        "on-click-right": "playerctl next",
        "on-click-middle": "playerctl previous"
      },
      "custom/bluetooth": {
        "exec": "/etc/niri/scripts/bluetooth-status",
        "return-type": "json",
        "interval": 5,
        "signal": 8,
        "on-click": "/etc/niri/scripts/bluetooth-menu"
      },
      "custom/nightlight": {
        "exec": "${gammastepToggle}/bin/gammastep-toggle",
        "return-type": "json",
        "interval": 2,
        "on-click": "${gammastepToggle}/bin/gammastep-toggle toggle"
      },
      "tray": {
        "icon-size": 16,
        "spacing": 7
      },
      "clock": {
        "format": "{:%d.%m.%Y  %H:%M}",
        "format-alt": "{:%A, %d %B %Y  %H:%M:%S}",
        "tooltip-format": "<big>{:%Y %B}</big>\\n<tt><small>{calendar}</small></tt>"
      },
      "cpu": {
        "format": "  {usage}%",
        "tooltip-format": "CPU usage: {usage}%",
        "states": {"warning": 70, "critical": 90}
      },
      "memory": {
        "format": "  {}%",
        "tooltip-format": "Memory usage: {}%",
        "states": {"warning": 70, "critical": 90}
      },
      "pulseaudio": {
        "format": "{icon}  {volume}%",
        "format-muted": "",
        "format-icons": ["", "", ""],
        "on-click": "pavucontrol"
      }
    }
  '';

  environment.etc."xdg/waybar/style.css".text = ''
    @define-color bar rgba(24, 24, 24, 0.96);
    @define-color surface #282828;
    @define-color foreground #ebdbb2;
    @define-color muted #928374;
    @define-color accent #f2a6d7;
    @define-color blue #7ebae4;
    @define-color yellow #fabd2f;
    @define-color red #fb4934;

    * {
      border: none;
      border-radius: 0;
      font-family: sans-serif;
      font-size: 12px;
      min-height: 0;
    }

    window#waybar {
      background: @bar;
      color: @foreground;
    }

    tooltip {
      background: @surface;
      color: @foreground;
    }

    #custom-nix,
    #workspaces,
    #mpris,
    #clock {
      background: transparent;
    }

    #custom-nix {
      color: @blue;
      font-size: 16px;
      padding: 0 10px;
    }

    #workspaces button {
      color: @muted;
      background: transparent;
      padding: 0 8px;
      border-bottom: 2px solid transparent;
    }

    #workspaces button:hover {
      color: @foreground;
      background: transparent;
    }

    #workspaces button.active,
    #workspaces button.focused {
      color: @foreground;
      background: transparent;
      border-bottom-color: @accent;
    }

    #workspaces button.urgent {
      color: @yellow;
      background: transparent;
      border-bottom-color: @yellow;
    }

    #mpris {
      color: @foreground;
      padding: 0 10px;
    }

    #mpris.paused,
    #mpris.stopped {
      color: @muted;
    }

    #tray {
      padding: 0 7px;
      margin-right: 4px;
    }

    #clock {
      padding: 0 10px;
      font-weight: 600;
    }

    #custom-bluetooth,
    #custom-nightlight,
    #pulseaudio,
    #cpu,
    #memory {
      background: transparent;
      padding: 0 7px;
    }

    #custom-bluetooth {
      color: @muted;
      font-size: 15px;
    }

    #custom-bluetooth.connected {
      color: @blue;
    }

    #custom-bluetooth.off {
      color: #665c54;
    }

    #custom-nightlight {
      color: @muted;
      font-size: 14px;
    }

    #custom-nightlight.on {
      color: @yellow;
    }

    #custom-nightlight.off {
      color: @muted;
    }

    #cpu {
      color: @muted;
      margin-left: 6px;
    }

    #memory {
      color: @muted;
    }

    #cpu.warning,
    #memory.warning {
      color: @yellow;
    }

    #cpu.critical,
    #memory.critical {
      color: @red;
    }
  '';
}
