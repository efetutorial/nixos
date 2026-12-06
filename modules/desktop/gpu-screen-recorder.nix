{ config, pkgs, ... }:

let
  gsrUi = pkgs.callPackage ../../pkgs/gpu-screen-recorder-ui.nix {
    gpu-screen-recorder = config.programs.gpu-screen-recorder.package;
  };
in
{
  environment.systemPackages = [ gsrUi ];

  programs.gpu-screen-recorder = {
    enable = true;
    package = pkgs.gpu-screen-recorder.overrideAttrs (previous: {
      version = "6.2.1";
      src = pkgs.fetchzip {
        url = "https://dec05eba.com/snapshot/gpu-screen-recorder.git.r1564.663efa8.tar.gz";
        hash = "sha256-W3xBAztDEoOG09oyb8ikDVOdCznVDdVfYhykyi5ayNw=";
        stripRoot = false;
      };
      # Both releases use the same FFmpeg and NVENC headers and patch.
      passthru = previous.passthru // {
        inherit (pkgs.gpu-screen-recorder) ffmpeg;
      };
    });
  };

  # The hotkey helper needs only this capability to create its virtual keyboard
  # on Wayland. Keep the privilege isolated from the overlay itself.
  security.wrappers.gsr-global-hotkeys = {
    source = "${gsrUi}/bin/gsr-global-hotkeys";
    owner = "root";
    group = "root";
    capabilities = "cap_setuid+ep";
  };
}
