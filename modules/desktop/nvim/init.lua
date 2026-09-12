require('plugins')
require('keymaps')
require('options')

-- Keep file-type icons available for nvim-tree and bufferline.  The plugin was
-- installed as an optional package, so Neovim otherwise never loaded it.
pcall(vim.cmd, 'packadd nvim-web-devicons')
local has_devicons, devicons = pcall(require, 'nvim-web-devicons')
if has_devicons then
  devicons.setup({ default = true })
end
-- configs
require('configs.treesitter')
require('configs.bufferline')
require('configs.nvimtree')
require('configs.staline')
require('configs.sumnekoconfig')
-- require('configs.feline')
-- require('configs.lualine')
require('configs.comment')
require('configs.lsp')
require('configs.indent')
require('configs.colorizer')
require('configs.cmp-conf')
-- require('configs.efm')
require('impatient')

-- require('duckytype').setup{}
-- require("luasnip.loaders.from_vscode").lazy_load()
-- require('configs.cmp')
