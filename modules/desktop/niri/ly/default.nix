{ config, pkgs, ... }:

let
  inherit (config.meow.desktop) primaryOutput;

  lySecondaryOutput = pkgs.writeShellScript "ly-secondary-output" ''
    case "''${1:-''${PAM_TYPE:-}}" in
      open_session|detect) state=detect ;;
      close_session|off) state=off ;;
      *) exit 0 ;;
    esac

    for primary in /sys/class/drm/card*-${primaryOutput}/status; do
      [ -e "$primary" ] || continue
      secondary="''${primary%-${primaryOutput}/status}-HDMI-A-1/status"
      [ -e "$secondary" ] || continue
      # Only suppress HDMI while the main display is connected.
      if [ "$state" = off ] && [ "$(cat "$primary")" != connected ]; then
        state=detect
      fi
      echo "$state" > "$secondary"
    done
  '';

in
{
  # ly: console TUI display manager on tty1. Wayland sessions (niri) are
  # discovered from the niri package's share/wayland-sessions entry.
  services.displayManager.ly.enable = true;
  services.displayManager.defaultSession = "niri";
  services.displayManager.ly.settings = {
    animation = "dur_file";
    dur_file_path = "${./lain.dur}";
    dur_offset_alignment = "bottomright";
    dur_x_offset = -2;
    dur_y_offset = -1;
    animation_frame_delay = 5;
    full_color = false;
    bg = 1;
    fg = 8;
    border_fg = 8;
    error_bg = 1;
    error_fg = 16777218;
  };

  # Dense monochrome ASCII shading against a pure black console background.
  console.font = "${pkgs.terminus_font}/share/consolefonts/ter-v32n.psf.gz";
  console.colors = [
    "000000"
    "cc6666"
    "b5bd68"
    "f0c674"
    "808080"
    "b294bb"
    "8abeb7"
    "d6d6d6"
    "3a3a3a"
    "d54e53"
    "b9ca4a"
    "e7c547"
    "aaaaaa"
    "c397d8"
    "70c0b1"
    "ffffff"
  ];

  # Exclude HDMI from the kernel's initial console layout. Restore detection
  # before the desktop starts; its existing Niri output settings still apply.
  boot.kernelParams = [ "video=HDMI-A-1:d" ];
  security.pam.services.ly.rules.session.secondary-output = {
    order = 10200;
    control = "optional";
    modulePath = "${pkgs.pam}/lib/security/pam_exec.so";
    args = [ "${lySecondaryOutput}" ];
  };

  systemd.services.display-manager.preStart = "${lySecondaryOutput} off";
}
