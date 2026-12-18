{ pkgs, ... }:

{
  programs.kitty = {
    enable = true;
    shellIntegration.mode = null;

    font = {
      name = "Terminess Nerd Font Mono";
      size = 13.5;
    };

    settings = {
      shell = "/run/current-system/sw/bin/fish";
      modify_font = "cell_height 112%";
      window_padding_width = "8 12";
      cursor_blink_interval = 0;
      tab_bar_edge = "top";
      tab_bar_margin_height = "6 4";
      tab_bar_min_tabs = 2;
      tab_bar_style = "separator";
      tab_separator = ''""'';
      tab_title_template = ''" {index} {title} "'';
      allow_remote_control = true;
      close_on_child_death = true;
      confirm_os_window_close = 0;
      cursor_shape = "beam";
      enable_audio_bell = false;
      listen_on = "unix:@kitty";
      mouse_hide_wait = 0;
      scrollback_lines = 100000;
      strip_trailing_spaces = "always";
    };

    keybindings = {
      "ctrl+up" = "change_font_size current +2.0";
      "ctrl+down" = "change_font_size current -2.0";
      "ctrl+0" = "change_font_size current 0";
    };

    extraConfig = ''
      include ${pkgs.vimPlugins.vim-moonfly-colors}/extras/moonfly-kitty.conf
      cursor_text_color #080808
      tab_bar_background #080808
    '';
  };
}
