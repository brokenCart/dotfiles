-- lazy.nvim: the plugin manager. It downloads, updates and loads plugins.
-- This first block installs lazy.nvim itself the first time you start Neovim.
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  vim.fn.system({
    "git", "clone", "--filter=blob:none", "--branch=stable",
    "https://github.com/folke/lazy.nvim.git", lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

-- Load every file in lua/plugins/. Each file returns a list of plugin specs.
-- To add a plugin later, just create a new file in lua/plugins/.
require("lazy").setup({
  spec = { { import = "plugins" } },
  install = { colorscheme = { "gruvbox-material" } },  -- theme used while installing
  checker = { enabled = true, notify = false },  -- check for updates quietly
  change_detection = { notify = false },         -- reload when you edit config, quietly
  rocks = { enabled = false },                   -- no plugin here needs luarocks (Lua package manager)
})
