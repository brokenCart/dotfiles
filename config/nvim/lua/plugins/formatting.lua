-- conform.nvim: formats your code automatically when you save.
--
--   Space c f        format now (also works on a visual selection)
--   :FormatToggle    turn format-on-save off/on (e.g. for someone else's messy repo)
--   :ConformInfo     see which formatter is used for the current file
--
-- Projects can customise style with the formatter's own config file, e.g.
-- .clang-format, pyproject.toml [tool.ruff], .prettierrc, rustfmt.toml.

-- Formatters Mason should install (the others come with your dev tools)
local mason_tools = { "prettierd", "stylua", "goimports" }

return {
  {
    "stevearc/conform.nvim",
    event = "BufWritePre",
    cmd = { "ConformInfo" },  -- not FormatToggle: init creates it, and lazy.nvim would delete it on load
    keys = {
      { "<leader>cf", function() require("conform").format({ async = true }) end,
        mode = { "n", "v" }, desc = "Format file/selection" },
    },
    opts = {
      formatters_by_ft = {
        c          = { "clang-format" },
        cpp        = { "clang-format" },
        python     = { "ruff_organize_imports", "ruff_format" },  -- sort imports, then format
        go         = { "goimports", "gofmt" },
        rust       = { "rustfmt" },
        verilog    = { "verible" },
        systemverilog = { "verible" },
        lua        = { "stylua" },
        javascript = { "prettierd" }, typescript = { "prettierd" },
        javascriptreact = { "prettierd" }, typescriptreact = { "prettierd" },
        html = { "prettierd" }, css = { "prettierd" }, json = { "prettierd" },
        yaml = { "prettierd" }, markdown = { "prettierd" },
      },
      -- Format on save, unless turned off with :FormatToggle.
      -- If no formatter is set for a language, ask the language server instead.
      format_on_save = function()
        if vim.g.disable_autoformat then return end
        return { timeout_ms = 3000, lsp_format = "fallback" }  -- prettierd needs ~2s on its very first run
      end,
    },
    init = function()
      vim.api.nvim_create_user_command("FormatToggle", function()
        vim.g.disable_autoformat = not vim.g.disable_autoformat
        vim.notify("Format on save: " .. (vim.g.disable_autoformat and "OFF" or "ON"))
      end, { desc = "Toggle format on save" })
    end,
  },

  -- Installs the Mason formatters listed above (once; they're kept up to date by :Mason)
  {
    "WhoIsSethDaniel/mason-tool-installer.nvim",
    dependencies = { "mason-org/mason.nvim" },
    event = "VeryLazy",
    opts = { ensure_installed = mason_tools },
  },
}
