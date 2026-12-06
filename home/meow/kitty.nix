{ ... }:

{
  xdg.configFile."kitty/kitty.conf".text = ''
    shell /run/current-system/sw/bin/fish
    font_family JetBrainsMono Nerd Font
    font_size 11.5
    modify_font cell_height 112%
    window_padding_width 8 12
    hide_window_decorations no
    cursor_trail 3
    cursor_trail_decay 0.08 0.25
    cursor_blink_interval 0.6 ease-in-out
    tab_bar_edge top
    tab_bar_margin_height 6 4
    tab_bar_min_tabs 2
    tab_bar_style powerline
    tab_powerline_style round
    tab_title_template " {index}  {title} "
    background_opacity 0.70
    dynamic_background_opacity yes
    allow_remote_control yes
    close_on_child_death yes
    confirm_os_window_close 0
    cursor_shape beam
    enable_audio_bell no
    listen_on unix:@kitty
    mouse_hide_wait 0
    scrollback_lines 100000
    strip_trailing_spaces always
    map ctrl+up change_font_size current +2.0
    map ctrl+down change_font_size current -2.0
    map ctrl+0 change_font_size current 0
    include current-theme.conf
    transparent_background_colors #404042 #373739
    background_blur 1
  '';

  xdg.configFile."kitty/theme.conf".source = ./kitty-theme.conf;
  xdg.configFile."kitty/current-theme.conf".source = ./kitty-theme.conf;
  # Replace the old relative theme symlink; its target and palette are backed up.
  xdg.configFile."kitty/current-theme.conf".force = true;
}
