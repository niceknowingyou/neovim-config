-- Better syntax highlighting and indentation.
-- Using the "master" branch because "main" requires Neovim 0.12+.
-- When you upgrade Neovim, consider switching to "main".
return {
  "nvim-treesitter/nvim-treesitter",
  branch = "master",
  lazy = false,
  build = ":TSUpdate",
  main = "nvim-treesitter.configs",
  opts = {
    ensure_installed = {
      "lua", "vim", "vimdoc", "bash", "json", "yaml", "markdown", "markdown_inline",
      "javascript", "typescript", "tsx", "html", "css",
      "python",
    },
    highlight = { enable = true },
    indent = { enable = true },
  },
}
