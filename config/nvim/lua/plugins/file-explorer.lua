-- nvim-tree: a file explorer sidebar.
-- Space e toggles it. Inside the tree: Enter opens, a = new file/folder
-- (end the name with / for a folder), d = delete, r = rename, x/c/p = cut/copy/paste,
-- H = toggle hidden files, g? = show all shortcuts.
local icons = vim.g.have_nerd_font

return {
  "nvim-tree/nvim-tree.lua",
  dependencies = { { "nvim-tree/nvim-web-devicons", enabled = icons } },
  keys = {
    { "<leader>e", "<cmd>NvimTreeToggle<CR>",   desc = "Toggle file explorer" },
    { "<leader>E", "<cmd>NvimTreeFindFile<CR>", desc = "Show current file in explorer" },
  },
  opts = {
    view = { width = 32 },
    filters = { dotfiles = false },
    renderer = {
      group_empty = true,  -- show a/b/c as one line when folders only contain one folder
      icons = {
        show = { file = icons, folder = icons, git = icons, folder_arrow = true },
        glyphs = icons and {} or {
          folder = { arrow_closed = "+", arrow_open = "-" },
        },
      },
    },
  },
}
