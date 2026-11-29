# VS Code / Cursor + Neovim sync

Shared IDE keybindings and settings that mirror the IdeaVim / Neovim leader maps in this repo. Editor Vim behavior lives in `lua/core/vscode.lua` (loaded when `vim.g.vscode` is set via [vscode-neovim](https://github.com/vscode-neovim/vscode-neovim)).

## One-time setup on a new machine

1. Clone or pull this config to `~/.config/nvim` (or symlink it there).
2. Install Neovim (`nvim` on `PATH`).
3. Install the extension in both apps:
   ```bash
   code --install-extension asvetliakov.vscode-neovim
   cursor --install-extension asvetliakov.vscode-neovim
   ```
4. Symlink keybindings:
   ```bash
   ~/.config/nvim/vscode/install-symlinks.sh
   ```
5. Merge [`settings.shared.json`](settings.shared.json) into:
   - `~/.config/Code/User/settings.json`
   - `~/.config/Cursor/User/settings.json`

   Copy only the keys from the shared file. **Do not** commit MSSQL passwords or other secrets into this repo.

## What syncs via GitHub

| Path | Purpose |
|------|---------|
| `lua/core/vscode.lua` | Leader maps → VS Code/Cursor actions |
| `vscode/keybindings.json` | Ctrl+j/k menus, Ctrl+p ParameterInfo, Alt+n/p tabs, passthroughs |
| `vscode/settings.shared.json` | Neovim path, affinity, relative numbers, scrolloff |

## Rider-style Ctrl+j / Ctrl+k

- **Quick Open / lists / suggest widget:** Ctrl+j down, Ctrl+k up
- **Editor (normal mode):** Ctrl+h/j/k/l navigate editor groups (Neovim)

VS Code ships many **Ctrl+K chord** shortcuts (comment, fold, zen mode, …). Those are unbound in `keybindings.json` so a single Ctrl+K works instead of showing “Waiting for next key of chord…”.

## Updating

Edit files in this repo, commit, push. On other machines: `git pull` then re-run `install-symlinks.sh` if needed. Settings keys only need re-merging when `settings.shared.json` changes.
