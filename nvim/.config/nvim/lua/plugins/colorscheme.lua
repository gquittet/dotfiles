return {
  {
    "https://github.com/Shatur/neovim-ayu",
    config = function()
      require("ayu").setup({
        mirage = true,
      })
    end,
  },
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = require("config.theme").apply,
    },
  },
}
