{ pkgs, ... }:

{
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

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
