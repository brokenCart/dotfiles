-- Editor settings. Type :help 'optionname' in Neovim to read about any of these.
-- vim.o sets plain options (true/false, numbers, strings). For list-like options
-- such as "listchars" you can use vim.opt, which has :append() / :remove() helpers.
local opt = vim.o

-- Line numbers
opt.number = true          -- show the current line's number
opt.relativenumber = true  -- show other lines' distance from the cursor (handy for 5j, 3k...)

-- Indentation: 4 spaces (plugins/LSP may adjust this per language later)
opt.tabstop = 4
opt.shiftwidth = 4
opt.expandtab = true       -- insert spaces instead of tab characters
opt.smartindent = true

-- Search
opt.ignorecase = true      -- /foo matches Foo...
opt.smartcase = true       -- ...unless you type a capital letter
opt.hlsearch = true
opt.incsearch = true       -- jump to matches while you type

-- Appearance
opt.termguicolors = true   -- full colour support
opt.signcolumn = "yes"     -- always reserve space for git/error signs (stops text jumping)
opt.cursorline = true      -- highlight the line the cursor is on
opt.scrolloff = 8          -- keep 8 lines visible above/below the cursor
opt.wrap = false

-- Behaviour
opt.mouse = "a"                  -- mouse works everywhere
opt.clipboard = "unnamedplus"    -- y/p use the system clipboard
opt.undofile = true              -- undo history survives closing the file
opt.swapfile = false
opt.splitright = true            -- new vertical splits open on the right
opt.splitbelow = true            -- new horizontal splits open below
opt.updatetime = 250             -- faster reaction (git signs, hover etc.)
opt.timeoutlen = 400             -- how long to wait for a multi-key shortcut

-- Folding (treesitter sets up the fold method; this keeps files unfolded when opened)
opt.foldlevel = 99
opt.foldlevelstart = 99

-- .v files are ambiguous (Verilog, the V language, Coq...). Always treat them as Verilog.
vim.filetype.add({ extension = { v = "verilog" } })

-- Providers let old plugins written in Python/Node/Perl/Ruby run inside Neovim.
-- None of these plugins need them (LSP and formatters don't), so turn them off:
-- faster startup and no :checkhealth warnings. Set any back to 1 if a plugin asks for it.
vim.g.loaded_python3_provider = 0
vim.g.loaded_node_provider = 0
vim.g.loaded_perl_provider = 0
vim.g.loaded_ruby_provider = 0
