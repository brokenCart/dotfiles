-- Editing helpers.
return {
  { -- Auto-close brackets and quotes
    "windwp/nvim-autopairs",
    event = "InsertEnter",
    opts = {},
  },
  { -- Git change markers in the gutter + hunk actions
    "lewis6991/gitsigns.nvim",
    opts = {
      on_attach = function(buf)
        local gs = require("gitsigns")
        local map = function(l, r, d)
          vim.keymap.set("n", l, r, { buffer = buf, desc = d })
        end
        map("]h", function()
          gs.nav_hunk("next")
        end, "Next git hunk")
        map("[h", function()
          gs.nav_hunk("prev")
        end, "Prev git hunk")
        map("<leader>gp", gs.preview_hunk, "Preview hunk")
        map("<leader>gr", gs.reset_hunk, "Reset hunk")
        map("<leader>gb", gs.blame_line, "Blame line")
      end,
    },
  },
  -- Note: commenting is built into Neovim 0.10+: `gcc` toggles a line, `gc` + motion/visual.
}
