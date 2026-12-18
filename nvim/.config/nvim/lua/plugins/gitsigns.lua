return {
  "lewis6991/gitsigns.nvim",
  version = "*",
  event = { "BufReadPre", "BufNewFile" },
  opts = {
    on_attach = function(bufnr)
      local gitsigns = require("gitsigns")
      local function map(mode, lhs, rhs, desc)
        vim.keymap.set(mode, lhs, rhs, { buf = bufnr, desc = desc })
      end
      local function lines()
        return { vim.fn.line("."), vim.fn.line("v") }
      end

      -- ]h/[h, not ]c/[c: those stay native for diff mode.
      map("n", "]h", function()
        gitsigns.nav_hunk("next")
      end, "Next hunk")
      map("n", "[h", function()
        gitsigns.nav_hunk("prev")
      end, "Previous hunk")
      map("n", "]H", function()
        gitsigns.nav_hunk("last")
      end, "Last hunk")
      map("n", "[H", function()
        gitsigns.nav_hunk("first")
      end, "First hunk")

      map("n", "<leader>gs", gitsigns.stage_hunk, "Stage/unstage hunk")
      map("n", "<leader>gr", gitsigns.reset_hunk, "Reset hunk")
      map("x", "<leader>gs", function()
        gitsigns.stage_hunk(lines())
      end, "Stage lines")
      map("x", "<leader>gr", function()
        gitsigns.reset_hunk(lines())
      end, "Reset lines")
      map("n", "<leader>gS", gitsigns.stage_buffer, "Stage buffer")
      map("n", "<leader>gR", gitsigns.reset_buffer, "Reset buffer")
      map("n", "<leader>gp", gitsigns.preview_hunk, "Preview hunk")
      map("n", "<leader>gb", function()
        gitsigns.blame_line({ full = true })
      end, "Blame line")
      map("n", "<leader>gd", gitsigns.diffthis, "Diff against index")
      map("n", "<leader>gD", function()
        gitsigns.diffthis("HEAD")
      end, "Diff against last commit")
      map("n", "<leader>gq", function()
        gitsigns.setqflist("all")
      end, "Hunks to quickfix")
      map({ "o", "x" }, "ih", gitsigns.select_hunk, "Inside hunk")
    end,
  },
}
