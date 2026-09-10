{ lib, pkgs, ... }:

let
  regionScreenshot = pkgs.writeShellApplication {
    name = "region-screenshot";
    runtimeInputs = with pkgs; [
      coreutils
      grim
      libnotify
      slurp
      wl-clipboard
    ];
    text = ''
      geometry="$(slurp)" || exit 0
      [ -n "$geometry" ] || exit 0

      directory="$HOME/Pictures/Screenshots"
      file="$directory/screenshot-$(date +%Y%m%d-%H%M%S).png"
      mkdir -p "$directory"
      grim -t png -g "$geometry" "$file"
      wl-copy --type image/png < "$file"

      if timeout 3 wl-paste --type image/png > /dev/null; then
        notify-send -t 1200 "Screenshot" "Saved and copied to clipboard"
      else
        notify-send -u critical -t 2500 "Screenshot" "Clipboard copy failed"
        exit 1
      fi
    '';
  };
in
{
  programs.sway = {
    enable = true;
    wrapperFeatures.gtk = true;
    extraOptions = [ "--unsupported-gpu" ];
  };

  xdg.portal = {
    enable = true;
    wlr.enable = true;
    extraPortals = [
      pkgs.xdg-desktop-portal-gtk
      pkgs.kdePackages.xdg-desktop-portal-kde
    ];
    config.sway.default = lib.mkForce [
      "wlr"
      "gtk"
      "kde"
    ];
  };

  services.greetd = {
    enable = true;
    settings = {
      default_session = {
        user = "greeter";
        command = "${pkgs.tuigreet}/bin/tuigreet --time --remember --remember-session --cmd 'sway'";
      };
    };
  };

  systemd.services.greetd.wantedBy = lib.mkForce [ "multi-user.target" ];

  environment.etc."sway/config.d/keyboard.conf".text = ''
    input type:keyboard {
      xkb_layout tr
    }

    input type:pointer {
      accel_profile flat
      pointer_accel 0.0
    }

  '';

  environment.etc."sway/config.d/theme.conf".text = "";

  environment.etc."sway/config.d/outputs.conf".text = ''
    output DP-3 mode 2560x1440@240.001Hz position 0 0 scale 1 adaptive_sync off

    output HDMI-A-1 mode 1600x900@60Hz position 2560 0 scale 1
  '';

  environment.etc."sway/config.d/desktop.conf".text = ''
    bar bar-0 {
      swaybar_command ${pkgs.coreutils}/bin/true
      mode invisible
    }
    exec awww-daemon -l bottom
    exec sh -c 'sleep 1; awww restore || true'
    exec waybar -c /etc/xdg/waybar/config.jsonc -s /etc/xdg/waybar/style.css
    exec swaync
    exec gsr-ui
    exec wl-paste --type text --watch cliphist store
    exec wl-paste --type image --watch cliphist store
  '';

  environment.etc."sway/config.d/max-baz.conf".text = ''
    set $mod Mod4
    default_border pixel 1
    default_floating_border none
    hide_edge_borders --i3 none
    tiling_drag disable
    gaps inner 5
    smart_gaps on
    focus_follows_mouse yes
    mouse_warping container
    focus_wrapping yes
    floating_modifier $mod
    bindsym --whole-window $mod+button1 move
    bindsym --whole-window $mod+button3 resize
    bindsym --whole-window $mod+Shift+button1 resize
    client.focused #F2A6D7 #1d2021 #ebdbb2 #F2A6D7 #F2A6D7

    unbindsym $mod+Return
    unbindsym $mod+d
    unbindsym $mod+Shift+q
    unbindsym $mod+h
    unbindsym $mod+j
    unbindsym $mod+k
    unbindsym $mod+l
    unbindsym $mod+Shift+h
    unbindsym $mod+Shift+j
    unbindsym $mod+Shift+k
    unbindsym $mod+Shift+l
    unbindsym $mod+f
    unbindsym $mod+e
    unbindsym $mod+w
    unbindsym $mod+v
    unbindsym $mod+s
    unbindsym $mod+space
    unbindsym $mod+Shift+space
    unbindsym $mod+minus
    unbindsym $mod+Shift+minus
    unbindsym --locked XF86MonBrightnessUp
    unbindsym --locked XF86MonBrightnessDown
    unbindsym --locked XF86AudioRaiseVolume
    unbindsym --locked XF86AudioLowerVolume
    unbindsym --locked XF86AudioMute
    unbindsym --locked XF86AudioMicMute
    unbindsym --locked XF86AudioPlay
    unbindsym --locked XF86AudioNext
    unbindsym --locked XF86AudioPrev
    unbindsym Print
    unbindsym $mod+1
    unbindsym $mod+2
    unbindsym $mod+3
    unbindsym $mod+4
    unbindsym $mod+5
    unbindsym $mod+6
    unbindsym $mod+7
    unbindsym $mod+8
    unbindsym $mod+9
    unbindsym $mod+0

    bindsym $mod+Return exec kitty
    bindsym $mod+t exec kitty
    bindsym $mod+space exec /etc/sway/scripts/rofi-launcher-toggle
    bindsym Print exec sh -c 'mkdir -p "$HOME/Pictures/Screenshots"; file="$HOME/Pictures/Screenshots/screenshot-$(date +%Y%m%d-%H%M%S).png"; grim "$file" && wl-copy < "$file" && notify-send -t 1200 "Screenshot" "Saved and copied"'
    bindsym $mod+q kill
    bindsym $mod+Shift+q exec swaync-client --close-all
    bindsym $mod+Tab exec swayr switch-to-urgent-or-lru-window
    bindsym $mod+h focus left
    bindsym $mod+j focus down
    bindsym $mod+k focus up
    bindsym $mod+l exec hyprlock --config /etc/xdg/hypr/hyprlock.conf
    bindsym $mod+Shift+h move left
    bindsym $mod+Shift+j move down
    bindsym $mod+Shift+k move up
    bindsym $mod+Shift+l move right
    bindsym $mod+Control+h resize shrink width 30px
    bindsym $mod+Control+j resize grow height 30px
    bindsym $mod+Control+k resize shrink height 30px
    bindsym $mod+Control+l resize grow width 30px
    bindsym $mod+f fullscreen toggle
    bindsym $mod+e exec env QT_QPA_PLATFORMTHEME=kde QT_PLUGIN_PATH=${pkgs.kdePackages.plasma-integration}/lib/qt-6/plugins dolphin
    bindsym $mod+w exec firefox
    bindsym $mod+v exec /etc/sway/scripts/cliphist-menu
    bindsym $mod+s scratchpad show
    bindsym $mod+Shift+s exec ${regionScreenshot}/bin/region-screenshot
    bindsym $mod+Mod1+s move scratchpad
    bindsym $mod+u focus parent
    bindsym $mod+i focus child
    bindsym $mod+Shift+space floating enable, move position center
    bindsym $mod+Control+space floating toggle
    bindsym $mod+minus scratchpad show
    bindsym $mod+Shift+minus move scratchpad
    bindsym --locked XF86MonBrightnessUp exec sh -c 'brightnessctl set +5%; pct=$(brightnessctl -m | cut -d, -f4 | tr -d "%"); notify-send -t 900 -h string:x-canonical-private-synchronous:brightness -h int:value:"$pct" "Brightness" "$pct%"'
    bindsym --locked XF86MonBrightnessDown exec sh -c 'brightnessctl set 5%-; pct=$(brightnessctl -m | cut -d, -f4 | tr -d "%"); notify-send -t 900 -h string:x-canonical-private-synchronous:brightness -h int:value:"$pct" "Brightness" "$pct%"'
    bindsym --locked XF86AudioRaiseVolume exec sh -c 'pactl set-sink-mute @DEFAULT_SINK@ false; pactl set-sink-volume @DEFAULT_SINK@ +5%; vol=$(pactl get-sink-volume @DEFAULT_SINK@ | grep -o "[0-9]*%" | head -1 | tr -d "%"); notify-send -t 900 -h string:x-canonical-private-synchronous:volume -h int:value:"$vol" "Volume" "$vol%"'
    bindsym --locked XF86AudioLowerVolume exec sh -c 'pactl set-sink-mute @DEFAULT_SINK@ false; pactl set-sink-volume @DEFAULT_SINK@ -5%; vol=$(pactl get-sink-volume @DEFAULT_SINK@ | grep -o "[0-9]*%" | head -1 | tr -d "%"); notify-send -t 900 -h string:x-canonical-private-synchronous:volume -h int:value:"$vol" "Volume" "$vol%"'
    bindsym --locked XF86AudioMute exec sh -c 'pactl set-sink-mute @DEFAULT_SINK@ toggle; mute=$(pactl get-sink-mute @DEFAULT_SINK@ | cut -d" " -f2); vol=$(pactl get-sink-volume @DEFAULT_SINK@ | grep -o "[0-9]*%" | head -1 | tr -d "%"); [ "$mute" = yes ] && notify-send -t 900 -h string:x-canonical-private-synchronous:volume -h int:value:0 "Volume" "Muted" || notify-send -t 900 -h string:x-canonical-private-synchronous:volume -h int:value:"$vol" "Volume" "$vol%"'
    bindsym --locked XF86AudioMicMute exec sh -c 'pactl set-source-mute @DEFAULT_SOURCE@ toggle; mute=$(pactl get-source-mute @DEFAULT_SOURCE@ | cut -d" " -f2); [ "$mute" = yes ] && notify-send -t 900 -h string:x-canonical-private-synchronous:mic "Microphone" "Muted" || notify-send -t 900 -h string:x-canonical-private-synchronous:mic "Microphone" "Unmuted"'
    bindsym --locked XF86AudioPlay exec playerctl play-pause
    bindsym --locked XF86AudioNext exec playerctl next
    bindsym --locked XF86AudioPrev exec playerctl previous
    bindsym $mod+1 workspace number 1
    bindsym $mod+2 workspace number 2
    bindsym $mod+3 workspace number 3
    bindsym $mod+4 workspace number 4
    bindsym $mod+5 workspace number 5
    bindsym $mod+6 workspace number 6
    bindsym $mod+7 workspace number 7
    bindsym $mod+8 workspace number 8
    bindsym $mod+9 workspace number 9
    bindsym $mod+0 workspace number 10
    bindsym $mod+Mod1+1 move container to workspace number 1
    bindsym $mod+Mod1+2 move container to workspace number 2
    bindsym $mod+Mod1+3 move container to workspace number 3
    bindsym $mod+Mod1+4 move container to workspace number 4
    bindsym $mod+Mod1+5 move container to workspace number 5
    bindsym $mod+Mod1+6 move container to workspace number 6
    bindsym $mod+Mod1+7 move container to workspace number 7
    bindsym $mod+Mod1+8 move container to workspace number 8
    bindsym $mod+Mod1+9 move container to workspace number 9
    bindsym $mod+Mod1+0 move container to workspace number 10
  '';
}
