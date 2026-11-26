{ pkgs, lib, ... }:

{
  boot.loader.systemd-boot.enable = lib.mkForce false;
  boot.loader.efi.canTouchEfiVariables = true;
  services.fwupd.enable = true;

  boot.lanzaboote = {
    enable = true;
    pkiBundle = "/var/lib/sbctl";
    configurationLimit = 5;
  };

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
