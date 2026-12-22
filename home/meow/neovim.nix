{
  inputs,
  lib,
  pkgs,
  ...
}:

let
  grammars = pkgs.vimPlugins.nvim-treesitter.withPlugins (
    p: with p; [
      bash
      c
      diff
      dtd
      html
      javascript
      jsdoc
      json
      lua
      luadoc
      luap
      markdown
      markdown_inline
      nix
      printf
      python
      query
      regex
      toml
      tsx
      typescript
      vim
      vimdoc
      xml
      yaml
    ]
  );

  treesitterDir = pkgs.symlinkJoin {
    name = "nvim-treesitter-install-dir";
    paths = lib.closePropagation grammars.dependencies;
  };
in
{
  imports = [ inputs.nixvim.homeModules.nixvim ];

  programs.nixvim = {
    enable = true;
    nixpkgs.source = inputs.nixpkgs;
    defaultEditor = true;
    viAlias = true;
    vimAlias = true;
    withPython3 = false;
    withRuby = false;

    extraPackages = with pkgs; [
      ripgrep
      fd
      fzf
      lazygit
      nil
      statix
      nixfmt
      lua-language-server
      stylua
      shfmt
    ];

    files."lua/config/options.lua".opts.relativenumber = false;

    plugins.lazy = {
      enable = true;

      settings = {
        defaults = {
          lazy = false;
          version = false;
        };
        install = {
          missing = false;
          colorscheme = [
            "tokyonight"
            "habamax"
          ];
        };
        performance.rtp.disabled_plugins = [
          "gzip"
          "tarPlugin"
          "tohtml"
          "tutor"
          "zipPlugin"
        ];
      };

      plugins =
        with pkgs.vimPlugins;
        [
          {
            pkg = LazyVim;
            import = "lazyvim.plugins";
          }
          { import = "lazyvim.plugins.extras.lang.nix"; }

          {
            __unkeyed-1 = "mason-org/mason.nvim";
            enabled = false;
          }
          {
            __unkeyed-1 = "mason-org/mason-lspconfig.nvim";
            enabled = false;
          }

          {
            pkg = catppuccin-nvim;
            name = "catppuccin";
          }
          {
            pkg = nvim-treesitter;
            opts.install_dir = "${treesitterDir}";
          }
          {
            pkg = nvim-lspconfig;
            opts.servers.nil_ls.settings.nil.nix.flake.autoArchive = false;
          }
          {
            pkg = tokyonight-nvim;
            opts = {
              transparent = true;
              styles = {
                sidebars = "transparent";
                floats = "transparent";
              };
              on_highlights.__raw = ''
                function(hl, c)
                  hl.StatusLine = { fg = c.fg_sidebar, bg = "NONE" }
                  hl.StatusLineNC = { fg = c.comment, bg = "NONE" }
                end
              '';
            };
          }
          {
            pkg = lualine-nvim;
            opts.__raw = ''
              function(_, opts)
                local theme = vim.deepcopy(require("lualine.themes.auto"))
                for _, mode in pairs(theme) do
                  if type(mode) == "table" then
                    for name, section in pairs(mode) do
                      if type(section) == "table" then
                        if name == "a" and section.bg then
                          section.fg = section.bg
                          section.gui = "bold"
                        end
                        section.bg = "NONE"
                      end
                    end
                  end
                end
                opts.options = opts.options or {}
                opts.options.theme = theme
                opts.options.section_separators = { left = "", right = "" }
                opts.options.component_separators = { left = "", right = "" }
              end
            '';
          }
        ]
        ++ map (pkg: { inherit pkg; }) [
          blink-cmp
          bufferline-nvim
          conform-nvim
          flash-nvim
          friendly-snippets
          gitsigns-nvim
          grug-far-nvim
          lazydev-nvim
          mini-ai
          mini-icons
          mini-pairs
          noice-nvim
          nui-nvim
          nvim-lint
          nvim-treesitter-textobjects
          nvim-ts-autotag
          persistence-nvim
          plenary-nvim
          snacks-nvim
          todo-comments-nvim
          trouble-nvim
          ts-comments-nvim
          which-key-nvim
        ];
    };
  };
}
