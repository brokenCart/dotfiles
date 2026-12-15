# dotfiles

| Folder     | Linked to            | What                                                              |
|------------|----------------------|-------------------------------------------------------------------|
| `nvim/`    | `~/.config/nvim`     | Neovim: lazy.nvim, LSP via Mason, telescope, treesitter, tokyonight |
| `ghostty/` | `~/.config/ghostty`  | Ghostty: UbuntuMono Nerd Font 16, TokyoNight Night theme          |
| `sway/`    | `~/.config/sway`     | Sway (Wayland tiling WM): Ghostty, wofi, waybar, TokyoNight borders, idle lock |
| `waybar/`  | `~/.config/waybar`   | Waybar: workspaces, volume, network, cpu, memory, battery, clock   |

## Install

```bash
git clone https://github.com/brokenCart/dotfiles ~/dotfiles
~/dotfiles/install.sh
```

Existing configs are moved aside to `*.bak.<timestamp>`, not deleted.
Then start `nvim` once: it installs plugins and language servers on its own.

Sway needs: `sudo apt install sway swaybg swayidle swaylock waybar wofi`.
Pick **Sway** from the gear menu on the login screen.
