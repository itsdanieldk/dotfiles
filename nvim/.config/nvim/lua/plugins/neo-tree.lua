return {
  "nvim-neo-tree/neo-tree.nvim",
  branch = "v3.x",
  dependencies = {
    "nvim-lua/plenary.nvim",
    "MunifTanjim/nui.nvim",
    "nvim-tree/nvim-web-devicons",
  },
  lazy = false, -- neo-tree lazy-loads itself; loaded at startup so it can replace netrw
  keys = {
    { "<leader>e", "<Cmd>Neotree toggle<CR>", desc = "File tree" },
    { "<leader>E", "<Cmd>Neotree reveal<CR>", desc = "Reveal file in tree" },
  },
  opts = function()
    -- Renames and moves in the tree go through the LSP too, so imports update.
    local function on_move(data)
      require("snacks").rename.on_rename_file(data.source, data.destination)
    end
    local events = require("neo-tree.events")
    return {
      event_handlers = {
        { event = events.FILE_MOVED, handler = on_move },
        { event = events.FILE_RENAMED, handler = on_move },
      },
      window = {
        mappings = {
          ["<space>"] = "none", -- its nowait toggle_node swallowed <leader> inside the tree
          l = "open",
          h = "close_node",
          Y = {
            function(state)
              vim.fn.setreg("+", state.tree:get_node():get_id())
            end,
            desc = "Copy path",
          },
          O = {
            function(state)
              vim.ui.open(state.tree:get_node():get_id())
            end,
            desc = "Open with system app",
          },
        },
      },
    }
  end,
}
