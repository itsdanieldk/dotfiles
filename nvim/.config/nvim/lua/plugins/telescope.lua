local function pick(picker, opts)
  return function()
    require("telescope.builtin")[picker](opts)
  end
end

return {
  "nvim-telescope/telescope.nvim",
  version = "*",
  dependencies = {
    "nvim-lua/plenary.nvim",
    { "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
    "nvim-telescope/telescope-ui-select.nvim",
  },
  cmd = "Telescope",
  -- LazyVim's layout: <leader>f files, <leader>s search.
  keys = {
    { "<leader><space>", pick("find_files"), desc = "Find files" },
    { "<leader>,", pick("buffers", { sort_mru = true, sort_lastused = true }), desc = "Buffers" }, -- <CR> = alternate
    { "<leader>/", pick("live_grep"), desc = "Grep" },
    { "<leader>:", pick("command_history"), desc = "Command history" },

    { "<leader>ff", pick("find_files"), desc = "Files" },
    { "<leader>fg", pick("git_files"), desc = "Git files" },
    { "<leader>fr", pick("oldfiles"), desc = "Recent" },
    { "<leader>fR", pick("oldfiles", { only_cwd = true }), desc = "Recent (cwd)" },
    {
      "<leader>fb",
      pick("buffers", { sort_mru = true, sort_lastused = true, ignore_current_buffer = true }),
      desc = "Buffers",
    },
    { "<leader>fc", pick("find_files", { cwd = vim.fn.stdpath("config") }), desc = "Config files" },

    { "<leader>sg", pick("live_grep"), desc = "Grep" },
    { "<leader>sw", pick("grep_string", { word_match = "-w" }), desc = "Word" },
    { "<leader>sw", pick("grep_string"), mode = "x", desc = "Selection" },
    { "<leader>sb", pick("current_buffer_fuzzy_find"), desc = "Buffer lines" },
    { "<leader>sh", pick("help_tags"), desc = "Help" },
    { "<leader>sk", pick("keymaps"), desc = "Keymaps" },
    { "<leader>sC", pick("commands"), desc = "Commands" },
    { "<leader>sc", pick("command_history"), desc = "Command history" },
    { "<leader>sd", pick("diagnostics"), desc = "Diagnostics" },
    { "<leader>sD", pick("diagnostics", { bufnr = 0 }), desc = "Buffer diagnostics" },
    { "<leader>ss", pick("lsp_document_symbols"), desc = "Symbols" },
    { "<leader>sS", pick("lsp_dynamic_workspace_symbols"), desc = "Workspace symbols" },
    { "<leader>sm", pick("marks"), desc = "Marks" },
    { '<leader>s"', pick("registers"), desc = "Registers" },
    { "<leader>sj", pick("jumplist"), desc = "Jumplist" },
    { "<leader>sq", pick("quickfix"), desc = "Quickfix list" },
    { "<leader>sl", pick("loclist"), desc = "Location list" },
    { "<leader>sR", pick("resume"), desc = "Resume" },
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
