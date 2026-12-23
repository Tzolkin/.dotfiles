-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
-- Add any additional autocmds here

-- LazyVim only checktimes on FocusGained/TermLeave. In a focused terminal that
-- never blurs (Hyprland + agent editing the same file), that never fires, so
-- :w / autowrite can overwrite the on-disk version with a stale buffer.
vim.api.nvim_create_autocmd({ "FocusGained", "BufEnter", "CursorHold", "CursorHoldI", "TermClose", "TermLeave" }, {
  group = vim.api.nvim_create_augroup("pako_checktime", { clear = true }),
  callback = function()
    if vim.o.buftype ~= "" or vim.fn.getcmdwintype() ~= "" then
      return
    end
    vim.cmd("checktime")
  end,
})
