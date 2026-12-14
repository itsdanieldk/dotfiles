return {
  "lewis6991/gitsigns.nvim",
  version = "*",
  event = { "BufReadPre", "BufNewFile" },
  opts = {
    on_attach = function(bufnr)
      local gitsigns = require("gitsigns")
      local function map(mode, lhs, rhs, desc)
        vim.keymap.set(mode, lhs, rhs, { buffer = bufnr, desc = desc })
      end
      local function nav(direction, key)
        return function()
          if vim.wo.diff then
            vim.cmd.normal({ key, bang = true }) -- keep native ]c/[c in diff mode
          else
            gitsigns.nav_hunk(direction)
          end
        end
      end
      local function lines()
        return { vim.fn.line("."), vim.fn.line("v") }
      end

      map("n", "]c", nav("next", "]c"), "Next hunk")
      map("n", "[c", nav("prev", "[c"), "Previous hunk")
      map("n", "<leader>hp", gitsigns.preview_hunk, "Preview hunk")
      map("n", "<leader>hs", gitsigns.stage_hunk, "Stage/unstage hunk")
      map("n", "<leader>hr", gitsigns.reset_hunk, "Reset hunk")
      map("x", "<leader>hs", function()
        gitsigns.stage_hunk(lines())
      end, "Stage lines")
      map("x", "<leader>hr", function()
        gitsigns.reset_hunk(lines())
      end, "Reset lines")
      map("n", "<leader>hb", function()
        gitsigns.blame_line({ full = true })
      end, "Blame line")
      map("n", "<leader>hB", gitsigns.toggle_current_line_blame, "Toggle inline blame")
      map({ "o", "x" }, "ih", gitsigns.select_hunk, "Inside hunk")
    end,
  },
}
