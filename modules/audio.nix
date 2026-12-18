{ pkgs, ... }:

{
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    extraLadspaPackages = [ pkgs.rnnoise-plugin ];
  };

  services.pipewire.extraConfig.pipewire."99-quadcast-rnnoise" = {
    "context.modules" = [
      {
        name = "libpipewire-module-filter-chain";
        flags = [ "nofail" ];
        args = {
          "node.description" = "Temiz Mikrofon (RNNoise)";
          "media.name" = "Temiz Mikrofon (RNNoise)";
          "filter.graph".nodes = [
            {
              type = "ladspa";
              name = "rnnoise";
              plugin = "librnnoise_ladspa";
              label = "noise_suppressor_mono";
              control = {
                "VAD Threshold (%)" = 60.0;
                "VAD Grace Period (ms)" = 300;
                "Retroactive VAD Grace (ms)" = 100;
              };
            }
          ];
          "audio.position" = [ "MONO" ];
          "capture.props" = {
            "node.name" = "capture.quadcast_rnnoise";
            "target.object" = "alsa_input.usb-HP__Inc_HyperX_QuadCast_4111-00.analog-stereo";
            "node.passive" = true;
            "audio.rate" = 48000;
          };
          "playback.props" = {
            "node.name" = "quadcast_rnnoise";
            "node.nick" = "Temiz Mikrofon (RNNoise)";
            "media.class" = "Audio/Source";
            "audio.rate" = 48000;
          };
        };
      }
    ];
  };
}
