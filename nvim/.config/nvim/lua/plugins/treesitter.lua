return {
  "nvim-treesitter/nvim-treesitter",
  lazy = false, -- the main branch does not support lazy-loading
  build = ":TSUpdate",
  config = function()
    -- stylua: ignore
    require("nvim-treesitter").install({
      -- Elixir
      "elixir", "heex", "eex", "erlang",
      -- Web
      "javascript", "typescript", "tsx", "html", "css", "json",
      -- Shell & config
      "bash", "yaml", "toml", "dockerfile", "gitignore", "lua",
    })

    -- Highlighting and indentation are no longer enabled by setup(): start them per buffer.
    vim.api.nvim_create_autocmd("FileType", {
      group = vim.api.nvim_create_augroup("treesitter-start", { clear = true }),
      callback = function(args)
        if not pcall(vim.treesitter.start, args.buf) then
          return -- no parser for this filetype
        end
        local lang = vim.treesitter.language.get_lang(vim.bo[args.buf].filetype)
        if lang and vim.treesitter.query.get(lang, "indents") then
          vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
        end
      end,
    })
  end,
}
