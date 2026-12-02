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
