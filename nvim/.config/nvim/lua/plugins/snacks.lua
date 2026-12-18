local cheatsheet = vim.fn.stdpath("config") .. "/cheatsheet.md"

-- A random row from the cheat sheet, as a dashboard line.
local function tip()
  local ok, lines = pcall(vim.fn.readfile, cheatsheet)
  if not ok then
    return nil
  end
  local rows, context = {}, nil
  for _, line in ipairs(lines) do
    local heading = line:match("^### (.+)")
    if heading then
      context = heading:match("^Inside (.+)") -- "/ Filter" means nothing without "in Neo-tree"
    end
    local key, action = line:match("^|%s*(.-)%s*|%s*(.-)%s*|$")
    if key and key:find("`") then
      action = action:gsub("`", "") .. (context and " (in " .. context .. ")" or "")
      table.insert(rows, { (key:gsub("`", "")), action })
    end
  end
  if #rows == 0 then
    return nil
  end
  local row = rows[math.random(#rows)]
  return {
    align = "center",
    padding = 1,
    text = { { "Tip  ", hl = "special" }, { row[1], hl = "key" }, { "  " .. row[2], hl = "desc" } },
  }
end

local function open_cheatsheet()
  require("snacks").win({
    file = cheatsheet,
    width = 0.7,
    height = 0.85,
    border = "rounded",
    title = " Keymaps ",
    ft = "markdown",
  })
end

local function copy_git_url()
  require("snacks").gitbrowse({
    open = function(url)
      vim.fn.setreg("+", url)
    end,
    notify = false,
  })
end

return {
  "folke/snacks.nvim",
  version = "*",
  priority = 1000,
  lazy = false,
  keys = {
    -- stylua: ignore start
    -- Not LazyVim's <C-/>: that is Ctrl+Shift+7 on Danish and never arrives.
    { "<C-'>", function() require("snacks").terminal() end, mode = { "n", "t" }, desc = "Terminal" },
    { "<leader>ft", function() require("snacks").terminal() end, desc = "Terminal" },
    { "<leader>h", open_cheatsheet, desc = "Keymap cheat sheet" },
    { "<leader>.", function() require("snacks").scratch() end, desc = "Scratch buffer" },
    { "<leader>S", function() require("snacks").scratch.select() end, desc = "Select scratch buffer" },
    { "<leader>n", function() require("snacks").notifier.show_history() end, desc = "Notification history" },
    { "<leader>un", function() require("snacks").notifier.hide() end, desc = "Dismiss notifications" },

    { "<leader>bd", function() require("snacks").bufdelete() end, desc = "Delete buffer" },
    { "<leader>bo", function() require("snacks").bufdelete.other() end, desc = "Delete other buffers" },
    { "<leader>cR", function() require("snacks").rename.rename_file() end, desc = "Rename file" },

    { "<leader>gg", function() require("snacks").lazygit() end, desc = "Lazygit" },
    { "<leader>gl", function() require("snacks").lazygit.log() end, desc = "Lazygit log" },
    { "<leader>gf", function() require("snacks").lazygit.log_file() end, desc = "File history" },
    { "<leader>gB", function() require("snacks").gitbrowse() end, mode = { "n", "x" }, desc = "Open in browser" },
    { "<leader>gY", copy_git_url, mode = { "n", "x" }, desc = "Copy git URL" },

    { "]]", function() require("snacks").words.jump(vim.v.count1) end, desc = "Next reference" },
    { "[[", function() require("snacks").words.jump(-vim.v.count1) end, desc = "Previous reference" },
    -- stylua: ignore end
  },
  init = function()
    vim.api.nvim_create_autocmd("User", {
      pattern = "VeryLazy",
      once = true,
      callback = function()
        local toggle = require("snacks").toggle
        toggle.option("wrap", { name = "Wrap" }):map("<leader>uw")
        toggle.option("spell", { name = "Spelling" }):map("<leader>us")
        toggle.line_number():map("<leader>ul")
        toggle.option("relativenumber", { name = "Relative number" }):map("<leader>uL")
        toggle.diagnostics():map("<leader>ud")
        toggle.inlay_hints():map("<leader>uh")
        toggle.treesitter():map("<leader>uT")
        toggle.zen():map("<leader>uz")
        toggle.zoom():map("<leader>uZ")
        toggle
          .new({
            id = "git_blame",
            name = "Inline git blame",
            get = function()
              return require("gitsigns.config").config.current_line_blame
            end,
            set = function(state)
              require("gitsigns").toggle_current_line_blame(state)
            end,
          })
          :map("<leader>ub")
        toggle
          .new({
            id = "autoformat",
            name = "Format on save",
            get = function()
              return vim.g.autoformat ~= false
            end,
            set = function(state)
              vim.g.autoformat = state
            end,
          })
          :map("<leader>uf")
        toggle
          .new({
            id = "autoformat_buffer",
            name = "Format on save (buffer)",
            get = function()
              return vim.b.autoformat ~= false
            end,
            set = function(state)
              vim.b.autoformat = state
            end,
          })
          :map("<leader>uF")
      end,
    })
  end,
  opts = {
    bigfile = { enabled = true },
    dashboard = {
      enabled = true,
      sections = {
        { section = "header" },
        { section = "keys", gap = 1, padding = 1 },
        tip,
        { section = "startup" },
      },
    },
    input = { enabled = true },
    notifier = { enabled = true },
    quickfile = { enabled = true },
    words = { enabled = true },
  },
}
