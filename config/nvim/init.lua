-- init.lua: Neovim reads this file first at startup.
-- It only loads the other modules, which live in lua/config/.

-- The "leader" key is a prefix for your own shortcuts. Space is easy to reach.
-- It must be set before any keymaps or plugins are loaded.
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- Set to true after installing a Nerd Font (and selecting it in your terminal).
-- Plugins check this to decide between fancy icons and plain ASCII.
vim.g.have_nerd_font = true

require("config.options")  -- loads lua/config/options.lua
require("config.keymaps")  -- loads lua/config/keymaps.lua
require("config.lazy")    -- loads lua/config/lazy.lua (plugins)
require("config.lsp")     -- loads lua/config/lsp.lua (LSP keymaps + diagnostics)
