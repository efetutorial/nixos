{ config, lib, ... }:

{
  boot.extraModulePackages = lib.mkIf (!config.eac.isEacSystem) [
    config.boot.kernelPackages.v4l2loopback
  ];
  boot.kernelModules = lib.mkIf (!config.eac.isEacSystem) [ "v4l2loopback" ];
  boot.extraModprobeConfig = lib.mkIf (!config.eac.isEacSystem) ''
    options v4l2loopback devices=1 video_nr=0 exclusive_caps=1 card_label="Iriun Webcam"
  '';

  users.users.meow.extraGroups = [ "video" ];
  services.avahi.enable = true;
}
