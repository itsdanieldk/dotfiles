return {
  "mason-org/mason-lspconfig.nvim",
  dependencies = {
    { -- must be set up before mason-lspconfig
      "mason-org/mason.nvim",
      opts = {},
      keys = { { "<leader>cm", "<Cmd>Mason<CR>", desc = "Mason" } },
    },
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

    vim.diagnostic.config({
      virtual_text = true,
      jump = { -- ]d ]e ]w show the full message, not just the truncated virtual text
        on_jump = function(diagnostic, bufnr)
          if diagnostic then
            vim.diagnostic.open_float({ bufnr = bufnr, scope = "cursor", focus = false })
          end
        end,
      },
    })

    vim.api.nvim_create_autocmd("LspAttach", {
      group = vim.api.nvim_create_augroup("lsp-attach", { clear = true }),
      callback = function(args)
        -- Native g/gr keys, but through Telescope for preview and filtering. gra, grn, K stay native.
        local function pick(lhs, picker, desc, opts)
          vim.keymap.set("n", lhs, function()
            require("telescope.builtin")[picker](opts)
          end, { buf = args.buf, desc = desc })
        end
        local reuse = { reuse_win = true }
        pick("gd", "lsp_definitions", "Go to definition", reuse)
        pick("grr", "lsp_references", "References")
        pick("gri", "lsp_implementations", "Implementations", reuse)
        pick("grt", "lsp_type_definitions", "Type definitions", reuse)
        pick("gO", "lsp_document_symbols", "Document symbols")
        vim.keymap.set("n", "gD", vim.lsp.buf.declaration, { buf = args.buf, desc = "Go to declaration" })
      end,
    })

    require("mason-lspconfig").setup(opts)
  end,
}
