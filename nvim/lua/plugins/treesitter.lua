-- Treesitter: accurate syntax highlighting and indentation via real parsers.
return {
  "nvim-treesitter/nvim-treesitter",
  branch = "master",
  lazy = false,
  build = ":TSUpdate",
  config = function()
    require("nvim-treesitter.configs").setup({
      ensure_installed = {
        "c",
        "cpp",
        "python",
        "javascript",
        "typescript",
        "tsx",
        "html",
        "css",
        "lua",
        "go",
        "rust",
        "json",
        "yaml",
        "toml",
        "bash",
        "markdown",
        "markdown_inline",
        "vim",
        "vimdoc",
        "query",
      },
      auto_install = true, -- install missing parsers when you open a new filetype
      highlight = { enable = true },
      indent = { enable = true },
    })
  end,
}
