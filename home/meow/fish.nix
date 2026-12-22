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

      set -g fish_greeting

      set -g __fish_git_prompt_showdirtystate 1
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

    functions.fish_prompt = ''
      set -l last_status $status
      set_color 80a0ff --bold
      echo -n (prompt_pwd --full-length-dirs 2)
      set_color normal
      set -l branch (fish_git_prompt '%s')
      if test -n "$branch"
          set_color 949494
          echo -n "   $branch"
      end
      if test $last_status -ne 0
          set_color ff5d5d
      else
          set_color bdbdbd
      end
      echo -n ' ❯ '
      set_color normal
    '';

    functions.fish_right_prompt = ''
      if test $CMD_DURATION -ge 3000
          set_color 626262
          printf '%.1fs' (math $CMD_DURATION / 1000)
          set_color normal
      end
    '';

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
