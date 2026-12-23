{
  config,
  lib,
  pkgs,
  ...
}:

{
  home.packages = with pkgs; [
    eza
    tig
    yazi
  ];

  home.sessionPath = map (path: "${config.home.homeDirectory}/${path}") [
    ".local/bin"
    ".grok/bin"
    ".opencode/bin"
    ".npm-global/bin"
  ];

  xdg.configFile."tig/config".text = ''
    set line-graphics = utf-8
    set tab-size = 4
    color cursor 15 blue
    set main-view = date:relative id:yes author:full commit-title:yes,graph,refs,overflow=no
  '';

  programs.fish = {
    enable = true;
    shellInit = ''
      if status is-interactive; and not set -q WAYLAND_DISPLAY
          set -l wayland_display (systemctl --user show-environment \
              | string match 'WAYLAND_DISPLAY=*' \
              | string replace 'WAYLAND_DISPLAY=' ''')

          if test -n "$wayland_display"; and test -S "$XDG_RUNTIME_DIR/$wayland_display"
              set -gx WAYLAND_DISPLAY $wayland_display
              set -gx XDG_SESSION_TYPE wayland
          end
      end

      fish_add_path -P ${lib.concatStringsSep " " config.home.sessionPath}
    '';
    interactiveShellInit = ''
      source ${pkgs.vimPlugins.vim-moonfly-colors}/extras/moonfly.fish
      set -g fish_color_user 80a0ff
      set -g fish_color_host 808080
      set -g fish_color_host_remote 808080
      set -g fish_color_cwd e4e4e4
      set -g fish_color_command 80a0ff
      set -g fish_color_keyword 80a0ff
      set -g fish_color_param bdbdbd
      set -g fish_color_option 808080
      set -g fish_color_quote e4e4e4
      set -g fish_color_operator 808080
      set -g fish_color_redirection 808080

      set -g fish_greeting

      set -g __fish_git_prompt_showdirtystate 1
      set -g __fish_git_prompt_color 808080
      set -g __fish_git_prompt_color_branch bdbdbd
      set -g __fish_git_prompt_color_dirtystate 80a0ff
      set -g __fish_git_prompt_color_stagedstate 80a0ff
      set -g __fish_git_prompt_char_dirtystate '*'
      set -g __fish_git_prompt_char_stagedstate '+'
      set -g __fish_git_prompt_char_untrackedfiles ""
    '';

    shellAliases = {
      ls = "eza --icons=auto --group-directories-first";
      ll = "eza -l --icons=auto --group-directories-first --git --time-style=relative";
      la = "eza -la --icons=auto --group-directories-first --git --time-style=relative";
      lt = "eza --tree --level=2 --icons=auto --group-directories-first";
    };

    functions.clear = {
      description = "Clear terminal and scrollback";
      body = ''
        printf "\033[2J\033[3J\033[H"
      '';
    };

    functions.sudo = ''
      if test "$argv[1]" != nvim
          command sudo $argv
          return
      end

      set -l files $argv[2..-1]
      if test "$files[1]" = --
          set -e files[1]
      end

      for file in $files
          if test -e $file; or test -L $file
              test -w $file; and continue
          else
              set -l parent (path dirname -- $file)
              test -w $parent; and test -x $parent; and continue
          end
          SUDO_EDITOR=(command -s nvim) command sudo -e -- $files
          return
      end

      command nvim -- $files
    '';
  };

  programs.atuin = {
    enable = true;
    enableFishIntegration = true;
    enableBashIntegration = false;
    enableZshIntegration = false;
    flags = [ "--disable-up-arrow" ];
    settings = {
      update_check = false;
      style = "compact";
    };
  };

  programs.zoxide = {
    enable = true;
    enableFishIntegration = true;
    enableBashIntegration = false;
    enableZshIntegration = false;
  };
}
