-- blink.cmp: the autocompletion popup. Suggestions come from the language
-- server (lsp), file paths (path), snippets, and words in open files (buffer).
--
-- Keys while the popup is open:
--   Tab / Shift-Tab   accept the suggestion / (in a snippet) jump between its fields
--   Ctrl-n / Ctrl-p   (or Up / Down) move through the list
--   Ctrl-Space        open the popup manually, or show docs for the selected item
--   Ctrl-e            close the popup
--   Ctrl-k            show / hide the function signature
return {
  "saghen/blink.cmp",
  version = "1.*",          -- stable releases come with a prebuilt fast matcher (no Rust needed)
  lazy = false,             -- load at startup so language servers learn about it before they start
  dependencies = { "rafamadriz/friendly-snippets" },  -- ready-made snippets for many languages
  ---@module 'blink.cmp'
  ---@type blink.cmp.Config
  opts = {
    keymap = { preset = "super-tab" },  -- other presets: "default" (Ctrl-y accepts), "enter"
    appearance = { nerd_font_variant = "mono" },  -- matches Hack Nerd Font Mono
    completion = {
      documentation = { auto_show = true, auto_show_delay_ms = 300 },  -- docs next to the menu
      menu = { border = "rounded" },
      list = { selection = { preselect = true, auto_insert = false } },
    },
    signature = { enabled = true, window = { border = "rounded" } },  -- parameter hints while typing
    sources = { default = { "lazydev", "lsp", "path", "snippets", "buffer" },
      providers = {
        -- Neovim API completion when editing your config (from the lazydev plugin)
        lazydev = { name = "LazyDev", module = "lazydev.integrations.blink", score_offset = 100 },
      },
    },
    fuzzy = { implementation = "prefer_rust_with_warning" },
  },
}
