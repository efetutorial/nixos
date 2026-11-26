-- No editor background: kitty's own (translucent) background shows through.
return {
  {
    "folke/tokyonight.nvim",
    opts = {
      transparent = true,
      styles = {
        sidebars = "transparent",
        floats = "transparent",
      },
      on_highlights = function(hl, c)
        hl.StatusLine = { fg = c.fg_sidebar, bg = "NONE" }
        hl.StatusLineNC = { fg = c.comment, bg = "NONE" }
      end,
    },
  },
}
