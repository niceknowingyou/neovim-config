-- Popup showing available keybindings after pressing a prefix (e.g. <Space>)
return {
  "folke/which-key.nvim",
  event = "VeryLazy",
  opts = {
    delay = 300, -- ms before the popup appears
  },
}
