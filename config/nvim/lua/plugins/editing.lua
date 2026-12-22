-- Small editing helpers.
return {
  -- Auto-close brackets and quotes: type ( and you get (), cursor in the middle.
  {
    "windwp/nvim-autopairs",
    event = "InsertEnter",
    opts = { check_ts = true },  -- uses treesitter to avoid pairing inside strings/comments
  },

  -- Highlights TODO / FIXME / NOTE / HACK in comments. Space f t lists them all.
  {
    "folke/todo-comments.nvim",
    event = { "BufReadPost", "BufNewFile" },
    dependencies = { "nvim-lua/plenary.nvim" },
    opts = { signs = vim.g.have_nerd_font },
    keys = { { "<leader>ft", "<cmd>TodoTelescope<CR>", desc = "Find TODOs" } },
  },
}
