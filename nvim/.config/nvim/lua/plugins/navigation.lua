return {
  {
    "nvim-telescope/telescope.nvim",
    dependencies = {
      "nvim-lua/plenary.nvim",
      { "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
    },
    keys = {
      { "<leader>ff", "<cmd>Telescope find_files<CR>",              desc = "Find Files" },
      { "<leader>fg", "<cmd>Telescope live_grep<CR>",               desc = "Live Grep" },
      { "<leader>fb", "<cmd>Telescope buffers<CR>",                 desc = "Buffers" },
      { "<leader>fs", "<cmd>Telescope lsp_document_symbols<CR>",    desc = "Symbols" },
      { "<leader>fd", "<cmd>Telescope diagnostics<CR>",             desc = "Diagnostics" },
    },
    config = function()
      require("telescope").setup({ extensions = { fzf = {} } })
      require("telescope").load_extension("fzf")
    end,
  },

  {
    "nvim-neo-tree/neo-tree.nvim",
    branch = "v3.x",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "nvim-tree/nvim-web-devicons",
      "MunifTanjim/nui.nvim",
    },
    keys = {
      { "<leader>e", "<cmd>Neotree toggle<CR>", desc = "Explorer" },
    },
  },

  {
    "folke/flash.nvim",
    keys = {
      { "s", function() require("flash").jump() end, mode = { "n", "x", "o" }, desc = "Flash Jump" },
    },
  },
}
