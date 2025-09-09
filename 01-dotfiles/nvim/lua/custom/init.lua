vim.schedule(function()
  vim.cmd [[ hi! Repeat guifg=#ff79c6 ]]
end)

-- Customize DAP breakpoint sign visibility
vim.fn.sign_define("DapBreakpoint", {
  text = "🟥", -- or "B", "●", "🔴"
  texthl = "DapBreakpoint",
  linehl = "",
  numhl = ""
})

vim.api.nvim_set_hl(0, "DapBreakpoint", {
  fg = "#FF5555",  -- bright red
  bg = "#1E1E1E",  -- dark background
  bold = true,
})

vim.fn.sign_define("DapStopped", {
  text = "➡️",
  texthl = "DapStopped",
  linehl = "Visual",
  numhl = "",
})

vim.api.nvim_set_hl(0, "DapStopped", {
  fg = "#00ff00",
  bold = true,
})
