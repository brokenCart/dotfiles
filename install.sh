#!/usr/bin/env bash
# Link the configs in this repo into ~/.config.
# Anything already there (that isn't our link) is moved aside to <name>.bak.<timestamp>.
set -euo pipefail
repo="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
mkdir -p "$HOME/.config"

for name in nvim ghostty fish sway waybar mako; do
  target="$HOME/.config/$name"
  if [ -L "$target" ] && [ "$(readlink "$target")" = "$repo/$name" ]; then
    echo "ok       $target"
    continue
  fi
  if [ -e "$target" ] || [ -L "$target" ]; then
    backup="$target.bak.$(date +%Y%m%d%H%M%S)"
    mv "$target" "$backup"
    echo "backup   $target -> $backup"
  fi
  ln -s "$repo/$name" "$target"
  echo "linked   $target -> $repo/$name"
done
