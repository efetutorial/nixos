{ pkgs, lib, ... }:

{
  boot.loader.systemd-boot.enable = lib.mkForce false;
  boot.loader.efi.canTouchEfiVariables = true;
  services.fwupd.enable = true;

  boot.plymouth.enable = true;
  boot.consoleLogLevel = 3;
  boot.kernelParams = [
    "quiet"
    "udev.log_level=3"
  ];

  boot.lanzaboote = {
    enable = true;
    pkiBundle = "/var/lib/sbctl";
    configurationLimit = 5;
  };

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
