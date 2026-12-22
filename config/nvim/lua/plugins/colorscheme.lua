-- gruvbox-material: warm retro colours (orange, yellow, aqua, green, red) with
-- softer contrast than the original gruvbox.
-- https://github.com/sainnhe/gruvbox-material   (:help gruvbox-material for every option)
--
-- It's configured with vim.g variables, set before the colorscheme loads.
return {
  "sainnhe/gruvbox-material",
  lazy = false,     -- load at startup, not on demand
  priority = 1000,  -- load before other plugins so they pick up its colours
  config = function()
    vim.g.gruvbox_material_background = "hard"        -- darkest variant: "hard", "medium", "soft"
    vim.g.gruvbox_material_foreground = "material"    -- colour set: "material", "mix" or "original" (most saturated)
    vim.g.gruvbox_material_enable_bold = 1
    vim.g.gruvbox_material_enable_italic = 1
    vim.g.gruvbox_material_diagnostic_virtual_text = "colored"  -- error/warning text in colour, not grey
    vim.g.gruvbox_material_better_performance = 1     -- caches highlights for faster startup
    -- Same background as sway, waybar and ghostty
    vim.g.gruvbox_material_colors_override = { bg0 = { "#0f0f0f", "233" } }

    vim.cmd.colorscheme("gruvbox-material")
  end,
}
