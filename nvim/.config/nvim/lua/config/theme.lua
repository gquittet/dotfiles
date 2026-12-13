local M = {}

function M.setDark()
  vim.api.nvim_set_option_value("background", "dark", {})
  vim.cmd("colorscheme ayu-mirage")
end

function M.setLight()
  vim.api.nvim_set_option_value("background", "light", {})
  vim.cmd("colorscheme ayu-light")
end

function M.apply()
  if vim.o.background == "dark" then
    M.setDark()
  else
    M.setLight()
  end
end

return M
