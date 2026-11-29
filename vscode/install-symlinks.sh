#!/usr/bin/env bash
# Symlink shared keybindings into VS Code and Cursor User dirs.
# Safe settings must be merged manually (see README.md) — they are not symlinked
# so machine-local secrets (MSSQL, etc.) stay intact.

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SRC="${ROOT}/vscode/keybindings.json"

if [[ ! -f "$SRC" ]]; then
  echo "error: missing $SRC" >&2
  exit 1
fi

link_keybindings() {
  local dest_dir="$1"
  local label="$2"
  local dest="${dest_dir}/keybindings.json"

  mkdir -p "$dest_dir"

  if [[ -L "$dest" ]]; then
    local current
    current="$(readlink -f "$dest" 2>/dev/null || readlink "$dest")"
    if [[ "$current" == "$(readlink -f "$SRC")" ]]; then
      echo "ok: $label already linked -> $SRC"
      return
    fi
    rm -f "$dest"
  elif [[ -f "$dest" ]]; then
    local backup="${dest}.bak.$(date +%Y%m%d%H%M%S)"
    mv "$dest" "$backup"
    echo "backed up existing $label keybindings -> $backup"
  fi

  ln -s "$SRC" "$dest"
  echo "linked $label keybindings -> $SRC"
}

link_keybindings "${HOME}/.config/Code/User" "VS Code"
link_keybindings "${HOME}/.config/Cursor/User" "Cursor"

echo
echo "Next: merge vscode/settings.shared.json into each app's settings.json"
echo "      (do not overwrite MSSQL or other local-only keys)."
echo "      Install extension: asvetliakov.vscode-neovim"
