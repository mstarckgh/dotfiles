return {
  {
    "williamboman/mason.nvim",
    build = ":MasonUpdate",
    config = true,
  },
  {
    "williamboman/mason-lspconfig.nvim",
    dependencies = { "williamboman/mason.nvim" },
    opts = {
      ensure_installed = { "pyright", "clangd", "rust_analyzer" },
      automatic_installation = true,
    },
  },

  -- nvim-lspconfig nur noch für handler-Registrierung nötig
  {
    "neovim/nvim-lspconfig",
    dependencies = { "hrsh7th/cmp-nvim-lsp", "williamboman/mason-lspconfig.nvim" },
    config = function()
      local capabilities = require("cmp_nvim_lsp").default_capabilities()

      -- Keybinds beim LSP-Attach
      vim.api.nvim_create_autocmd("LspAttach", {
        callback = function(ev)
          local opts = { buffer = ev.buf }
          vim.keymap.set("n", "gd",         vim.lsp.buf.definition,   opts)
          vim.keymap.set("n", "gr",         vim.lsp.buf.references,   opts)
          vim.keymap.set("n", "K",          vim.lsp.buf.hover,        opts)
          vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename,       opts)
          vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action,  opts)
          vim.keymap.set("n", "<leader>f",  vim.lsp.buf.format,       opts)
          vim.keymap.set("n", "[d",         vim.diagnostic.goto_prev, opts)
          vim.keymap.set("n", "]d",         vim.diagnostic.goto_next, opts)
        end,
      })

      -- Neue native API: vim.lsp.config statt require("lspconfig").X.setup()
      vim.lsp.config("pyright", {
        capabilities = capabilities,
        before_init = function(_, config)
          local venv = vim.fn.getcwd() .. "/.venv/bin/python"
          if vim.fn.executable(venv) == 1 then
            config.settings = config.settings or {}
            config.settings.python = { pythonPath = venv }
          end
        end,
      })

      vim.lsp.config("clangd", {
        capabilities = capabilities,
      })

      -- rust_analyzer wird von rustaceanvim verwaltet – hier weglassen

      -- Alle konfigurierten Server aktivieren
      vim.lsp.enable({ "pyright", "clangd" })
    end,
  },

  -- Completion (unverändert)
  {
    "hrsh7th/nvim-cmp",
    dependencies = {
      "hrsh7th/cmp-nvim-lsp",
      "hrsh7th/cmp-buffer",
      "hrsh7th/cmp-path",
      "L3MON4D3/LuaSnip",
      "saadparwaiz1/cmp_luasnip",
      "rafamadriz/friendly-snippets",
    },
    config = function()
      local cmp = require("cmp")
      require("luasnip.loaders.from_vscode").lazy_load()
      cmp.setup({
        snippet = {
          expand = function(args) require("luasnip").lsp_expand(args.body) end,
        },
        mapping = cmp.mapping.preset.insert({
          ["<Tab>"]     = cmp.mapping.select_next_item(),
          ["<S-Tab>"]   = cmp.mapping.select_prev_item(),
          ["<CR>"]      = cmp.mapping.confirm({ select = true }),
          ["<C-Space>"] = cmp.mapping.complete(),
          ["<C-e>"]     = cmp.mapping.abort(),
        }),
        sources = cmp.config.sources({
          { name = "nvim_lsp" },
          { name = "luasnip" },
          { name = "path" },
          { name = "buffer" },
        }),
      })
    end,
  },
}
