set -g fish_greeting

set -g __fish_git_prompt_showdirtystate 1
set -g __fish_git_prompt_char_dirtystate '*'
set -g __fish_git_prompt_char_stagedstate '+'
set -g __fish_git_prompt_char_untrackedfiles ""

function fish_prompt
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
end

function fish_right_prompt
    if test $CMD_DURATION -ge 3000
        set_color 626262
        printf '%.1fs' (math $CMD_DURATION / 1000)
        set_color normal
    end
end

function clear --description "Clear terminal and scrollback"
    printf "\033[2J\033[3J\033[H"
end
