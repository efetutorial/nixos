fish_add_path "$HOME/.local/bin"
fish_add_path "$HOME/.grok/bin"
fish_add_path "$HOME/.opencode/bin"

# Some terminals started outside Sway's process tree miss WAYLAND_DISPLAY.
# Recover it from the user service manager so tools such as fastfetch query
# the compositor's active mode instead of guessing from the monitor EDID.
if status is-interactive; and not set -q WAYLAND_DISPLAY
    set -l wayland_display (systemctl --user show-environment \
        | string match 'WAYLAND_DISPLAY=*' \
        | string replace 'WAYLAND_DISPLAY=' '')

    if test -n "$wayland_display"; and test -S "$XDG_RUNTIME_DIR/$wayland_display"
        set -gx WAYLAND_DISPLAY $wayland_display
        set -gx XDG_SESSION_TYPE wayland
    end
end
