-- Formatting on save. :ConformInfo shows which formatter applies to the current file.
return {
  "stevearc/conform.nvim",
  event = "BufWritePre",
  cmd = "ConformInfo",
  keys = {
    {
      "<leader>cf",
      function()
        require("conform").format({ async = true })
      end,
      desc = "Format file",
    },
  },
  opts = {
    formatters_by_ft = {
      lua = { "stylua" },
      python = { "ruff_organize_imports", "ruff_format" },
      javascript = { "prettierd" },
      typescript = { "prettierd" },
      javascriptreact = { "prettierd" },
      typescriptreact = { "prettierd" },
      html = { "prettierd" },
      css = { "prettierd" },
      json = { "prettierd" },
      yaml = { "prettierd" },
      markdown = { "prettierd" },
      c = { "clang-format" },
      cpp = { "clang-format" },
      go = { "goimports", "gofmt" },
      rust = { "rustfmt" },
    },
    -- Fall back to the language server's formatter when no tool is listed
    default_format_opts = { lsp_format = "fallback" },
    format_on_save = { timeout_ms = 1000 },
  },
}
