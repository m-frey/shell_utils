local M = {}

M.general = {
  n = {
    ["<C-h>"] = { "<cmd> TmuxNavigateLeft<CR>", "window left" },
    ["<C-l>"] = { "<cmd> TmuxNavigateRight<CR>", "window right" },
    ["<C-j>"] = { "<cmd> TmuxNavigateDown<CR>", "window down" },
    ["<C-k>"] = { "<cmd> TmuxNavigateUp<CR>", "window up" },
  }
}

M.dap = {
  plugin = true,
  n = {
    ["<leader>db"] = {"<cmd> DapToggleBreakpoint <CR>"},
    ["<leader>dc"] = { "<cmd> DapContinue <CR>", "continue" },
    ["<leader>dn"] = { "<cmd> DapStepOver <CR>", "step over" },
    ["<leader>di"] = { "<cmd> DapStepInto <CR>", "step into" },
    ["<leader>do"] = { "<cmd> DapStepOut <CR>", "step out" },
    ["<leader>dr"] = { "<cmd> DapRestart <CR>", "restart" },
    ["<leader>dq"] = { "<cmd> DapTerminate <CR>", "terminate" },
    ["<leader>du"] = {
      function() require("dapui").toggle() end,
      "toggle dap ui",
    },
    ["<leader>de"] = {
      function() require("dapui").eval() end,
      "evaluate expression",
    },
  },
}

M.dap_python = {
  plugin = true,
  n = {
    ["<leader>dpr"] = {
      function()
        require('dap-python').test_method()
      end
    }
  }
}

return M
