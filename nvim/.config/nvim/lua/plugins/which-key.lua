return {
  "folke/which-key.nvim",
  version = "*",
  event = "VeryLazy",
  keys = {
    {
      "<leader>?",
      function()
        require("which-key").show({ global = false })
      end,
      desc = "Buffer keymaps",
    },
  },
  opts = {
    spec = {
      -- Names for the <leader> prefixes; without them the popup shows "+N keymaps".
      mode = { "n", "x" },
      { "<leader>c", group = "Code" },
      { "<leader>f", group = "Find" },
      { "<leader>g", group = "Git" },
      { "<leader>h", group = "Hunks" },
      { "<leader>u", group = "UI" },
    },
  },
}
