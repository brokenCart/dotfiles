-- Editor options. See `:help option-list`, or `:help 'number'` for any single one.
local opt = vim.opt

opt.number = true -- line numbers
opt.relativenumber = true -- relative numbers make jumps like 5j / 12k easy
opt.mouse = "a" -- mouse works in all modes
opt.clipboard = "unnamedplus" -- yank/paste uses the system clipboard (needs xclip/wl-clipboard)
opt.undofile = true -- undo history survives closing the file
opt.ignorecase = true -- case-insensitive search...
opt.smartcase = true -- ...unless you type a capital letter
opt.signcolumn = "yes" -- always show the gutter, so text doesn't jump
opt.updatetime = 250 -- faster CursorHold (diagnostic popups, git signs)
opt.timeoutlen = 400 -- how long to wait for a mapped key sequence
opt.splitright = true -- :vsplit opens to the right
opt.splitbelow = true -- :split opens below
opt.list = true -- show tabs and trailing spaces
opt.listchars = { tab = "» ", trail = "·", nbsp = "␣" }
opt.inccommand = "split" -- live preview of :s/foo/bar
opt.cursorline = true
opt.scrolloff = 8 -- keep 8 lines visible above/below cursor
opt.termguicolors = true
opt.wrap = false
opt.confirm = true -- ask to save instead of failing on :q with changes

-- Indentation defaults (4 spaces). Per-language overrides live in autocmds.lua.
opt.expandtab = true
opt.shiftwidth = 4
opt.tabstop = 4
opt.smartindent = true
