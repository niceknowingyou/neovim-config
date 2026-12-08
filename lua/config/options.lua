local o = vim.opt

-- UI
o.number = true
o.relativenumber = true
o.signcolumn = "yes" -- avoid text jumping when diagnostics/git signs appear
o.cursorline = true
o.termguicolors = true
o.scrolloff = 8
o.wrap = false
o.splitright = true
o.splitbelow = true

-- Indentation (2 spaces; Python's ftplugin sets 4 automatically)
o.expandtab = true
o.shiftwidth = 2
o.tabstop = 2
o.smartindent = true

-- Search
o.ignorecase = true
o.smartcase = true

-- Behaviour
o.clipboard = "unnamedplus" -- share clipboard with the system
o.undofile = true -- persistent undo
o.updatetime = 250
o.mouse = "a"
o.confirm = true -- ask instead of failing on :q with unsaved changes

vim.diagnostic.config({
  virtual_text = true,
  severity_sort = true,
  float = { border = "rounded" },
})
