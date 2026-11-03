{ pkgs, ... }:

{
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

  imports = [
    ./hardware-configuration.nix
    ./local-machine.nix
    ./modules/system.nix
    ./modules/audio.nix
    ./modules/fonts.nix
    ./modules/hardware
    ./modules/networking
    ./modules/services
    ./modules/users.nix
    ./modules/packages.nix
    ./modules/programs.nix
    ./modules/home-manager.nix
    ./modules/desktop/fish.nix
    ./modules/desktop/niri
    ./modules/desktop/apps.nix
    ./modules/desktop/nvim.nix
  ];

  system.stateVersion = "26.05";
}
