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
    {
      "<C-w><Space>",
      function()
        require("which-key").show({ keys = "<C-w>", loop = true })
      end,
      desc = "Window hydra",
    },
  },
  opts = {
    spec = {
      -- Names for the prefixes; without them the popup shows "+N keymaps".
      mode = { "n", "x" },
      {
        "<leader>b",
        group = "Buffers",
        expand = function() -- digits jump to an open buffer
          return require("which-key.extras").expand.buf()
        end,
      },
      { "<leader>c", group = "Code" },
      { "<leader>f", group = "Files" },
      { "<leader>g", group = "Git" },
      { "<leader>q", group = "Quit" },
      { "<leader>s", group = "Search" },
      { "<leader>u", group = "UI" },
      {
        "<leader>w",
        group = "Windows",
        proxy = "<C-w>",
        expand = function()
          return require("which-key.extras").expand.win()
        end,
      },
      { "<leader>x", group = "Lists" },
      { "gr", group = "LSP" },
      { "[", group = "Previous" },
      { "]", group = "Next" },
    },
    replace = {
      key = {
        function(key)
          return require("which-key.view").format(key) -- the default; this list replaces it, not extends it
        end,
        -- Show what is typed on Danish: langmap turns æ ø Æ Ø into [ ] { }.
        { "^%[$", "æ" },
        { "^%]$", "ø" },
        { "^{$", "Æ" },
        { "^}$", "Ø" },
      },
    },
  },
}
