vim.o.expandtab = true
vim.o.tabstop = 2
vim.o.softtabstop = 2
vim.o.shiftwidth = 2

vim.o.number = true
vim.o.relativenumber = true
vim.o.signcolumn = "yes" -- otherwise diagnostics shift the text
vim.o.cursorline = true
vim.o.scrolloff = 8
vim.o.showmode = false -- lualine shows it
vim.o.splitright = true
vim.o.splitbelow = true
vim.o.list = true
vim.o.listchars = "tab:» ,trail:·,nbsp:␣"

-- Danish [ ] { } @ need right Option. Since 0.13 langmap also triggers mappings (øø reaches ]]).
vim.o.langmap = "æ[,ø],Æ{,Ø},å@"

vim.o.ignorecase = true
vim.o.smartcase = true

vim.o.undofile = true
vim.o.updatetime = 250
vim.o.confirm = true
vim.schedule(function()
  vim.o.clipboard = "unnamedplus" -- deferred: the clipboard provider check slows startup
end)

vim.api.nvim_create_autocmd("TextYankPost", {
  group = vim.api.nvim_create_augroup("highlight-yank", { clear = true }),
  callback = function()
    vim.hl.hl_op()
  end,
})
