-- lualine: the bar at the bottom. Shows mode, git branch, changes, problems,
-- file name, file type and cursor position.
return {
  "nvim-lualine/lualine.nvim",
  event = "VeryLazy",
  init = function() vim.opt.showmode = false end,  -- lualine already shows -- INSERT --
  opts = {
    options = {
      theme = "gruvbox-material",  -- lualine theme that ships with the colorscheme
      globalstatus = true,  -- one statusline for all splits
      icons_enabled = vim.g.have_nerd_font,
      section_separators = "", component_separators = "│",
    },
    sections = {
      lualine_c = { { "filename", path = 1 } },  -- show path relative to the project
      lualine_x = { "lsp_status", "filetype" },    -- which language server is running
    },
  },
}
