return {
  -- DAP (Debugging)
  {
    "mfussenegger/nvim-dap",
    dependencies = {
      "mfussenegger/nvim-dap-python",
      "rcarriga/nvim-dap-ui",
      "nvim-neotest/nvim-nio",
    },
    config = function()
      -- debugpy via uv tool install debugpy
      require("dap-python").setup(
        vim.fn.expand("~/.local/share/uv/tools/debugpy/bin/python")
      )

      require("dapui").setup()

      -- DAP UI automatisch öffnen/schließen
      local dap, dapui = require("dap"), require("dapui")
      dap.listeners.after.event_initialized["dapui_config"]  = function() dapui.open() end
      dap.listeners.before.event_terminated["dapui_config"]  = function() dapui.close() end
      dap.listeners.before.event_exited["dapui_config"]      = function() dapui.close() end

      -- uv-aware Launch-Config
      dap.configurations.python = {
        {
          type    = "python",
          request = "launch",
          name    = "uv run (current file)",
          program = "${file}",
          pythonPath = function()
            local venv = vim.fn.getcwd() .. "/.venv/bin/python"
            return vim.fn.executable(venv) == 1 and venv or "python"
          end,
        },
      }
    end,
    keys = {
      { "<leader>db", "<cmd>DapToggleBreakpoint<CR>", desc = "Breakpoint" },
      { "<leader>dc", "<cmd>DapContinue<CR>",         desc = "Continue" },
      { "<leader>ds", "<cmd>DapStepOver<CR>",         desc = "Step Over" },
      { "<leader>di", "<cmd>DapStepInto<CR>",         desc = "Step Into" },
      { "<leader>du", function() require("dapui").toggle() end, desc = "DAP UI" },
    },
  },

  -- Venv Switcher (uv-kompatibel)
  {
    "linux-cultist/venv-selector.nvim",
    branch = "main",
    dependencies = { "nvim-telescope/telescope.nvim" },
    ft = "python",
    config = true,
    keys = {
      { "<leader>pv", "<cmd>VenvSelect<CR>",       desc = "Venv auswählen" },
      { "<leader>pc", "<cmd>VenvSelectCached<CR>", desc = "Letztes Venv" },
    },
  },
}
