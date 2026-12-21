{ pkgs, ... }:

let
  c = {
    bg = "#080808";
    grey7 = "#121212";
    grey11 = "#1c1c1c";
    grey13 = "#212121";
    grey0 = "#323437";
    grey1 = "#373c4d";
    grey27 = "#444444";
    grey39 = "#626262";
    grey50 = "#808080";
    grey58 = "#949494";
    grey62 = "#9e9e9e";
    grey70 = "#b2b2b2";
    grey89 = "#e4e4e4";
    white = "#c6c6c6";
    red = "#ff5d5d";
    crimson = "#ff5189";
    cranberry = "#e65e72";
    orange = "#de935f";
    yellow = "#e3c78a";
    khaki = "#c6c684";
    lime = "#85dc85";
    green = "#8cc85f";
    emerald = "#36c692";
    turquoise = "#79dac8";
    sky = "#74b2ff";
    blue = "#80a0ff";
    lavender = "#adadf3";
    violet = "#cf87e8";
    purple = "#ae81ff";
    orchid = "#e196a2";
    haze = "#88a2b7";
  };

  status = name: color: {
    ${name} = color;
    "${name}.background" = "${color}1a";
    "${name}.border" = color;
  };

  fg = color: { inherit color; };

  moonfly = {
    "$schema" = "https://zed.dev/schema/themes/v0.2.0.json";
    name = "Moonfly";
    author = "bluz71";
    themes = [
      {
        name = "Moonfly";
        appearance = "dark";
        style =
          {
            background = c.bg;
            border = c.grey0;
            "border.variant" = c.grey0;
            "border.focused" = c.blue;
            "border.selected" = c.blue;
            "border.transparent" = "#00000000";
            "border.disabled" = c.grey0;

            "elevated_surface.background" = c.grey7;
            "surface.background" = c.bg;
            "panel.background" = c.bg;
            "panel.focused_border" = c.blue;
            "pane.focused_border" = c.blue;
            "status_bar.background" = c.bg;
            "title_bar.background" = c.bg;
            "title_bar.inactive_background" = c.bg;
            "toolbar.background" = c.bg;
            "tab_bar.background" = c.bg;
            "tab.inactive_background" = c.bg;
            "tab.active_background" = c.grey11;

            "element.background" = c.grey11;
            "element.hover" = c.grey11;
            "element.active" = c.grey0;
            "element.selected" = c.grey0;
            "element.disabled" = c.grey11;
            "ghost_element.background" = "#00000000";
            "ghost_element.hover" = c.grey11;
            "ghost_element.active" = c.grey0;
            "ghost_element.selected" = c.grey0;
            "ghost_element.disabled" = "#00000000";
            "drop_target.background" = "${c.blue}26";

            text = c.white;
            "text.muted" = c.grey58;
            "text.placeholder" = c.grey39;
            "text.disabled" = c.grey39;
            "text.accent" = c.blue;
            icon = c.white;
            "icon.muted" = c.grey58;
            "icon.disabled" = c.grey39;
            "icon.placeholder" = c.grey39;
            "icon.accent" = c.blue;
            "link_text.hover" = c.purple;

            "search.match_background" = c.grey1;
            "scrollbar.thumb.background" = "${c.grey0}99";
            "scrollbar.thumb.hover_background" = c.grey0;
            "scrollbar.thumb.border" = "#00000000";
            "scrollbar.track.background" = "#00000000";
            "scrollbar.track.border" = "#00000000";

            "editor.background" = c.bg;
            "editor.foreground" = c.white;
            "editor.gutter.background" = c.bg;
            "editor.subheader.background" = c.grey7;
            "editor.active_line.background" = c.grey11;
            "editor.highlighted_line.background" = c.grey11;
            "editor.line_number" = c.grey39;
            "editor.active_line_number" = c.blue;
            "editor.invisible" = c.grey27;
            "editor.wrap_guide" = c.grey11;
            "editor.active_wrap_guide" = c.grey0;
            "editor.indent_guide" = c.grey11;
            "editor.indent_guide_active" = c.grey0;
            "editor.document_highlight.read_background" = "${c.grey0}80";
            "editor.document_highlight.write_background" = "${c.grey0}b3";

            "terminal.background" = c.bg;
            "terminal.foreground" = "#bdbdbd";
            "terminal.bright_foreground" = c.grey89;
            "terminal.dim_foreground" = c.grey58;
            "terminal.ansi.black" = c.grey0;
            "terminal.ansi.red" = c.red;
            "terminal.ansi.green" = c.green;
            "terminal.ansi.yellow" = c.yellow;
            "terminal.ansi.blue" = c.blue;
            "terminal.ansi.magenta" = c.violet;
            "terminal.ansi.cyan" = c.turquoise;
            "terminal.ansi.white" = c.white;
            "terminal.ansi.bright_black" = c.grey58;
            "terminal.ansi.bright_red" = c.crimson;
            "terminal.ansi.bright_green" = c.emerald;
            "terminal.ansi.bright_yellow" = c.khaki;
            "terminal.ansi.bright_blue" = c.sky;
            "terminal.ansi.bright_magenta" = c.purple;
            "terminal.ansi.bright_cyan" = c.lime;
            "terminal.ansi.bright_white" = c.grey89;

            players = [
              {
                cursor = c.grey62;
                background = c.grey62;
                selection = c.grey0;
              }
            ];

            syntax = {
              attribute = fg c.sky;
              boolean = fg c.cranberry;
              comment = fg c.grey58 // {
                font_style = "italic";
              };
              "comment.doc" = fg c.haze;
              constant = fg c.turquoise;
              constructor = fg c.emerald;
              embedded = fg c.white;
              emphasis = fg c.orchid // {
                font_style = "italic";
              };
              "emphasis.strong" = fg c.orchid // {
                font_weight = 700;
              };
              enum = fg c.emerald;
              function = fg c.sky;
              hint = fg c.grey58;
              keyword = fg c.violet;
              label = fg c.turquoise;
              link_text = fg c.green;
              link_uri = fg c.purple;
              number = fg c.orange;
              operator = fg c.cranberry;
              predictive = fg c.grey39 // {
                font_style = "italic";
              };
              preproc = fg c.cranberry;
              primary = fg c.white;
              property = fg c.lavender;
              punctuation = fg c.white;
              "punctuation.bracket" = fg c.white;
              "punctuation.delimiter" = fg c.white;
              "punctuation.list_marker" = fg c.cranberry;
              "punctuation.special" = fg c.cranberry;
              string = fg c.khaki;
              "string.escape" = fg c.cranberry;
              "string.regex" = fg c.turquoise;
              "string.special" = fg c.cranberry;
              "string.special.symbol" = fg c.purple;
              tag = fg c.blue;
              "text.literal" = fg c.khaki;
              title = fg c.violet;
              type = fg c.emerald;
              variable = fg c.white;
              "variable.special" = fg c.green;
              variant = fg c.emerald;
            };
          }
          // status "error" c.red
          // status "warning" c.yellow
          // status "info" c.sky
          // status "hint" c.turquoise
          // status "success" c.green
          // status "created" c.green
          // status "modified" c.sky
          // status "deleted" c.red
          // status "renamed" c.purple
          // status "conflict" c.orange
          // status "predictive" c.grey39
          // status "ignored" c.grey39
          // status "hidden" c.grey39
          // status "unreachable" c.grey50;
      }
    ];
  };
