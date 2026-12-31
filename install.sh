#!/usr/bin/env bash
set -euo pipefail
root="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)"
config="${XDG_CONFIG_HOME:-$HOME/.config}/nvim"
for tool in git curl tar tree-sitter nvim rg; do
  command -v "$tool" >/dev/null || { echo "Missing $tool" >&2; exit 1; }
done
mkdir -p "$(dirname "$config")"
if [[ ! "$config" -ef "$root/nvim" ]]; then
  if [[ -e "$config" || -L "$config" ]]; then
    backup="$config.bak.$(date +%Y%m%d-%H%M%S).$$"
    mv -- "$config" "$backup"
    echo "Backup: $backup"
  fi
  ln -s "$root/nvim" "$config"
fi
nvim --headless '+Lazy! restore' +qa
nvim --headless '+InstallParsers' +qa
nvim --headless "+luafile $root/tests/smoke.lua"
