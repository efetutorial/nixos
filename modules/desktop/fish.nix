{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    eza
    zoxide
  ];

  programs.fish = {
    enable = true;
    interactiveShellInit = ''
      set -g fish_greeting

      # Syntax colours from the kitty palette.
      set -g fish_color_normal ececee
      set -g fish_color_command ffffff --bold
      set -g fish_color_keyword B4C6E1
      set -g fish_color_param ececee
      set -g fish_color_option B4C6E1
      set -g fish_color_quote BFEB95
      set -g fish_color_escape A6E5EB
      set -g fish_color_operator A6E5EB
      set -g fish_color_redirection A6E5EB
      set -g fish_color_end 9a9aa2
      set -g fish_color_error E2AAAE
      set -g fish_color_comment A08B90 --italics
      set -g fish_color_autosuggestion 5a5a62
      set -g fish_color_valid_path --underline
      set -g fish_color_selection --background=34343a
      set -g fish_color_search_match --background=34343a
      set -g fish_color_cwd B4C6E1
      set -g fish_pager_color_prefix ffffff --bold
      set -g fish_pager_color_completion ececee
      set -g fish_pager_color_description A08B90 --italics
      set -g fish_pager_color_progress 1c1c1e --background=ececee
      set -g fish_pager_color_selected_background --background=34343a

      # Prompt: short path, git branch (* when dirty), arrow turns red after a failed command.
      set -g __fish_git_prompt_showdirtystate 1
      set -g __fish_git_prompt_char_dirtystate '*'
      set -g __fish_git_prompt_char_stagedstate '+'
      set -g __fish_git_prompt_char_untrackedfiles ""

      function fish_prompt
          set -l last_status $status
          set_color B4C6E1 --bold
          echo -n (prompt_pwd --full-length-dirs 2)
          set_color normal
          set -l branch (fish_git_prompt '%s')
          if test -n "$branch"
              set_color A08B90
              echo -n "   $branch"
          end
          if test $last_status -ne 0
              set_color E2AAAE
          else
              set_color ececee
          end
          echo -n ' ❯ '
          set_color normal
      end

      # Right side: how long the last command took, when it was slow.
      function fish_right_prompt
          if test $CMD_DURATION -ge 3000
              set_color 5a5a62
              printf '%.1fs' (math $CMD_DURATION / 1000)
              set_color normal
          end
      end

      function clear --description "Clear terminal and scrollback"
          printf "\033[2J\033[3J\033[H"
      end

      # Files with icons and git status.
      alias ls 'eza --icons=auto --group-directories-first'
      alias ll 'eza -l --icons=auto --group-directories-first --git --time-style=relative'
      alias la 'eza -la --icons=auto --group-directories-first --git --time-style=relative'
      alias lt 'eza --tree --level=2 --icons=auto --group-directories-first'

      # z <part of a path> jumps to frequent directories; Ctrl+R searches history.
      zoxide init fish | source
      atuin init fish --disable-up-arrow | source
    '';
  };
}
