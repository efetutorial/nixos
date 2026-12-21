if status is-interactive; and not set -q WAYLAND_DISPLAY
    set -l wayland_display (systemctl --user show-environment \
        | string match 'WAYLAND_DISPLAY=*' \
        | string replace 'WAYLAND_DISPLAY=' '')

    if test -n "$wayland_display"; and test -S "$XDG_RUNTIME_DIR/$wayland_display"
        set -gx WAYLAND_DISPLAY $wayland_display
        set -gx XDG_SESSION_TYPE wayland
    end
end

fish_add_path -P ~/.local/bin ~/.grok/bin ~/.opencode/bin ~/.npm-global/bin
