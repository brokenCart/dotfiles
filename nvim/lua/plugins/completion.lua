-- Autocomplete popup. <C-y> or <Tab> accepts, <C-n>/<C-p> or arrows move, <C-e> closes.
return {
  "saghen/blink.cmp",
  version = "1.*", -- uses a prebuilt binary; no Rust toolchain needed
  opts = {
    keymap = { preset = "default", ["<Tab>"] = { "accept", "fallback" } },
    appearance = { nerd_font_variant = "mono" },
    completion = { documentation = { auto_show = true, auto_show_delay_ms = 300 } },
    signature = { enabled = true },
    sources = { default = { "lsp", "path", "snippets", "buffer" } },
  },
}
