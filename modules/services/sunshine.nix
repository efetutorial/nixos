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
in
{
  services.sunshine = {
    enable = true;
    package = pkgs.sunshine.override { cudaSupport = true; };
    autoStart = false;
    capSysAdmin = false;
    openFirewall = false;
  };

  # Keep the user runtime directory and PipeWire available before login.
  users.users.meow.linger = true;

  # Run a single instance independently of the desktop session and its lifetime.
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
      ExecStart = utils.escapeSystemdExecArgs [
        (lib.getExe config.services.sunshine.package)
        "${sunshineHome}/.config/sunshine/sunshine.conf"
        "capture=kms"
        "encoder=nvenc"
        "system_tray=disabled"
      ];
      SupplementaryGroups = [
        "video"
        "render"
        "uinput"
      ];
      AmbientCapabilities = [ "CAP_SYS_ADMIN" ];
      CapabilityBoundingSet = [ "CAP_SYS_ADMIN" ];
      Restart = "always";
      RestartSec = "5s";
    };
  };

  networking.firewall.interfaces.wg0 = {
    allowedTCPPorts = [
      47984
      47989
      47990
      48010
    ];
    allowedUDPPorts = [
      47998
      47999
      48000
      48002
      48010
    ];
  };

  # Restrict LAN access to the local IPv4 subnet; eno1 also has public IPv6.
  networking.firewall.extraCommands = ''
    iptables -w -A nixos-fw -i eno1 -s 192.168.1.0/24 -p tcp -m multiport --dports 47984,47989,47990,48010 -j nixos-fw-accept
    iptables -w -A nixos-fw -i eno1 -s 192.168.1.0/24 -p udp -m multiport --dports 47998,47999,48000,48002,48010 -j nixos-fw-accept
  '';
}
