-- Treesitter: parses your code into a syntax tree (functions, variables,
-- strings...) instead of guessing with regex. Gives accurate highlighting,
-- smarter indentation and code folding.
--
-- Commands:  :TSInstall <lang>   add a language
--            :TSUpdate           update all parsers
--            :InspectTree        see the syntax tree of the current file (fun to look at!)

-- Languages to install. Add more names here any time.
local parsers = {
  -- your languages
  "c", "cpp", "python", "go", "gomod", "gosum", "rust", "systemverilog",
  "javascript", "typescript", "tsx", "html", "css",
  -- common file types you'll run into
  "lua", "vim", "vimdoc", "query", "bash", "json", "yaml", "toml",
  "markdown", "markdown_inline", "make", "cmake", "gitcommit", "diff",
}

return {
  "nvim-treesitter/nvim-treesitter",
  branch = "main",
  lazy = false,           -- this plugin doesn't support lazy-loading
  build = ":TSUpdate",    -- update parsers whenever the plugin updates
  config = function()
    -- Installs any missing parsers in the background (already-installed ones are skipped)
    require("nvim-treesitter").install(parsers)

    -- Plain Verilog (.v) files use the SystemVerilog parser (SV is a superset of Verilog)
    vim.treesitter.language.register("systemverilog", { "verilog" })

    -- Whenever a file is opened, turn on treesitter features if a parser exists for it
    vim.api.nvim_create_autocmd("FileType", {
      callback = function(args)
        if not pcall(vim.treesitter.start, args.buf) then return end  -- no parser: keep normal highlighting

        -- Folding by code structure. zc = close fold, zo = open, za = toggle,
        -- zR = open all, zM = close all. Files start fully unfolded.
        vim.wo[0][0].foldmethod = "expr"
        vim.wo[0][0].foldexpr = "v:lua.vim.treesitter.foldexpr()"

        -- Smarter auto-indent (marked experimental by the plugin)
        vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
      end,
    })
  end,
}
