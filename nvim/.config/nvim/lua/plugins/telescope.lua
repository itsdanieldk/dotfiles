return {
  "nvim-telescope/telescope.nvim",
  version = "*",
  dependencies = {
    "nvim-lua/plenary.nvim",
    { "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
    "nvim-telescope/telescope-ui-select.nvim",
  },
  cmd = "Telescope",
  keys = {
    { "<leader>ff", "<cmd>Telescope find_files<CR>", desc = "Find files" },
    { "<leader>fg", "<cmd>Telescope live_grep<CR>", desc = "Live grep" },
    { "<leader>fb", "<cmd>Telescope buffers<CR>", desc = "Buffers" },
    { "<leader>fh", "<cmd>Telescope help_tags<CR>", desc = "Help tags" },
  },
  init = function()
    -- Telescope is lazy-loaded, so load it on the first vim.ui.select (e.g. code actions);
    -- its config then hands vim.ui.select to ui-select. Restore the original first, so a
    -- failed load falls back to it instead of recursing.
    local select = vim.ui.select
    ---@diagnostic disable-next-line: duplicate-set-field (replacing it is the point)
    vim.ui.select = function(...)
      vim.ui.select = select
      require("lazy").load({ plugins = { "telescope.nvim" } })
      return vim.ui.select(...)
    end
  end,
  config = function()
    local telescope = require("telescope")
    -- Follow symlinks and include dotfiles, but never descend into .git.
    local rg_extra = { "--follow", "--hidden", "--glob", "!**/.git/*" }

    telescope.setup({
      defaults = {
        -- live_grep / grep_string
        vimgrep_arguments = vim.list_extend({
          "rg",
          "--color=never",
          "--no-heading",
          "--with-filename",
          "--line-number",
          "--column",
          "--smart-case",
        }, rg_extra),
      },
      pickers = {
        find_files = {
          find_command = vim.list_extend({ "rg", "--files", "--color", "never" }, rg_extra),
        },
      },
      extensions = {
        ["ui-select"] = { require("telescope.themes").get_dropdown() },
      },
    })
    telescope.load_extension("fzf")
    telescope.load_extension("ui-select")
  end,
}
