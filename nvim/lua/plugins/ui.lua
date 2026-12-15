-- Look and feel.
return {
  { -- Colorscheme. Try others with :colorscheme rose-pine-moon / -dawn
    "rose-pine/neovim",
    name = "rose-pine",
    priority = 1000,
    config = function()
      -- No background of its own, so the terminal's transparency shows through. Popups stay solid.
      require("rose-pine").setup({
        styles = { transparency = true },
        highlight_groups = {
          NormalFloat = { bg = "surface" },
          FloatBorder = { bg = "surface" },
          FloatTitle = { bg = "surface" },
          Pmenu = { bg = "surface" },
        },
      })
      vim.cmd.colorscheme("rose-pine-main")
    end,
  },
  { -- Status line at the bottom
    "nvim-lualine/lualine.nvim",
    dependencies = { "nvim-tree/nvim-web-devicons" }, -- file-type icons (needs a Nerd Font)
    opts = function()
      local icons = vim.g.have_nerd_font
      return {
        options = {
          theme = "rose-pine",
          icons_enabled = icons,
          section_separators = icons and nil or "",
          component_separators = icons and nil or "|",
        },
      }
    end,
  },
  { -- Pops up available keys after you press <Space> (or any prefix) and pause
    "folke/which-key.nvim",
    event = "VeryLazy",
    opts = {
      icons = { mappings = vim.g.have_nerd_font },
      spec = {
        { "<leader>f", group = "Find" },
        { "<leader>c", group = "Code" },
        { "<leader>g", group = "Git" },
      },
    },
  },
}
