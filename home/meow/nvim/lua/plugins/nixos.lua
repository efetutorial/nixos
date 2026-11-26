-- Language servers that Nix provides (see home/meow/default.nix); Mason handles the rest.
return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        nil_ls = { mason = false },
        lua_ls = { mason = false },
      },
    },
  },
}
