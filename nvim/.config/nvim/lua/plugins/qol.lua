return {
  { "folke/which-key.nvim",   event = "VeryLazy", config = true },
  { "lewis6991/gitsigns.nvim", config = true },
  { "numToStr/Comment.nvim",  config = true },
  { "windwp/nvim-autopairs",  event = "InsertEnter", config = true },

  {
    "nvim-lualine/lualine.nvim",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    opts = {
      theme = "auto",
      sections = {
        lualine_c = { { "filename", path = 1 } },  -- relativer Pfad
        lualine_x = { "filetype", "encoding" },
      },
    },
  },

  {
    "lukas-reineke/indent-blankline.nvim",
    main = "ibl",
    config = true,
  },

  -- Farb-Theme (optional, gut mit SwayFX)
  {
    "catppuccin/nvim",
    name = "catppuccin",
    priority = 1000,
    config = function()
      vim.cmd.colorscheme("catppuccin-mocha")
    end,
  },
}
