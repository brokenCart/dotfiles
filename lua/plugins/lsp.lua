-- Language servers: go-to-definition, errors, rename, hover docs, etc.
-- Mason (:Mason) installs servers into ~/.local/share/nvim/mason.

-- Servers to install. gopls and rust-analyzer only once their toolchains exist.
local servers = { "clangd", "basedpyright", "ts_ls", "html", "cssls", "lua_ls" }
if vim.fn.executable("go") == 1 then
  table.insert(servers, "gopls")
end
if vim.fn.executable("cargo") == 1 then
  table.insert(servers, "rust_analyzer")
end

-- Formatters (used by conform.nvim in format.lua)
local tools = { "stylua", "ruff", "prettierd", "clang-format" }
if vim.fn.executable("go") == 1 then
  table.insert(tools, "goimports")
end

return {
  {
    "neovim/nvim-lspconfig", -- provides default settings for each server
    dependencies = {
      { "mason-org/mason.nvim", opts = {} },
      "mason-org/mason-lspconfig.nvim", -- auto-enables installed servers
      "WhoIsSethDaniel/mason-tool-installer.nvim", -- installs the lists above
      "saghen/blink.cmp",
    },
    config = function()
      -- Tell every server what the completion engine supports
      vim.lsp.config("*", { capabilities = require("blink.cmp").get_lsp_capabilities() })

      -- Per-server settings go here
      vim.lsp.config("lua_ls", {
        settings = { Lua = { diagnostics = { globals = { "vim" } } } },
      })

      -- stylua is a formatter (conform runs it); don't also start it as a server
      require("mason-lspconfig").setup({ automatic_enable = { exclude = { "stylua" } } })
      require("mason-tool-installer").setup({
        ensure_installed = vim.list_extend(vim.deepcopy(servers), tools),
      })

      vim.diagnostic.config({
        virtual_text = true, -- show errors inline at end of line
        severity_sort = true,
        float = { border = "rounded" },
      })

      -- Keymaps that only exist in buffers with a language server attached.
      -- Neovim 0.11 already provides: K (hover), grn (rename), gra (code action),
      -- grr (references), gri (implementation), gO (symbols), [d / ]d (diagnostics),
      -- and <C-s> in insert mode (signature help).
      vim.api.nvim_create_autocmd("LspAttach", {
        callback = function(ev)
          local b = require("telescope.builtin")
          local map = function(l, r, d)
            vim.keymap.set("n", l, r, { buffer = ev.buf, desc = d })
          end
          map("gd", b.lsp_definitions, "Go to definition")
          map("gD", vim.lsp.buf.declaration, "Go to declaration")
          map("gr", b.lsp_references, "References")
          map("<leader>cr", vim.lsp.buf.rename, "Rename symbol")
          map("<leader>ca", vim.lsp.buf.code_action, "Code action")
          map("<leader>cs", b.lsp_document_symbols, "Symbols in file")
          map("<leader>cS", b.lsp_dynamic_workspace_symbols, "Symbols in project")
        end,
      })
    end,
  },
}
