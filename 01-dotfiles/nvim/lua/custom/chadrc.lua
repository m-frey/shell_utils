--- USE THIS FOR SETTUP PYTHON: https://github.com/dreamsofcode-io/neovim-python.git
---@type ChadrcConfig
local M = {}

require("custom.init")

M.ui = { theme = "github_dark" }
M.plugins = "custom.plugins"
M.mappings = require "custom.mappings"
return M
