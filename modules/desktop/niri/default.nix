{ lib, pkgs, ... }:

{
  programs.niri.enable = true;

  # Keep the desktop configuration in this NixOS repository and expose it at
  # Niri's system-wide fallback location.
  environment.etc."niri/config.kdl".source = ./config.kdl;

  # Niri's upstream default config binds these programs directly.  Recent
  # Niri versions discover and start xwayland-satellite on demand.
  environment.systemPackages = with pkgs; [
    alacritty
    bibata-cursors
    fuzzel
    xwayland-satellite
  ];

  environment.pathsToLink = [ "/share/icons" ];

  # Work around NVIDIA retaining Niri's freed Wayland buffers in its VRAM
  # pool.  Without this, GPU applications such as OBS can fail to allocate
  # their initial OpenGL buffers after Niri has been running for a while.
  environment.etc."nvidia/nvidia-application-profiles-rc.d/50-limit-free-buffer-pool-in-wayland-compositors.json".text = ''
    {
      "rules": [
        {
          "pattern": {
            "feature": "procname",
            "matches": "niri"
          },
          "profile": "Limit Free Buffer Pool On Wayland Compositors"
        }
      ],
      "profiles": [
        {
          "name": "Limit Free Buffer Pool On Wayland Compositors",
          "settings": [
            {
              "key": "GLVidHeapReuseRatio",
              "value": 0
            }
          ]
        }
      ]
    }
  '';

  # tuigreet handles authentication; niri-session is Niri's official session
  # launcher and correctly imports the environment into systemd and D-Bus.
  services.greetd = {
    enable = true;
    settings.default_session = {
      user = "greeter";
      command = "${pkgs.tuigreet}/bin/tuigreet --time --remember --cmd 'niri-session'";
    };
  };

  systemd.services.greetd.wantedBy = lib.mkForce [ "multi-user.target" ];
}
