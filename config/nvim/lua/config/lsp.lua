-- Keymaps and diagnostic display for LSP. These only apply in buffers where a
-- language server is running (the LspAttach event).
--
-- Neovim already has these built in (no setup needed):
--   K       hover docs for the word under the cursor (press K again to jump into the popup)
--   grn     rename symbol everywhere        gra   code actions (quick fixes)
--   grr     find references                 gri   go to implementation
--   gO      list symbols in this file       Ctrl-s (insert mode) function signature help
--   [d ]d   previous / next problem         Ctrl-w d   show the problem under the cursor

vim.api.nvim_create_autocmd("LspAttach", {
  callback = function(args)
    local map = function(keys, fn, desc)
      vim.keymap.set("n", keys, fn, { buffer = args.buf, desc = desc })
    end
    local tb = require("telescope.builtin")

    map("gd", tb.lsp_definitions, "Go to definition")
    map("gD", vim.lsp.buf.declaration, "Go to declaration")
    map("gy", tb.lsp_type_definitions, "Go to type definition")
    map("<leader>rn", vim.lsp.buf.rename, "Rename symbol")
    map("<leader>ca", vim.lsp.buf.code_action, "Code action / quick fix")
    map("<leader>cd", vim.diagnostic.open_float, "Show problem under cursor")
    map("<leader>fs", tb.lsp_document_symbols, "Find symbols in this file")
    map("<leader>fS", tb.lsp_dynamic_workspace_symbols, "Find symbols in project")
    map("<leader>fd", tb.diagnostics, "Find problems (diagnostics)")

    -- Toggle inline type hints (e.g. inferred types in Rust/TS), if the server supports them
    local client = vim.lsp.get_client_by_id(args.data.client_id)
    if client and client:supports_method("textDocument/inlayHint") then
      map("<leader>ch", function()
        vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled({ bufnr = args.buf }), { bufnr = args.buf })
      end, "Toggle inlay hints")
    end
  end,
})

-- How errors/warnings ("diagnostics") are displayed
local nf = vim.g.have_nerd_font
vim.diagnostic.config({
  severity_sort = true,                 -- errors before warnings
  virtual_text = { spacing = 2, source = "if_many" },  -- message at end of the line
  float = { border = "rounded", source = true },
  underline = true,
  update_in_insert = false,             -- don't nag while you're still typing
  signs = {
    text = {
      [vim.diagnostic.severity.ERROR] = nf and "\u{f057} " or "E",
      [vim.diagnostic.severity.WARN]  = nf and "\u{f071} " or "W",
      [vim.diagnostic.severity.INFO]  = nf and "\u{f05a} " or "I",
      [vim.diagnostic.severity.HINT]  = nf and "󰌵 " or "H",
    },
  },
})
