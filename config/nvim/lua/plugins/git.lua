-- gitsigns: shows git changes in the left column (in git repos only).
--   green bar = added, blue/orange = changed, red arrow = deleted
--
--   ]h / [h          jump to next / previous changed chunk ("hunk")
--   Space g p        preview the change under the cursor (what it was before)
--   Space g r        undo (reset) the change under the cursor
--   Space g s        stage the change (git add just this chunk)
--   Space g b        who last changed this line (git blame)
--   Space g d        diff the whole file against the last commit
return {
  "lewis6991/gitsigns.nvim",
  event = { "BufReadPre", "BufNewFile" },
  opts = {
    on_attach = function(buf)
      local gs = require("gitsigns")
      local map = function(mode, keys, fn, desc)
        vim.keymap.set(mode, keys, fn, { buffer = buf, desc = desc })
      end
      map("n", "]h", function() gs.nav_hunk("next") end, "Next git change")
      map("n", "[h", function() gs.nav_hunk("prev") end, "Previous git change")
      map("n", "<leader>gp", gs.preview_hunk, "Preview change")
      map("n", "<leader>gr", gs.reset_hunk, "Reset (undo) change")
      map("n", "<leader>gs", gs.stage_hunk, "Stage change")
      map("n", "<leader>gb", gs.blame_line, "Blame line")
      map("n", "<leader>gd", gs.diffthis, "Diff file")
    end,
  },
}
