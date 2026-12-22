-- LSP (Language Server Protocol): a "language server" is a separate program that
-- understands one language deeply. Neovim talks to it to get go-to-definition,
-- hover docs, error checking, rename, etc.
--
-- The pieces:
--   mason.nvim            downloads language servers for you      (:Mason to browse)
--   nvim-lspconfig        ready-made settings for each server
--   mason-lspconfig.nvim  installs the servers listed below and turns them on
--
-- Useful commands:  :Mason          install/update/remove servers (press g? for help)
--                   :checkhealth vim.lsp   see which servers are attached and why not

-- Servers to install. Names are nvim-lspconfig names (see :help lspconfig-all).
local servers = {
  "clangd",        -- C / C++
  "basedpyright",  -- Python: types, completion, go-to-definition
  "ruff",          -- Python: fast linting + formatting
  "ts_ls",         -- JavaScript / TypeScript
  "html", "cssls", "jsonls",
  "verible",       -- Verilog / SystemVerilog
  "lua_ls",        -- Lua (for editing this config)
}
-- These need their language's toolchain installed first; they're added automatically once it is.
if vim.fn.executable("go") == 1 then table.insert(servers, "gopls") end
-- Rust: use rustup's rust-analyzer (installed with `rustup component add rust-analyzer`),
-- which always matches your Rust version, instead of a separate copy from Mason.
if vim.fn.executable("rust-analyzer") == 1 then vim.lsp.enable("rust_analyzer") end

return {
  {
    "mason-org/mason-lspconfig.nvim",
    dependencies = {
      { "mason-org/mason.nvim", opts = {} },
      "neovim/nvim-lspconfig",
    },
    event = { "BufReadPre", "BufNewFile" },  -- load when you open a file
    cmd = { "Mason", "MasonInstall", "MasonUpdate", "MasonUninstall", "MasonLog" },
    opts = {
      ensure_installed = servers,  -- auto-install anything missing
      -- Every installed server gets switched on, except these
      -- (stylua is installed as a formatter, not as a language server)
      automatic_enable = { exclude = { "stylua" } },
    },
    config = function(_, opts)
      -- Per-server tweaks go here, before the servers start.
      -- Ruff and basedpyright both offer hover docs; let basedpyright do it.
      vim.lsp.config("ruff", {
        on_attach = function(client) client.server_capabilities.hoverProvider = false end,
      })
      -- basedpyright's default mode is very strict; "standard" catches real type errors without nagging
      vim.lsp.config("basedpyright", {
        settings = { basedpyright = { analysis = { typeCheckingMode = "standard" } } },
      })
      vim.lsp.config("clangd", {
        cmd = { "clangd", "--background-index", "--clang-tidy", "--header-insertion=never" },
      })

      require("mason-lspconfig").setup(opts)
    end,
  },

  -- lazydev: teaches lua_ls about Neovim's API, so `vim.` gets completion
  -- and no "undefined global vim" warnings in your config files.
  {
    "folke/lazydev.nvim",
    ft = "lua",
    opts = { library = { { path = "${3rd}/luv/library", words = { "vim%.uv" } } } },
  },
}
