-- Format on save
local prettier = { "prettier" }

return {
  "stevearc/conform.nvim",
  event = "BufWritePre",
  opts = {
    formatters_by_ft = {
      javascript = prettier,
      typescript = prettier,
      javascriptreact = prettier,
      typescriptreact = prettier,
      html = prettier,
      css = prettier,
      json = prettier,
      markdown = prettier,
      python = { "ruff_organize_imports", "ruff_format" },
    },
    format_on_save = { timeout_ms = 1000, lsp_format = "fallback" },
  },
}
