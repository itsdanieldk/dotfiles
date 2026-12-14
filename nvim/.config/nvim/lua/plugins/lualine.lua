return {
  "nvim-lualine/lualine.nvim",
  dependencies = { "nvim-tree/nvim-web-devicons" },
  opts = {
    sections = {
      lualine_b = {
        "branch",
        {
          "diff",
          source = function() -- live counts from gitsigns; lualine's own runs git diff on save
            local s = vim.b.gitsigns_status_dict
            return s and { added = s.added, modified = s.changed, removed = s.removed }
          end,
        },
        "diagnostics",
      },
    },
  },
}
