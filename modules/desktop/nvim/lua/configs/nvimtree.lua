local present, nvim_tree = pcall(require, "nvim-tree")

if not present then
  return
end

nvim_tree.setup {
  view = {
    width = 30,
    side = "left",
  },
  disable_netrw = true,
  hijack_netrw = false,
  hijack_cursor = true,
  sync_root_with_cwd = true,
  hijack_directories = {
    auto_open = true,
  },
  renderer = {
    root_folder_label = false,
    icons = {
      show = {
        file = true,
        folder = true,
        folder_arrow = true,
        git = true,
      },
    },
    indent_markers = {
      enable = true,
      icons = {
        corner = "└ ",
        edge = "│ ",
        none = "  ",
      },
    },
  },
}

-- vim.g.indent_markers = 1
-- nvim_tree_indent_markers = 1
