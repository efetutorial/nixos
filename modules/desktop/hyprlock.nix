{ ... }:

{
  programs.hyprlock.enable = true;

  environment.etc."xdg/hypr/hyprlock.conf".text = ''
    $accent = rgb(F2A6D7)
    $bg = rgb(1d2021)
    $fg = rgb(ebdbb2)
    $muted = rgb(928374)
    $red = rgb(fb4934)
    $blue = rgb(83a598)
    $font = sans-serif

    general {
      hide_cursor = true
      immediate_render = true
    }

    animations {
      enabled = true
      bezier = easeOut, 0.16, 1, 0.3, 1
      animation = fadeIn, 1, 4, easeOut
      animation = fadeOut, 1, 3, easeOut
      animation = inputFieldDots, 1, 2, easeOut
    }

    background {
      monitor =
      path = screenshot
      blur_passes = 4
      blur_size = 8
      noise = 0.015
      contrast = 0.92
      brightness = 0.62
      vibrancy = 0.18
      vibrancy_darkness = 0.35
    }

    label {
      monitor =
      text = $TIME
      color = $accent
      font_size = 76
      font_family = $font
      position = 0, 120
      halign = center
      valign = center
    }

    label {
      monitor =
      text = cmd[update:60000] date +"%A, %d %B"
      color = $fg
      font_size = 18
      font_family = $font
      position = 0, 66
      halign = center
      valign = center
    }

    label {
      monitor =
      text = meow@nixos
      color = $muted
      font_size = 14
      font_family = $font
      position = 0, 14
      halign = center
      valign = center
    }

    input-field {
      monitor =
      size = 300, 46
      outline_thickness = 2
      dots_size = 0.22
      dots_spacing = 0.18
      dots_center = true
      outer_color = rgba(F2A6D7cc)
      inner_color = rgba(282828ee)
      font_color = $fg
      fade_on_empty = false
      placeholder_text = <span foreground="##928374">Password</span>
      fail_text = <span foreground="##fb4934">Wrong password</span>
      check_text = <span foreground="##83a598">Checking...</span>
      capslock_color = $red
      fail_color = $red
      check_color = $blue
      rounding = 14
      shadow_passes = 2
      shadow_size = 4
      shadow_color = rgba(00000066)
      font_family = $font
      position = 0, -72
      halign = center
      valign = center
    }
  '';
}
