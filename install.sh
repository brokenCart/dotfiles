#!/usr/bin/env bash
# Link these dotfiles into place:
#   config/<name>  ->  ~/.config/<name>
#   bin/<script>   ->  ~/.local/bin/<script>
#   home/<file>    ->  ~/<file>
# Anything already there that isn't a link to this repo is moved to
# ~/.dotfiles-backup/<date>/ first. Safe to run again.
set -euo pipefail

repo=$(cd "$(dirname "$0")" && pwd)
backup="$HOME/.dotfiles-backup/$(date +%Y%m%d-%H%M%S)"

link() {  # link SOURCE TARGET
    local src=$1 dst=$2
    if [[ -L $dst && $(readlink -f "$dst") == "$(readlink -f "$src")" ]]; then
        return
    fi
    if [[ -e $dst || -L $dst ]]; then
        mkdir -p "$backup/$(dirname "${dst#"$HOME"/}")"
        mv "$dst" "$backup/${dst#"$HOME"/}"
        echo "backed up ${dst/#$HOME/\~}"
    fi
    mkdir -p "$(dirname "$dst")"
    ln -s "$src" "$dst"
    echo "linked    ${dst/#$HOME/\~}"
}

for d in "$repo"/config/*/; do
    d=${d%/}
    link "$d" "$HOME/.config/$(basename "$d")"
done
for f in "$repo"/bin/*; do
    link "$f" "$HOME/.local/bin/$(basename "$f")"
done
for f in "$repo"/home/.[!.]* "$repo"/home/*; do
    [[ -e $f ]] || continue
    link "$f" "$HOME/$(basename "$f")"
done

[[ -d $backup ]] && echo "Old files are in ${backup/#$HOME/\~}"
echo "Done. Reload sway with \$mod+Shift+C."
