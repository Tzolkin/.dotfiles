-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

vim.opt.clipboard:append("unnamedplus")
-- Clipboard: Neovim detects wl-copy/wl-paste (Wayland) automatically

vim.opt.mouse = ""

vim.opt.spell = true
vim.opt.spelllang = { "en_us" }
-- Undercurl
vim.cmd([[let &t_Cs = "\e[4:3m"]])
vim.cmd([[let &t_Ce = "\e[4:0m"]])

vim.opt.fileformat = "unix"

-- Pick up external edits (Cursor/agents, git, formatters) without waiting for
-- terminal focus events. Unmodified buffers reload; modified ones warn.
vim.opt.autoread = true
