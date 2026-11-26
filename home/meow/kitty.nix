{ ... }:

{
  xdg.configFile."kitty/kitty.conf".text = ''
    shell /run/current-system/sw/bin/fish
    font_family JetBrainsMono Nerd Font
    font_size 11.5
    modify_font cell_height 112%
    window_padding_width 8 12
    hide_window_decorations yes
    cursor_trail 3
    cursor_trail_decay 0.08 0.25
    cursor_blink_interval 0.6 ease-in-out
    tab_bar_edge top
    tab_bar_margin_height 6 4
    tab_bar_min_tabs 2
    tab_bar_style powerline
    tab_powerline_style round
    tab_title_template " {index}  {title} "
    background #161616
    background_opacity 0.88
    dynamic_background_opacity yes
    foreground #ebdbb2
    cursor #ebdbb2
    cursor_text_color #161616
    selection_background #504945
    selection_foreground #ebdbb2
    color0 #1d2021
    color1 #cc241d
    color2 #F2A6D7
    color3 #d79921
    color4 #458588
    color5 #b16286
    color6 #F2A6D7
    color7 #a89984
    color8 #928374
    color9 #fb4934
    color10 #F2A6D7
    color11 #fabd2f
    color12 #83a598
    color13 #d3869b
    color14 #F2A6D7
    color15 #ebdbb2
    allow_remote_control yes
    close_on_child_death yes
    confirm_os_window_close 0
    cursor_shape beam
    enable_audio_bell no
    listen_on unix:@kitty
    mouse_hide_wait 0
    scrollback_lines 100000
    strip_trailing_spaces always
    include current-theme.conf
  '';

  # Preserve the current user palette, after the base terminal settings.
  xdg.configFile."kitty/theme.conf".source = ./kitty-theme.conf;
  xdg.configFile."kitty/current-theme.conf".source = ./kitty-theme.conf;
  # Replace the old relative theme symlink; its target and palette are backed up.
  xdg.configFile."kitty/current-theme.conf".force = true;
}
