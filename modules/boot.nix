{ pkgs, lib, ... }:

{
  boot.loader.systemd-boot.enable = lib.mkForce false;
  boot.loader.efi.canTouchEfiVariables = true;
  services.fwupd.enable = true;

  boot.lanzaboote = {
    enable = true;
    pkiBundle = "/var/lib/sbctl";
    # NVIDIA in the initrd makes each one bigger; keep the ESP from filling up.
    configurationLimit = 5;
  };

  # Smooth boot: load NVIDIA in the initrd so it takes over from the firmware
  # framebuffer straight away (one mode change instead of several), set the
  # console font early, start the console at the desktop's mode, and keep logs quiet.
  boot.initrd.kernelModules = [
    "nvidia"
    "nvidia_modeset"
    "nvidia_uvm"
    "nvidia_drm"
  ];
  console.earlySetup = true;
  boot.kernelParams = [
    "video=DP-3:2560x1440@240"
    "quiet"
    "udev.log_level=3"
    "systemd.show_status=auto"
  ];
  boot.consoleLogLevel = 3;

  boot.kernelPackages = pkgs.linuxPackages_latest.extend (
    final: prev:
    let
      # Work around https://github.com/NixOS/nixpkgs/issues/575192 until fixed upstream.
      # These packages copy modules without Kbuild's signing/install step.
      withModuleCertificates =
        package:
        package.overrideAttrs (old: {
          postFixup = (old.postFixup or "") + ''
            find "$out/lib/modules" -type f -name '*.ko' \
              -exec ${pkgs.lib.getExe pkgs.kmodigest} {} \;
          '';
        });
    in
    {
      openrazer = withModuleCertificates prev.openrazer;
      vmware = withModuleCertificates prev.vmware;
    }
  );
}
