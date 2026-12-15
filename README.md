# dotfiles

| Folder     | Linked to            | What                                                              |
|------------|----------------------|-------------------------------------------------------------------|
| `nvim/`    | `~/.config/nvim`     | Neovim: lazy.nvim, LSP via Mason, telescope, treesitter, tokyonight |
| `ghostty/` | `~/.config/ghostty`  | Ghostty: UbuntuMono Nerd Font 16, TokyoNight Night theme          |
| `sway/`    | `~/.config/sway`     | Sway (Wayland tiling WM): Ghostty, wofi, waybar, TokyoNight borders, lock on sleep, spiral auto-tiling |
| `waybar/`  | `~/.config/waybar`   | Waybar: workspaces, battery, clock, tray (WiFi and Bluetooth) |
| `mako/`    | `~/.config/mako`     | Mako: notifications in Sway, TokyoNight                           |

## Install

```bash
git clone https://github.com/brokenCart/dotfiles ~/dotfiles
~/dotfiles/install.sh
```

Existing configs are moved aside to `*.bak.<timestamp>`, not deleted.
Then start `nvim` once: it installs plugins and language servers on its own.

Sway needs:

```bash
sudo apt install sway swaybg swayidle swaylock waybar wofi blueman \
  grim slurp wl-clipboard brightnessctl \
  mako-notifier mate-polkit xdg-desktop-portal-wlr \
  libnotify-bin network-manager-applet nm-connection-editor
```

Pick **Sway** from the gear menu on the login screen.

### Wallpaper

The wallpaper isn't in this repo. Sway loads [wallhaven-7p17ve](https://wallhaven.cc/w/7p17ve) from
`~/Pictures/Wallpapers/wallhaven-7p17ve.jpg`, so save it there on a new machine. Without it, you get a plain
TokyoNight background. To use another image, change the `output * bg` line in `sway/config`.

### Sway debug log (optional)

Adds a **Sway (debug log)** choice to the login screen. It logs to `~/.local/state/sway/sway.log`.

```bash
sudo install -m 755 ~/dotfiles/sway/sway-debug /usr/local/bin/sway-debug
sudo install -m 644 ~/dotfiles/sway/sway-debug.desktop /usr/share/wayland-sessions/sway-debug.desktop
```

### Claude Desktop on Sway

Claude Desktop needs two launch flags here:

- `--disable-features=WaylandFractionalScaleV1`: fixes blurry text at 125% scale
- `--password-store=gnome-libsecret`: lets it find GNOME Keyring

This makes a user launcher with both. Quit Claude and reopen it from wofi afterwards.

```bash
mkdir -p ~/.local/share/applications
sed 's/^Exec=claude-desktop /&--password-store=gnome-libsecret --disable-features=WaylandFractionalScaleV1 /' \
  /usr/share/applications/com.anthropic.Claude.desktop > ~/.local/share/applications/com.anthropic.Claude.desktop
```

To undo it, delete that file. If Claude is sharp without the first flag after an update, drop the flag.
