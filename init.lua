-- Set leader keys before anything else
vim.g.mapleader = " "
vim.g.maplocalleader = " "

require("core.options")

-- Always load plugins; heavy ones are gated with cond = not_vscode
require("plugins")

if vim.g.vscode then
  -- Running inside VS Code / Cursor via vscode-neovim
  require("core.vscode")
else
  require("core.keymaps")
end
