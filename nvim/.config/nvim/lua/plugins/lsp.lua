return {
  "mason-org/mason-lspconfig.nvim",
  dependencies = {
    { "mason-org/mason.nvim", opts = {} }, -- must be set up before mason-lspconfig
    "neovim/nvim-lspconfig",
  },
  opts = {
    ensure_installed = { "lua_ls", "elixirls" }, -- automatic_enable runs vim.lsp.enable on installed servers
  },
  config = function(_, opts)
    vim.lsp.config("lua_ls", {
      settings = {
        Lua = {
          -- Resolve require() like Neovim does; otherwise require("lazy") matches lua/config/lazy.lua.
          runtime = { version = "LuaJIT", path = { "lua/?.lua", "lua/?/init.lua" } },
          workspace = { library = { vim.env.VIMRUNTIME }, checkThirdParty = false },
        },
      },
    })

    vim.diagnostic.config({ virtual_text = true })

    vim.api.nvim_create_autocmd("LspAttach", {
      group = vim.api.nvim_create_augroup("lsp-attach", { clear = true }),
      callback = function(args)
        local map = function(mode, lhs, rhs, desc)
          vim.keymap.set(mode, lhs, rhs, { buffer = args.buf, desc = desc })
        end
        map("n", "gd", vim.lsp.buf.definition, "Go to definition")
        map({ "n", "x" }, "<leader>ca", vim.lsp.buf.code_action, "Code action")
      end,
    })

    require("mason-lspconfig").setup(opts)
  end,
}
