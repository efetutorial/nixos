{ lib, osConfig, ... }:

let
  inherit (osConfig.meow.desktop) primaryOutput secondaryOutput;

  lua = lib.generators.mkLuaInline;
  toLua = lib.generators.toLua { multiline = false; };
  call = args: { _args = args; };

  dsp = name: args: lua "hl.dsp.${name}(${lib.concatMapStringsSep ", " toLua args})";
  exec = cmd: dsp "exec_cmd" [ cmd ];
  app = cmd: exec "uwsm app -- ${cmd}";
  qs = target: fn: exec "qs ipc call ${target} ${fn}";

  bind =
    keys: action:
    call [
      keys
      action
    ];
  bindWith =
    opts: keys: action:
    call [
      keys
      action
      opts
    ];
  locked = bindWith { locked = true; };
  lockedRepeat = bindWith {
    locked = true;
    repeating = true;
  };
  mouse = bindWith { mouse = true; };

  directions = [
    "left"
    "right"
    "up"
    "down"
  ];
in
{
  wayland.windowManager.hyprland = {
    enable = true;
    package = osConfig.programs.hyprland.package;
    portalPackage = null;
    configType = "lua";
    systemd.enable = false;

    settings = {
      monitor = [
        {
          output = primaryOutput;
          mode = "2560x1440@240";
          position = "0x0";
          scale = 1;
        }
        {
          output = secondaryOutput;
          mode = "preferred";
          position = "auto-right";
          scale = 1;
        }
        {
          output = "";
          mode = "preferred";
          position = "auto";
          scale = "auto";
        }
      ];

      on = call [
        "hyprland.start"
        (lua ''function() hl.exec_cmd("uwsm app -- gsr-ui launch-hide") end'')
      ];

      env = [
        (call [
          "XCURSOR_SIZE"
          "24"
        ])
        (call [
          "HYPRCURSOR_SIZE"
          "24"
        ])
      ];

      config = {
        general = {
          gaps_in = 4;
          gaps_out = 8;
          border_size = 1;
          col = {
            active_border = "rgb(80a0ff)";
            inactive_border = "rgb(323437)";
          };
          resize_on_border = true;
          allow_tearing = false;
          layout = "dwindle";
        };

        decoration = {
          rounding = 6;
          rounding_power = 2;
          active_opacity = 1.0;
          inactive_opacity = 1.0;
          shadow.enabled = false;
          blur.enabled = false;
        };

        animations.enabled = true;
        dwindle.preserve_split = true;
        master.new_status = "master";

        misc = {
          force_default_wallpaper = 0;
          disable_hyprland_logo = true;
        };

        render.cm_auto_hdr = 0;
        layers.allow_new_top_layers_over_existing_fullscreen = true;

        input = {
          kb_layout = "tr";
          numlock_by_default = true;
          follow_mouse = 1;
          sensitivity = 0;
          accel_profile = "flat";
        };
      };

      curve = call [
        "snap"
        {
          type = "bezier";
          points = [
            [
              0.2
              1
            ]
            [
              0.3
              1
            ]
          ];
        }
      ];

      animation =
        let
          on =
            leaf: speed: extra:
            {
              inherit leaf speed;
              enabled = true;
              bezier = "snap";
            }
            // extra;
          off = leaf: {
            inherit leaf;
            enabled = false;
          };
        in
        [
          (on "global" 1.5 { })
          (on "windowsIn" 1.5 { style = "popin 97%"; })
          (on "windowsOut" 1 { style = "popin 97%"; })
          (on "windowsMove" 1.5 { })
          (on "fade" 1.5 { })
          (off "workspaces")
          (off "border")
          (off "borderangle")
          (off "layers")
          (off "zoomFactor")
        ];

      bind = [
        (bind "SUPER + T" (app "kitty"))
        (bind "SUPER + Q" (dsp "window.close" [ ]))
        (bind "SUPER + SHIFT + E" (exec "uwsm stop"))
        (bind "SUPER + E" (app "dolphin"))
        (bind "SUPER + V" (dsp "window.float" [ { action = "toggle"; } ]))
        (bind "SUPER + SPACE" (qs "launcher" "open apps"))
        (bind "SUPER + P" (dsp "window.pseudo" [ ]))
        (bind "SUPER + J" (dsp "layout" [ "togglesplit" ]))

        (bind "SUPER + W" (app "helium"))
        (bind "SUPER + F" (dsp "window.fullscreen" [ { mode = "maximized"; } ]))
        (bind "SUPER + SHIFT + F" (dsp "window.fullscreen" [ { mode = "fullscreen"; } ]))
        (bind "SUPER + L" (exec "loginctl lock-session"))
        (bind "SUPER + SHIFT + V" (qs "launcher" "open clip"))
        (bind "SUPER + X" (qs "launcher" "open power"))
        (bind "SUPER + N" (qs "notifs" "toggle"))
        (bind "SUPER + SHIFT + C" (exec "hyprpicker -a"))

        (bind "Print" (exec "hyprshot -m output -m active"))
        (bind "SUPER + SHIFT + S" (exec "hyprshot -z -m region"))
        (bind "SUPER + SHIFT + W" (exec "hyprshot -z -m window"))
      ]
      ++ map (direction: bind "SUPER + ${direction}" (dsp "focus" [ { inherit direction; } ])) directions
      ++ map (
        direction: bind "SUPER + CTRL + ${direction}" (dsp "window.move" [ { inherit direction; } ])
      ) directions
      ++ lib.concatMap (
        workspace:
        let
          key = toString (lib.mod workspace 10);
        in
        [
          (bind "SUPER + ${key}" (dsp "focus" [ { inherit workspace; } ]))
          (bind "SUPER + CTRL + ${key}" (dsp "window.move" [ { inherit workspace; } ]))
          (bind "SUPER + ALT + ${key}" (
            dsp "window.move" [
              {
                inherit workspace;
                follow = false;
              }
            ]
          ))
        ]
      ) (lib.range 1 10)
      ++ [
        (bind "SUPER + S" (dsp "workspace.toggle_special" [ "magic" ]))
        (bind "SUPER + ALT + S" (dsp "window.move" [ { workspace = "special:magic"; } ]))

        (bind "SUPER + mouse_down" (dsp "focus" [ { workspace = "e+1"; } ]))
        (bind "SUPER + mouse_up" (dsp "focus" [ { workspace = "e-1"; } ]))

        (mouse "SUPER + mouse:272" (dsp "window.drag" [ ]))
        (mouse "SUPER + mouse:273" (dsp "window.resize" [ ]))

        (lockedRepeat "XF86AudioRaiseVolume" (exec "wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"))
        (lockedRepeat "XF86AudioLowerVolume" (exec "wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"))
        (locked "XF86AudioMute" (exec "wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"))
        (locked "XF86AudioMicMute" (exec "wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"))
        (locked "XF86AudioNext" (exec "playerctl next"))
        (locked "XF86AudioPause" (exec "playerctl play-pause"))
        (locked "XF86AudioPlay" (exec "playerctl play-pause"))
        (locked "XF86AudioPrev" (exec "playerctl previous"))
      ];

      workspace_rule = [
        {
          workspace = "1";
          monitor = primaryOutput;
          default = true;
        }
        {
          workspace = "2";
          monitor = secondaryOutput;
          default = true;
        }
      ];

      window_rule = [
        {
          name = "suppress-maximize-events";
          match.class = ".*";
          suppress_event = "maximize";
        }
        {
          name = "fix-xwayland-drags";
          match = {
            class = "^$";
            title = "^$";
            xwayland = true;
            float = true;
            fullscreen = false;
            pin = false;
          };
          no_focus = true;
        }
        {
          name = "pip";
          match.title = "^Picture[ -]in[ -][Pp]icture$";
          float = true;
          pin = true;
        }
      ];

      layer_rule = {
        name = "quickshell";
        match.namespace = "^qs-";
        no_anim = true;
      };
    };
  };
}
