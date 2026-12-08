-- A toggleable terminal at the bottom, like VS Code's integrated terminal.
-- The same terminal is reused, so running programs keep going while it's hidden.
local term = { buf = nil, win = nil }

local function open()
  vim.cmd("botright split")
  vim.api.nvim_win_set_height(0, math.floor(vim.o.lines * 0.3))
  term.win = vim.api.nvim_get_current_win()

  if term.buf and vim.api.nvim_buf_is_valid(term.buf) then
    vim.api.nvim_win_set_buf(term.win, term.buf)
  else
    vim.cmd.terminal()
    term.buf = vim.api.nvim_get_current_buf()
    vim.bo[term.buf].buflisted = false
  end
  vim.cmd.startinsert()
end

local function toggle()
  if term.win and vim.api.nvim_win_is_valid(term.win) then
    vim.api.nvim_win_hide(term.win)
    term.win = nil
  else
    open()
  end
end

-- Send a command to the terminal (opening it if needed)
local function run(cmd)
  if not (term.win and vim.api.nvim_win_is_valid(term.win)) then
    open()
  end
  vim.api.nvim_chan_send(vim.bo[term.buf].channel, cmd .. "\n")
end

-- Run the current file with the right program
local runners = {
  javascript = "node",
  typescript = "node", -- Node 22.6+ runs .ts directly
  python = "python3",
  sh = "bash",
  lua = "lua",
}

local function run_file()
  local prog = runners[vim.bo.filetype]
  if not prog then
    vim.notify("No runner for filetype: " .. vim.bo.filetype, vim.log.levels.WARN)
    return
  end
  vim.cmd("silent write")
  run(prog .. " " .. vim.fn.shellescape(vim.fn.expand("%:p")))
end

vim.keymap.set({ "n", "t" }, "<C-t>", toggle, { desc = "Toggle terminal" })
vim.keymap.set("n", "<leader>r", run_file, { desc = "Run current file" })
