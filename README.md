# dotfiles

| Folder     | Linked to            | What                                                              |
|------------|----------------------|-------------------------------------------------------------------|
| `nvim/`    | `~/.config/nvim`     | Neovim: lazy.nvim, LSP via Mason, telescope, treesitter, tokyonight |
| `ghostty/` | `~/.config/ghostty`  | Ghostty: UbuntuMono Nerd Font 16, TokyoNight Night theme          |

## Install

```bash
git clone https://github.com/brokenCart/dotfiles ~/dotfiles
~/dotfiles/install.sh
```

Existing configs are moved aside to `*.bak.<timestamp>`, not deleted.
Then start `nvim` once: it installs plugins and language servers on its own.
