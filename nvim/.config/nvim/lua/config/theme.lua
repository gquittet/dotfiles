local themes = {
  light = "ayu-light",
  dark = "ayu-mirage",
}

local M = {}

function M.setup()
  local applied = false
  local function apply()
    applied = true
    vim.cmd.colorscheme(themes[vim.o.background])
  end

  vim.api.nvim_create_autocmd("OptionSet", {
    pattern = "background",
    nested = true,
    callback = apply,
  })

  -- Let Neovim process OSC 11 before a colorscheme can override 'background'.
  vim.defer_fn(function()
    if not applied then
      apply()
    end
  end, 200)
end

return M