in
{
  programs.zed-editor = {
    enable = true;
    extraPackages = [
      pkgs.zed-discord-presence
      pkgs.nil
      pkgs.clang-tools
    ];
    extensions = [
      "html"
      "discord-presence"
      "nix"
      "lua"

      "scss"
      "vue"
      "svelte"
      "astro"
      "php"
      "sql"

      "toml"
      "dockerfile"
      "docker-compose"
      "make"
      "xml"
      "ini"
      "env"
      "git-firefly"

      "java"
      "kotlin"
      "csharp"
      "dart"
      "zig"

      "ruby"
      "elixir"
      "haskell"
      "proto"
      "graphql"
      "latex"
      "typst"
    ];
    themes.moonfly = moonfly;

    userSettings = {
      theme = {
        mode = "dark";
        dark = "Moonfly";
        light = "Moonfly";
      };
      ui_font_family = "Terminess Nerd Font Mono";
      ui_font_size = 18;
      buffer_font_family = "Terminess Nerd Font Mono";
      buffer_font_size = 18;
      terminal.font_family = "Terminess Nerd Font Mono";

      base_keymap = "VSCode";
      vim_mode = false;
      enable_language_server = true;
      show_edit_predictions = false;
      show_completions_on_input = false;
      diagnostics.button = false;
      search.button = false;
      agent = {
        button = false;
        threads_sidebar.position = "right";
      };
      languages.Nix.language_servers = [
        "nil"
        "!nixd"
        "..."
      ];
      languages.C.language_servers = [
        "clangd"
        "!sourcekit-lsp"
        "..."
      ];
      languages."C++".language_servers = [
        "clangd"
        "!sourcekit-lsp"
        "..."
      ];
      telemetry = {
        diagnostics = false;
        metrics = false;
        anthropic_retention = false;
      };
    };
  };
}
