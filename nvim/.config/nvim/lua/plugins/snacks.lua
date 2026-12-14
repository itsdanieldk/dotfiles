return {
  "folke/snacks.nvim",
  version = "*",
  priority = 1000,
  lazy = false,
  keys = {
    {
      "<leader>z",
      function()
        require("snacks").zen()
      end,
      desc = "Zen mode",
    },
    {
      "<leader>Z",
      function()
        require("snacks").zen.zoom()
      end,
      desc = "Zoom window",
    },
    {
      "<leader>gB",
      function()
        require("snacks").gitbrowse()
      end,
      mode = { "n", "x" },
      desc = "Open in browser",
    },
    {
      "<leader>n",
      function()
        require("snacks").notifier.show_history()
      end,
      desc = "Notification history",
    },
    {
      "<leader>un",
      function()
        require("snacks").notifier.hide()
      end,
      desc = "Dismiss notifications",
    },
  },
  opts = {
    bigfile = { enabled = true },
    dashboard = { enabled = true },
    input = { enabled = true },
    notifier = { enabled = true },
    quickfile = { enabled = true },
  },
}
