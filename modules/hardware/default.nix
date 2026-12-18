{ config, ... }:

{
  imports = [ ./iriun-webcam.nix ];

  services.fwupd.enable = true;

  hardware.graphics = {
    enable = true;
    enable32Bit = true;
  };

  services.xserver.videoDrivers = [ "nvidia" ];
  hardware.nvidia = {
    package = config.boot.kernelPackages.nvidiaPackages.production;
    open = true;
  };
  environment.sessionVariables = {
    __GLX_VENDOR_LIBRARY_NAME = "nvidia";
    LIBVA_DRIVER_NAME = "nvidia";
    NVD_BACKEND = "direct";
  };

  services.hardware.openrgb.enable = true;
  hardware.openrazer = {
    enable = true;
    users = [ "meow" ];
  };
}
