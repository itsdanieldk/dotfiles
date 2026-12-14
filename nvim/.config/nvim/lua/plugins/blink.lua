return {
  "saghen/blink.cmp",
  version = "1.*", -- release tag: downloads the prebuilt fuzzy matcher, no cargo
  lazy = false, -- plugin/blink-cmp.lua sets LSP capabilities; must run before servers start
  opts = {
    keymap = { preset = "default" }, -- <C-y> accepts, same as the native completion it replaces
    completion = { documentation = { auto_show = true } }, -- completeopt "popup" showed docs too
  },
}
