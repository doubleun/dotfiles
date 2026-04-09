-- noirbuddy
return {
  -- set default settings
  {
    "LazyVim/LazyVim",
    opts = {
      -- colorscheme = "everforest",
      -- colorscheme = "rose-pine-moon", -- default colorscheme
      colorscheme = "catppuccin-nvim", -- default colorscheme
      -- colorscheme = "gruvbox-material",
    },
  },
  { "sainnhe/gruvbox-material" },
  { "nyoom-engineering/oxocarbon.nvim" },
  {
    "rose-pine/neovim",
    name = "rose-pine",
    config = function()
      require("rose-pine").setup({
        variants = {
          -- "main", "moon", "dawn"
          "moon",
        },
        styles = {
          bold = true,
          italic = true,
          transparency = true,
        },
      })
    end,
  },
  {
    "sainnhe/everforest",
    config = function()
      vim.g.everforest_background = "hard" -- soft, medium, hard
      vim.g.everforest_enable_italic = true
      vim.g.everforest_background = "hard"
      vim.g.everforest_float_style = "dim"
      vim.g.everforest_transparent_background = 2
    end,
  },
  -- catppucin
  { "catppuccin/nvim", name = "catppuccin", priority = 1000, opts = { transparent_background = true } },
}
