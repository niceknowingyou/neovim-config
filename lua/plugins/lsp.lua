-- Language servers: Mason installs them, mason-lspconfig enables them
-- via Neovim 0.11's built-in vim.lsp.enable().
return {
  "mason-org/mason-lspconfig.nvim",
  dependencies = {
    { "mason-org/mason.nvim", opts = {} },
    "neovim/nvim-lspconfig", -- default settings for each server
  },
  opts = {
    ensure_installed = {
      "ts_ls", -- TypeScript / JavaScript
      "eslint",
      "html",
      "cssls",
      "pyright", -- Python types
      "ruff", -- Python lint + format
      "lua_ls", -- for editing this config
    },
  },
  config = function(_, opts)
    -- Make lua_ls aware of the `vim` global
    vim.lsp.config("lua_ls", {
      settings = { Lua = { diagnostics = { globals = { "vim" } } } },
    })
    require("mason-lspconfig").setup(opts)

    -- Install formatters that aren't language servers
    local registry = require("mason-registry")
    registry.refresh(function()
      for _, name in ipairs({ "prettier" }) do
        local pkg = registry.get_package(name)
        if not pkg:is_installed() then
          pkg:install()
        end
      end
    end)
  end,
}
