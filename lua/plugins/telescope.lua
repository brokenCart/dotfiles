-- Fuzzy finder: files, text, buffers, help, and LSP results.
return {
  "nvim-telescope/telescope.nvim",
  dependencies = {
    "nvim-lua/plenary.nvim",
    { "nvim-telescope/telescope-fzf-native.nvim", build = "make" }, -- faster sorting
  },
  config = function()
    require("telescope").setup({})
    pcall(require("telescope").load_extension, "fzf")

    local b = require("telescope.builtin")
    local map = vim.keymap.set
    map("n", "<leader>ff", b.find_files, { desc = "Find files" })
    map("n", "<leader>fg", b.live_grep, { desc = "Grep in project (needs ripgrep)" })
    map("n", "<leader>fw", b.grep_string, { desc = "Grep word under cursor" })
    map("n", "<leader>fb", b.buffers, { desc = "Open buffers" })
    map("n", "<leader>fr", b.oldfiles, { desc = "Recent files" })
    map("n", "<leader>fh", b.help_tags, { desc = "Search :help" })
    map("n", "<leader>fk", b.keymaps, { desc = "Search keymaps" })
    map("n", "<leader>fd", b.diagnostics, { desc = "Diagnostics list" })
    map("n", "<leader>/", b.current_buffer_fuzzy_find, { desc = "Search in this file" })
    map("n", "<leader>fc", function()
      b.find_files({ cwd = vim.fn.stdpath("config") })
    end, { desc = "Find in Neovim config" })
  end,
}
