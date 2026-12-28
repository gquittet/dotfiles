return {
  {
    "gquittet/edgejs.nvim",
    ft = { "edge", "javascript", "typescript" },
    opts = {
      diagnostics = { enabled = true },
    },
    build = ":EdgeInstall",
  },
  {
    "nvim-mini/mini.icons",
    opts = {
      filetype = {
        edge = { glyph = "󰅩", hl = "MiniIconsPurple" },
      },
    },
  },
}
