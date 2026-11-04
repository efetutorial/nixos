{ config, ... }:

{
  imports = [ ./iriun-webcam.nix ];

  hardware.graphics = {
    enable = true;
    enable32Bit = true;
  };

  services.xserver.videoDrivers = [ "nvidia" ];
  hardware.nvidia = {
    # Production branch: NVIDIA's long-term support driver.
    package = config.boot.kernelPackages.nvidiaPackages.production;
    open = true;
    modesetting.enable = true;
    nvidiaSettings = true;
  };

  hardware.bluetooth = {
    enable = true;
    powerOnBoot = true;
  };
  services.blueman.enable = true;

  services.hardware.openrgb.enable = true;
  hardware.openrazer = {
    enable = true;
    users = [ "meow" ];
  };
}
