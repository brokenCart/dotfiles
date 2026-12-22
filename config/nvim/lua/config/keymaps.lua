-- Custom shortcuts. Format: vim.keymap.set(mode, keys, action, options)
-- Modes: "n" = normal, "i" = insert, "v" = visual. <leader> = Space.
local map = vim.keymap.set

-- Clear search highlighting with Esc
map("n", "<Esc>", "<cmd>nohlsearch<CR>")

-- Save / quit
map("n", "<leader>w", "<cmd>w<CR>", { desc = "Save file" })
map("n", "<leader>q", "<cmd>q<CR>", { desc = "Quit window" })

-- Move between split windows with Ctrl + h/j/k/l
map("n", "<C-h>", "<C-w>h", { desc = "Window left" })
map("n", "<C-j>", "<C-w>j", { desc = "Window down" })
map("n", "<C-k>", "<C-w>k", { desc = "Window up" })
map("n", "<C-l>", "<C-w>l", { desc = "Window right" })

-- In visual mode, move selected lines up/down with J/K
map("v", "J", ":m '>+1<CR>gv=gv", { desc = "Move selection down" })
map("v", "K", ":m '<-2<CR>gv=gv", { desc = "Move selection up" })

-- Keep the selection after indenting with < or >
map("v", "<", "<gv")
map("v", ">", ">gv")

-- Keep the cursor centred when jumping half-pages or through search results
map("n", "<C-d>", "<C-d>zz")
map("n", "<C-u>", "<C-u>zz")
map("n", "n", "nzzzv")
map("n", "N", "Nzzzv")

-- Briefly highlight text you just yanked (copied)
vim.api.nvim_create_autocmd("TextYankPost", {
  callback = function() vim.hl.hl_op() end,
})
