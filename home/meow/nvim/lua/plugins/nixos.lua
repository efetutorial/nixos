-- Language servers that Nix provides (see home/meow/default.nix); Mason handles the rest.
return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        nil_ls = {
          mason = false,
          settings = {
            ["nil"] = { nix = { flake = { autoArchive = false } } },
          },
        },
        lua_ls = { mason = false },
      },
    },
  },
}
