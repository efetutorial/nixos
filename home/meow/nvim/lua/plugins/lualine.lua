-- Transparent statusline: no section backgrounds; the mode keeps its colour as text.
return {
  {
    "nvim-lualine/lualine.nvim",
    opts = function(_, opts)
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
    end,
  },
}
