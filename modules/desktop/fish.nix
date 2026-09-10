{ ... }:

{
  programs.fish = {
    enable = true;
    interactiveShellInit = ''
      set -g fish_greeting
      set -g fish_color_autosuggestion 555 brblack
      set -g fish_pager_color_description B3A06D yellow -i
      set -g fish_pager_color_prefix cyan --bold --underline
      set -g fish_pager_color_progress brwhite --background=cyan

      function clear --description "Clear terminal and scrollback"
          printf "\033[2J\033[3J\033[H"
      end
    '';
  };
}
