{
  config,
  inputs,
  lib,
  pkgs,
  ...
}:

{
  networking.hostName = "nixos";
  networking.networkmanager.enable = true;

  programs.gpu-screen-recorder = {
    enable = true;
    package =
      (import inputs.nixpkgs-gsr {
        system = pkgs.stdenv.hostPlatform.system;
      }).gpu-screen-recorder;
  };

  #openrgb
  services.hardware.openrgb.enable = true;

  xdg.icons.enable = true;
  virtualisation.vmware.host.enable = true;

  time.timeZone = "Europe/Istanbul";

  i18n.defaultLocale = "en_US.UTF-8";
  i18n.extraLocaleSettings = {
    LC_ADDRESS = "en_US.UTF-8";
    LC_IDENTIFICATION = "en_US.UTF-8";
    LC_MEASUREMENT = "en_US.UTF-8";
    LC_MONETARY = "en_US.UTF-8";
    LC_NAME = "en_US.UTF-8";
    LC_NUMERIC = "en_US.UTF-8";
    LC_PAPER = "en_US.UTF-8";
    LC_TELEPHONE = "en_US.UTF-8";
    LC_TIME = "en_US.UTF-8";
  };

  # KDE Connect
  networking.firewall.allowedTCPPortRanges = [
    {
      from = 1714;
      to = 1764;
    }
  ];

  networking.firewall.allowedUDPPortRanges = [
    {
      from = 1714;
      to = 1764;
    }
  ];

  networking.nameservers = [
    "1.1.1.1"
    "8.8.8.8"
  ];

  services.xserver.xkb = {
    layout = "tr";
    variant = "";
  };

  console.keyMap = "trq";

  hardware.graphics.enable = true;
  hardware.graphics.enable32Bit = true;

  services.pipewire.extraLadspaPackages = [ pkgs.rnnoise-plugin ];
  services.pipewire.extraConfig.pipewire."99-quadcast-rnnoise" = {
    "context.modules" = [
      {
        name = "libpipewire-module-filter-chain";
        flags = [ "nofail" ];
        args = {
          "node.description" = "Temiz Mikrofon (RNNoise)";
          "media.name" = "Temiz Mikrofon (RNNoise)";
          "filter.graph" = {
            nodes = [
              {
                type = "ladspa";
                name = "rnnoise";
                plugin = "librnnoise_ladspa";
                label = "noise_suppressor_mono";
                control = {
                  "VAD Threshold (%)" = 60.0;
                  "VAD Grace Period (ms)" = 300;
                  "Retroactive VAD Grace (ms)" = 100;
                };
              }
            ];
          };
          "audio.position" = [ "MONO" ];
          "capture.props" = {
            "node.name" = "capture.quadcast_rnnoise";
            "target.object" = "alsa_input.usb-HP__Inc_HyperX_QuadCast_4111-00.analog-stereo";
            "node.passive" = true;
            "audio.rate" = 48000;
          };
          "playback.props" = {
            "node.name" = "quadcast_rnnoise";
            "node.nick" = "Temiz Mikrofon (RNNoise)";
            "media.class" = "Audio/Source";
            "audio.rate" = 48000;
          };
        };
      }
    ];
  };

  services.xserver.videoDrivers = [ "nvidia" ];
  hardware.nvidia = {
    package = config.boot.kernelPackages.nvidiaPackages.stable;
    open = true;
    modesetting.enable = true;
    nvidiaSettings = true;
  };

  hardware.bluetooth.enable = true;
  hardware.bluetooth.powerOnBoot = true;
  services.blueman.enable = true;

  systemd.user.services.speech-dispatcher = {
    enable = false;
    wantedBy = lib.mkForce [ ];
  };
  systemd.user.sockets.speech-dispatcher = {
    enable = false;
    wantedBy = lib.mkForce [ ];
  };

  hardware.openrazer = {
    enable = true;
    users = [ "meow" ];
  };

  nixpkgs.config.allowUnfree = true;
  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  environment.sessionVariables.QT_QPA_PLATFORMTHEME = "kde";
  environment.sessionVariables.GTK_THEME = "Adwaita:dark";

  environment.etc."xdg/gtk-3.0/settings.ini".text = ''
    [Settings]
    gtk-application-prefer-dark-theme=1
  '';

  environment.etc."xdg/gtk-4.0/settings.ini".text = ''
    [Settings]
    gtk-application-prefer-dark-theme=1
  '';
}
