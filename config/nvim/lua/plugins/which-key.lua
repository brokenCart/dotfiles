-- which-key: press Space and wait. A popup lists every shortcut that starts
-- with Space, using the "desc" text from keymaps. Great while learning.
return {
  "folke/which-key.nvim",
  event = "VeryLazy",  -- load just after startup so it doesn't slow launch
  opts = {
    icons = { mappings = vim.g.have_nerd_font },
    -- Group names shown in the popup for shortcut prefixes
    spec = {
      { "<leader>f", group = "Find" },
      { "<leader>c", group = "Code" },
      { "<leader>r", group = "Rename" },
      { "<leader>g", group = "Git" },
    },
  },
}
