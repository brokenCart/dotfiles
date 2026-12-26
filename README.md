# dotfiles

A minimal, monochrome Sway setup for Fedora that keeps working alongside GNOME.

- **Sway**: no gaps, 1px borders, spiral tiling, touchpad gestures, floating dialogs
- **Waybar**: text and icons only; workspaces, clock, tray, power mode, battery
- **Fuzzel** launcher, **dunst** notifications, **swaylock** with a blurred wallpaper
- **Ghostty** terminal with a muted palette; **Cascadia Code** (CaskaydiaCove Nerd Font) everywhere
- Shares wallpaper, night light and power mode with GNOME, so changes in either show up in both

## Install

```sh
git clone https://github.com/brokenCart/dotfiles ~/dotfiles
~/dotfiles/install.sh
```

`install.sh` links everything into `~/.config`, `~/.local/bin` and `~`, moving any existing files to `~/.dotfiles-backup/` first.

Packages used:

- **Desktop:** `sway waybar fuzzel dunst swaylock swayidle ghostty grim slurp wl-clipboard cliphist wlsunset brightnessctl playerctl mate-polkit network-manager-applet blueman python3-i3ipc ImageMagick zenity libnotify tuned-ppd wireplumber fd-find`
- **Portals and keys:** `xdg-desktop-portal-gtk xdg-desktop-portal-wlr oo7-daemon oo7-portal gcr`
- **Theme:** `adw-gtk3-theme adwaita-sans-fonts`
- **Neovim:** `neovim git gcc make ripgrep fd-find tree-sitter-cli clang-tools-extra`, plus Node.js for some language servers. Plugins and most servers install themselves on first start. Go and Rust support need their own toolchains.
- **Viewers:** `mpv imv zathura zathura-pdf-mupdf` (default apps aren't set by `install.sh`)

Not packaged by Fedora: [CaskaydiaCove Nerd Font](https://github.com/ryanoasis/nerd-fonts/releases), and the [Capitaine cursors](https://github.com/keeferrourke/capitaine-cursors), which go in `~/.local/share/icons/capitaine-cursors`.

`config/mpv` uses VA-API video decoding, and `config/wireplumber` targets Intel SOF audio; adjust them for other hardware.

`config/sway/config` sets the laptop screen (`eDP-1`) to 125% scale, and the font, bar and cursor sizes are chosen to suit it. For another screen, change the `output` line; at 100%, multiply the Sway, GTK, Waybar, Ghostty, dunst and fuzzel sizes by 1.25.

## Keys

| Key | Action |
|---|---|
| `Super+Return` | Terminal |
| `Super+D` | Launcher |
| `Super+Shift+D` | Find a file or folder and open it |
| `Super+Shift+E` | Power menu (lock, suspend, log out, reboot, shut down, power mode) |
| `Super+Escape` | Lock |
| `Super+Shift+V` / `Super+Ctrl+V` | Clipboard history: copy / delete |
| `Super+Shift+W` | Pick a wallpaper |
| `Super+N` | Night light on/off |
| `Print` / `Shift+Print` / `Super+Print` | Screenshot area / screen / window |
| `Super+Shift+direction` | Swap with the neighbouring window, or move if there is none |
| `Super+Ctrl+direction` | Move the window |
| 3-finger swipe | Next / previous workspace |

## Scripts (`bin/`)

| Script | What it does |
|---|---|
| `wallpaper-sync` | Keeps Sway's wallpaper in step with GNOME's; builds the blurred lock-screen image |
| `nightlight` | Night light that shares GNOME's on/off switch and warmth |
| `power-auto` | Power Saver on battery, Balanced when plugged in |
| `powermenu` | Fuzzel power menu |
| `screenshot` | Screenshots saved to `~/Pictures/Screenshots` and copied to the clipboard |
| `osd` | Volume and brightness keys with an on-screen level |
| `clipboard` | Clipboard history picker |
| `find-file` | Fuzzel file search in the home folder |
| `battery-notify` | Warnings at 10% and 5% |
| `spiral` | Each new window takes half of the focused one |
| `swap-or-move` | Swaps a window with its neighbour, or moves it if there is none |
