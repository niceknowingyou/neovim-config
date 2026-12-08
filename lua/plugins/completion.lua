-- Autocomplete popup. <C-y> accepts, <C-n>/<C-p> move, <C-space> opens.
return {
  "saghen/blink.cmp",
  version = "1.*", -- downloads prebuilt binary
  opts = {
    keymap = { preset = "default" },
    completion = { documentation = { auto_show = true } },
    signature = { enabled = true },
  },
}
