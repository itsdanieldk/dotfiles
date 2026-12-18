return {
  "stevearc/conform.nvim",
  version = "*",
  event = "BufWritePre",
  cmd = "ConformInfo",
  keys = {
    {
      "<leader>cf",
      function()
        require("conform").format({ async = true })
      end,
      mode = { "n", "x" },
      desc = "Format",
    },
  },
  opts = {
    formatters_by_ft = {
      lua = { "stylua" },
      elixir = { "mix" },
      heex = { "mix" },
      eelixir = { "mix" }, -- Neovim's filetype for .eex and .leex
      javascript = { "prettier" },
      javascriptreact = { "prettier" },
      typescript = { "prettier" },
      typescriptreact = { "prettier" },
      html = { "prettier" },
      css = { "prettier" },
      json = { "prettier" },
      jsonc = { "prettier" }, -- tsconfig.json, .eslintrc, .babelrc
      yaml = { "prettier" },
    },
    formatters = {
      stylua = { require_cwd = true }, -- only under a stylua.toml: its default is tabs
      prettier = { require_cwd = true }, -- only in projects that configure prettier
    },
    format_on_save = function(bufnr)
      if vim.g.autoformat ~= false and vim.b[bufnr].autoformat ~= false then -- <leader>uf / uF
        return { timeout_ms = 1000 } -- mix takes ~0.2s; Phoenix's HEEx formatter plugin is slower
      end
    end,
    notify_no_formatters = false, -- require_cwd skips would warn once per filetype
  },
}
