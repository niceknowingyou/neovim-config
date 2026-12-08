return {
  "kepano/flexoki-neovim",
  name = "flexoki",
  lazy = false,
  priority = 1000, -- load before everything else
  config = function()
    vim.cmd.colorscheme("flexoki-dark")
  end,
}
