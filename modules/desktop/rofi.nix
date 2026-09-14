{ pkgs, ... }:

{
  environment.etc."sway/scripts/rofi-launcher-toggle".mode = "0755";
  environment.etc."sway/scripts/rofi-launcher-toggle".text = ''
    #!/bin/sh
    flag="''${XDG_RUNTIME_DIR:-/tmp}/sway-rice-ignore-super-release"
    if [ -e "$flag" ]; then
      rm -f "$flag"
      exit 0
    fi

    pkill -x rofi || rofi -config /etc/xdg/rofi/config.rasi -show drun -p ""
  '';

  environment.etc."sway/scripts/cliphist-menu".mode = "0755";
  environment.etc."sway/scripts/cliphist-menu".text = ''
    #!/bin/sh
    flag="''${XDG_RUNTIME_DIR:-/tmp}/sway-rice-ignore-super-release"
    : > "$flag"

    if pgrep -x rofi >/dev/null 2>&1; then
      pkill -x rofi
      exit 0
    fi

    cache_dir="''${XDG_RUNTIME_DIR:-/tmp}/cliphist-rofi"
    map_file="$cache_dir/items"
    mkdir -p "$cache_dir"
    rm -f "$cache_dir"/*.png "$map_file" 2>/dev/null

    cliphist list > "$map_file"
    selected=$(
      nl -ba -w1 -s '	' "$map_file" | while IFS='	' read -r idx item; do
        preview=$(printf "%s" "$item" | cut -f2-)
        case "$preview" in
          "[[ binary data"*|"[binary data"*)
            icon="$cache_dir/$idx.png"
            printf "%s" "$item" | cliphist decode > "$icon" 2>/dev/null || rm -f "$icon"
            if [ -s "$icon" ]; then
              printf '%s\0icon\x1f%s\n' "$idx" "$icon"
            else
              printf '%s\n' "$idx"
            fi
            ;;
          *)
            printf '%s  %s\n' "$idx" "$preview"
            ;;
        esac
      done | rofi -dmenu -config /etc/xdg/rofi/clipboard.rasi -p ""
    )

    idx=$(printf "%s" "$selected" | cut -d " " -f1)
    case "$idx" in
      *[!0-9]*|"") exit 0 ;;
    esac

    item=$(sed -n "$idx p" "$map_file")
    [ -n "$item" ] && printf "%s" "$item" | cliphist decode | wl-copy
  '';

  environment.etc."sway/scripts/rofi-power-menu".mode = "0755";
  environment.etc."sway/scripts/rofi-power-menu".text = ''
    #!/bin/sh

    case "''${1:-}" in
      "")
        printf '%s\n' \
          '  Lock' \
          '  Suspend' \
          '  Log out' \
          '  Reboot' \
          '  Power off'
        ;;
      *Lock) ${pkgs.hyprlock}/bin/hyprlock --config /etc/xdg/hypr/hyprlock.conf ;;
      *Suspend) ${pkgs.systemd}/bin/systemctl suspend ;;
      *'Log out') ${pkgs.niri}/bin/niri msg action quit --skip-confirmation ;;
      *Reboot) ${pkgs.systemd}/bin/systemctl reboot ;;
      *'Power off') ${pkgs.systemd}/bin/systemctl poweroff ;;
    esac
  '';

  environment.etc."xdg/rofi/clipboard.rasi".text = ''
    configuration {
      modi: "drun";
      show-icons: true;
      kb-primary-paste: "";
      kb-secondary-paste: "";
      kb-cancel: "Escape,Control+g,Control+bracketleft,Super+v,Super+V,Control+v,Control+V";
    }

    * {
      bg: #1d2021f2;
      bg-alt: #282828;
      fg: #ebdbb2;
      muted: #928374;
      accent: #F2A6D7;
      selected: #3c3836;
      border: #665c54;
      font: "sans-serif 13";
    }

    window {
      width: 32%;
      location: center;
      anchor: center;
      background-color: @bg;
      border: 2px;
      border-color: @border;
      border-radius: 10px;
      padding: 12px;
    }
    mainbox { background-color: transparent; children: [ "inputbar", "listview" ]; spacing: 10px; }
    inputbar { background-color: @bg-alt; text-color: @fg; border-radius: 7px; padding: 8px 10px; children: [ "entry" ]; }
    entry { text-color: @fg; placeholder: "Search clipboard..."; placeholder-color: @muted; }
    listview { background-color: transparent; lines: 5; columns: 1; fixed-height: false; }
    element { background-color: transparent; text-color: @fg; border-radius: 7px; padding: 8px; spacing: 10px; }
    element normal.normal { background-color: transparent; text-color: @fg; }
    element alternate.normal { background-color: transparent; text-color: @fg; }
    element selected.normal { background-color: @selected; text-color: @fg; }
    element-text { background-color: transparent; text-color: inherit; vertical-align: 0.5; }
    element-icon { background-color: transparent; size: 88px; vertical-align: 0.5; }
  '';

  environment.etc."xdg/rofi/power-menu.rasi".source = ./power-menu.rasi;
  environment.etc."sway/scripts/bluetooth-status" = {
    source = ./bluetooth-status;
    mode = "0755";
  };
  environment.etc."sway/scripts/bluetooth-menu" = {
    source = ./bluetooth-menu;
    mode = "0755";
  };
  environment.etc."xdg/rofi/bluetooth.rasi".source = ./bluetooth.rasi;

  environment.etc."xdg/rofi/config.rasi".text = ''
    configuration {
      modi: "drun";
      show-icons: true;
      display-drun: "";
      drun-display-format: "{name}";
    }

    * {
      bg: #1d2021f2;
      bg-alt: #282828;
      fg: #ebdbb2;
      muted: #928374;
      accent: #F2A6D7;
      selected: #3c3836;
      border: #665c54;
      font: "sans-serif 14";
    }

    window {
      width: 42%;
      location: center;
      anchor: center;
      background-color: @bg;
      border: 2px;
      border-color: @border;
      border-radius: 12px;
      padding: 14px;
    }
    mainbox { background-color: transparent; children: [ "inputbar", "listview" ]; spacing: 12px; }
    inputbar { background-color: @bg-alt; text-color: @fg; border-radius: 8px; padding: 10px 12px; children: [ "entry" ]; }
    entry { text-color: @fg; placeholder: "Search applications..."; placeholder-color: @muted; }
    prompt { enabled: false; width: 0px; text-color: transparent; }
    textbox-prompt-colon { enabled: false; width: 0px; }
    listview { background-color: transparent; lines: 8; columns: 1; fixed-height: false; }
    element { background-color: transparent; text-color: @fg; border-radius: 8px; padding: 8px; spacing: 10px; }
    element normal.normal { background-color: transparent; text-color: @fg; }
    element alternate.normal { background-color: transparent; text-color: @fg; }
    element selected.normal { background-color: @selected; text-color: @fg; }
    element-text { background-color: transparent; text-color: inherit; vertical-align: 0.5; }
    element-icon { background-color: transparent; size: 28px; vertical-align: 0.5; }
  '';
}
