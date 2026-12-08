-- Fuzzy finder (like Ctrl+P / Ctrl+Shift+F in VS Code)
return {
  "nvim-telescope/telescope.nvim",
  dependencies = { "nvim-lua/plenary.nvim" },
  cmd = "Telescope",
  keys = {
    { "<leader>f", "<cmd>Telescope find_files<CR>", desc = "Find files" },
    { "<leader>/", "<cmd>Telescope live_grep<CR>", desc = "Search in project" },
    { "<leader>b", "<cmd>Telescope buffers<CR>", desc = "Open buffers" },
    { "<leader>s", "<cmd>Telescope lsp_document_symbols<CR>", desc = "Symbols in file" },
    { "<leader>h", "<cmd>Telescope help_tags<CR>", desc = "Help" },
  },
}
