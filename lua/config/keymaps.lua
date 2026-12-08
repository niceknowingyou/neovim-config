local map = vim.keymap.set

-- General
map("n", "<Esc>", "<cmd>nohlsearch<CR>", { desc = "Clear search highlight" })
map("n", "<leader>w", "<cmd>w<CR>", { desc = "Save" })
map("n", "<leader>q", "<cmd>q<CR>", { desc = "Quit" })
map("t", "<Esc>", [[<C-\><C-n>]], { desc = "Exit terminal mode" })

-- Move between splits
map("n", "<C-h>", "<C-w>h", { desc = "Window left" })
map("n", "<C-j>", "<C-w>j", { desc = "Window down" })
map("n", "<C-k>", "<C-w>k", { desc = "Window up" })
map("n", "<C-l>", "<C-w>l", { desc = "Window right" })

-- Keep selection when indenting
map("v", "<", "<gv")
map("v", ">", ">gv")

-- File explorer (built-in netrw)
map("n", "<leader>e", "<cmd>Explore<CR>", { desc = "File explorer" })

-- Diagnostics
map("n", "<leader>d", vim.diagnostic.open_float, { desc = "Show diagnostic" })

-- LSP: Neovim 0.11 already gives you these by default:
--   K      hover            grn  rename        gra  code action
--   grr    references       gri  implementation
--   [d ]d  prev/next diagnostic   <C-s> (insert) signature help
-- Only adding the one that's missing:
map("n", "gd", vim.lsp.buf.definition, { desc = "Go to definition" })
