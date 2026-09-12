local present, ibl = pcall(require, "ibl")

if not present then 
  return
end

ibl.setup {
  exclude = {
    filetypes = {
      "help",
      "terminal",
      "dashboard",
      "alpha",
      "packer",
      "TelescopePrompt",
      "TelescopeResults",
      "",
    },
    buftypes = { "terminal", "nofile" },
  },
}
