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
    { "<C-n>", "<cmd>Neotree toggle<CR>", desc = "Toggle Neo-tree" },
  },
}
