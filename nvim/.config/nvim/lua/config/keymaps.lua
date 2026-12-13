-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

-- Source: https://github.com/LazyVim/LazyVim/discussions/5076
-- vim.keymap.set("n", "<leader>y", function()
-- vim.fn.setreg(vim.v.register, vim.fn.expand("%") .. ":" .. vim.fn.line("."))
-- end, { desc = "Copy filename+line to clipboard" })

vim.keymap.set("n", "<leader>y", function()
  vim.fn.setreg(vim.v.register, vim.fn.expand("%") .. ":" .. vim.fn.line("."))
end, { desc = "Copy filename+line to clipboard" })

vim.keymap.set("n", "<leader>Y", function()
  vim.fn.setreg(vim.v.register, vim.fn.expand("%"))
end, { desc = "Copy filename" })

-- Toggle colorscheme
Snacks.toggle({
  name = "Dark Colorscheme",
  get = function()
    return vim.o.background == "dark"
  end,
  set = function(state)
    local theme = require("config.theme")
    if state then
      theme.setDark()
    else
      theme.setLight()
    end
  end,
}):map("<leader>ub")
