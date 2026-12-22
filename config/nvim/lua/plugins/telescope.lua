-- Telescope: a fuzzy finder. Type a few letters of anything (file name,
-- text in your project, open buffers...) and it narrows the list as you type.
-- Inside the picker: Ctrl-j/k or arrows to move, Enter to open,
-- Ctrl-v / Ctrl-x to open in a vertical / horizontal split, Esc to close.
return {
  "nvim-telescope/telescope.nvim",
  cmd = "Telescope",
  dependencies = {
    "nvim-lua/plenary.nvim",  -- helper library telescope needs
    -- fzf-native: a faster sorting algorithm written in C (compiled with make)
    { "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
  },
  -- keys: these shortcuts also tell lazy.nvim to load telescope on first use
  keys = {
    { "<leader>ff", "<cmd>Telescope find_files<CR>",  desc = "Find files" },
    { "<leader>fg", "<cmd>Telescope live_grep<CR>",   desc = "Grep text in project" },
    { "<leader>fw", "<cmd>Telescope grep_string<CR>", desc = "Grep word under cursor" },
    { "<leader>fb", "<cmd>Telescope buffers<CR>",     desc = "Open buffers" },
    { "<leader>fr", "<cmd>Telescope oldfiles<CR>",    desc = "Recent files" },
    { "<leader>fh", "<cmd>Telescope help_tags<CR>",   desc = "Search Neovim help" },
    { "<leader>fk", "<cmd>Telescope keymaps<CR>",     desc = "Search keymaps" },
    { "<leader>/",  "<cmd>Telescope current_buffer_fuzzy_find<CR>", desc = "Search in this file" },
  },
  config = function()
    local actions = require("telescope.actions")
    require("telescope").setup({
      defaults = {
        mappings = {
          i = {  -- insert mode inside the picker
            ["<C-j>"] = actions.move_selection_next,
            ["<C-k>"] = actions.move_selection_previous,
            ["<Esc>"] = actions.close,
          },
        },
      },
    })
    pcall(require("telescope").load_extension, "fzf")
  end,
}
