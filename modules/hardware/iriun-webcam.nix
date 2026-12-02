{
  config,
  lib,
  pkgs,
  ...
}:

let
  # Backport https://github.com/NixOS/nixpkgs/pull/575861 until the pin includes it.
  # The combined kernel module tree generates its own depmod indexes.
  v4l2loopback = config.boot.kernelPackages.v4l2loopback.overrideAttrs (old: {
    installFlags = (old.installFlags or [ ]) ++ [ "DEPMOD=true" ];
  });
in
{
  options.meow.hardware.iriunWebcam.enable =
    lib.mkEnableOption "the Iriun webcam and loopback device";

  config = lib.mkIf config.meow.hardware.iriunWebcam.enable {
    environment.systemPackages = [ (pkgs.callPackage ../../pkgs/iriunwebcam.nix { }) ];

    boot.extraModulePackages = [ v4l2loopback ];
    boot.kernelModules = [ "v4l2loopback" ];
    boot.extraModprobeConfig = ''
      options v4l2loopback devices=1 video_nr=0 exclusive_caps=1 card_label="Iriun Webcam"
    '';

    users.users.meow.extraGroups = [ "video" ];
    services.avahi.enable = true;
  };
}
