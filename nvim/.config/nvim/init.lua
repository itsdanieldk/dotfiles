vim.pack.add({ { src = 'https://github.com/catppuccin/nvim', name = 'catppuccin' } })
vim.cmd.colorscheme('catppuccin-frappe')

vim.opt.clipboard = 'unnamedplus'

-- Danish [ ] { } need right Option. remap, so æd reaches the default [d mapping.
for lhs, rhs in pairs({ ['æ'] = '[', ['ø'] = ']', ['Æ'] = '{', ['Ø'] = '}' }) do
  vim.keymap.set({ 'n', 'x', 'o' }, lhs, rhs, { remap = true })
end
