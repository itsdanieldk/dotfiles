local map = vim.keymap.set

-- ============================================================
-- Windows and buffers
-- ============================================================
-- Normal mode only: terminal mode keeps the shell's <C-h>/<C-k>/<C-l>.
map("n", "<C-h>", "<C-w>h", { desc = "Window left" })
map("n", "<C-j>", "<C-w>j", { desc = "Window down" })
map("n", "<C-k>", "<C-w>k", { desc = "Window up" })
map("n", "<C-l>", "<C-w>l", { desc = "Window right" })

-- <C-l>'s 0.13 default, displaced by window navigation.
map(
  "n",
  "<Esc>",
  "<Cmd>nohlsearch|diffupdate|call nvim_buf_clear_namespace(0, nvim_create_namespace('nvim.multicursor'), 0, -1)<CR>",
  { desc = "Clear search and multicursors" }
)

map("n", "H", "<Cmd>bprevious<CR>", { desc = "Previous buffer" })
map("n", "L", "<Cmd>bnext<CR>", { desc = "Next buffer" })
map("n", "<leader>bb", "<Cmd>edit #<CR>", { desc = "Alternate buffer" }) -- <C-^> is a dead key on Danish

-- ============================================================
-- Editing
-- ============================================================
map({ "n", "x" }, "<C-s>", "<Cmd>write<CR><Esc>", { desc = "Save" }) -- insert <C-s> stays signature help

map("n", "<M-j>", "<Cmd>execute 'move .+' . v:count1<CR>==", { desc = "Move down" })
map("n", "<M-k>", "<Cmd>execute 'move .-' . (v:count1 + 1)<CR>==", { desc = "Move up" })
map("x", "<M-j>", ":<C-u>execute \"'<,'>move '>+\" . v:count1<CR>gv=gv", { desc = "Move down", silent = true })
map("x", "<M-k>", ":<C-u>execute \"'<,'>move '<-\" . (v:count1 + 1)<CR>gv=gv", { desc = "Move up", silent = true })

map("x", "<", "<gv", { desc = "Indent left" })
map("x", ">", ">gv", { desc = "Indent right" })

-- ============================================================
-- Diagnostics and lists
-- ============================================================
local function diagnostic_jump(count, severity)
  return function()
    vim.diagnostic.jump({ count = count * vim.v.count1, severity = vim.diagnostic.severity[severity] })
  end
end
map("n", "]e", diagnostic_jump(1, "ERROR"), { desc = "Next error" })
map("n", "[e", diagnostic_jump(-1, "ERROR"), { desc = "Previous error" })
map("n", "]w", diagnostic_jump(1, "WARN"), { desc = "Next warning" })
map("n", "[w", diagnostic_jump(-1, "WARN"), { desc = "Previous warning" })

map("n", "<leader>xq", function()
  vim.cmd(vim.fn.getqflist({ winid = 0 }).winid ~= 0 and "cclose" or "copen")
end, { desc = "Toggle quickfix list" })
map("n", "<leader>xl", function()
  if vim.fn.getloclist(0, { winid = 0 }).winid ~= 0 then
    vim.cmd.lclose()
  else
    local ok, err = pcall(vim.cmd.lopen)
    if not ok then
      vim.notify(err --[[@as string]], vim.log.levels.WARN)
    end
  end
end, { desc = "Toggle location list" })

map("n", "<leader>cd", vim.diagnostic.open_float, { desc = "Line diagnostics" })
map("n", "<leader>cl", "<Cmd>checkhealth vim.lsp<CR>", { desc = "LSP info" })

-- ============================================================
-- Files and session
-- ============================================================
map("n", "<leader>fn", "<Cmd>enew<CR>", { desc = "New file" })
map("n", "<leader>qq", "<Cmd>qa<CR>", { desc = "Quit all" })
map("n", "<leader>l", "<Cmd>Lazy<CR>", { desc = "Lazy" })
