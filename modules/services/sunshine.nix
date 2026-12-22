{
  config,
  lib,
  pkgs,
  utils,
  ...
}:

let
  sunshineHome = config.users.users.meow.home;
  sunshineRuntime = "/run/user/${toString config.users.users.meow.uid}";
  inherit (config.meow.desktop) primaryOutput;

  setPrimary =
    name: monitor:
    toString (
      pkgs.writeShellScript "sunshine-${name}" ''
        exec ${lib.getExe' config.programs.hyprland.package "hyprctl"} -i 0 eval \
          'hl.monitor({ output = "${primaryOutput}", ${monitor} })'
      ''
    );
  primaryNative = setPrimary "primary-native" ''mode = "2560x1440@240", position = "0x0", scale = 1'';
  primary1080p = setPrimary "primary-1080p" ''mode = "1920x1080@240", position = "0x0", scale = 1'';
  primaryOff = setPrimary "primary-off" "disabled = true";

  capabilities = [
    "CAP_SYS_ADMIN"
    "CAP_SYS_NICE"
  ];

  tcpPorts = [
    47984
    47989
    47990
    48010
  ];
  udpPorts = [
    47998
    47999
    48000
    48002
    48010
  ];
  acceptLan =
    protocol: ports:
    "iptables -w -A nixos-fw -i eno1 -s 192.168.1.0/24 -p ${protocol} -m multiport --dports ${
      lib.concatMapStringsSep "," toString ports
    } -j nixos-fw-accept";
in
{
  services.sunshine = {
    enable = true;
    package = pkgs.sunshine.override { cudaSupport = true; };
    autoStart = false;
    settings = {
      output_name = primaryOutput;
      capture = "kms";
      encoder = "nvenc";
      system_tray = "disabled";
    };
    applications.apps = [
      {
        name = "ANA EKRAN (${primaryOutput})";
        image-path = "desktop.png";
        auto-detach = true;
        wait-all = true;
        exit-timeout = 5;
      }
      {
        name = "Low Res Desktop";
        image-path = "desktop.png";
        prep-cmd = [
          {
            do = primary1080p;
            undo = primaryNative;
          }
        ];
      }
      {
        name = "Steam Big Picture";
        image-path = "steam.png";
        detached = [ "setsid steam steam://open/bigpicture" ];
        prep-cmd = [
          {
            do = "";
            undo = "setsid steam steam://close/bigpicture";
          }
        ];
      }
      {
        name = "YAN EKRAN";
        auto-detach = true;
        wait-all = true;
        exit-timeout = 5;
        prep-cmd = [
          {
            do = primaryOff;
            undo = primaryNative;
          }
        ];
      }
    ];
  };

  users.users.meow.linger = true;

  systemd.user.services.sunshine.enable = lib.mkForce false;
  systemd.services.sunshine = {
    description = "Sunshine streaming at the login screen and desktop";
    wantedBy = [ "graphical.target" ];
    wants = [
      "network-online.target"
      "wg-quick-wg0.service"
      "linger-users.service"
    ];
    after = [
      "network-online.target"
      "wg-quick-wg0.service"
      "linger-users.service"
      "display-manager.service"
    ];
    startLimitIntervalSec = 0;

    environment = {
      HOME = sunshineHome;
      XDG_CONFIG_HOME = "${sunshineHome}/.config";
      XDG_RUNTIME_DIR = sunshineRuntime;
      DBUS_SESSION_BUS_ADDRESS = "unix:path=${sunshineRuntime}/bus";
      QT_QPA_PLATFORM = "offscreen";
    };
    path = [
      "${sunshineHome}/.nix-profile"
      "/etc/profiles/per-user/meow"
      "/run/current-system/sw"
    ];
    serviceConfig = {
      User = "meow";
      WorkingDirectory = sunshineHome;
      ExecStartPre = utils.escapeSystemdExecArgs [
        "${pkgs.coreutils}/bin/test"
        "-d"
        sunshineRuntime
      ];
      inherit (config.systemd.user.services.sunshine.serviceConfig) ExecStart;
      SupplementaryGroups = [
        "video"
        "render"
        "uinput"
      ];
      AmbientCapabilities = capabilities;
      CapabilityBoundingSet = capabilities;
      Restart = "always";
      RestartSec = "5s";
    };
  };

  networking.firewall.interfaces.wg0 = {
    allowedTCPPorts = tcpPorts;
    allowedUDPPorts = udpPorts;
  };

  networking.firewall.extraCommands = ''
    ${acceptLan "tcp" tcpPorts}
    ${acceptLan "udp" udpPorts}
  '';
}
