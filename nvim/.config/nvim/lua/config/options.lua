-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

-- Hide the current document symbols location from Trouble in lualine
vim.g.trouble_lualine = false
-- Disable showing keys in lualine
vim.o.showcmd = false
-- Disable Snacks animations
vim.g.snacks_animate = false
-- Disable clipboard synchronization
vim.opt.clipboard = ""
