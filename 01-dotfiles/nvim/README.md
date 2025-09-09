# Neovim Configuration

## Packages Used

- **Mason** – Manages LSPs, formatters, and debuggers (Configured in `lua/plugins/configs/mason.lua`)
- **lua-language-server** – LSP for Lua (Configured in `lua/custom/configs/lspconfig.lua`)
- **debugpy** – Debugger for Python (Configured in `lua/custom/configs/dap.lua`)
- **pyright** – Python LSP for static analysis (Configured in `lua/custom/configs/lspconfig.lua`)
- **ruff** – Linter for Python (Configured in `lua/custom/configs/null-ls.lua`)
- **black** – Python code formatter (Configured in `lua/custom/configs/null-ls.lua`)
- **clangd** – LSP for C/C++ (Configured in `lua/custom/configs/lspconfig.lua`)


## Change Highlight Colors in Neovim (NvChad)

Find the Highlight Group:  
- Place the cursor over the text.  
- Run `:Inspect` or `:TSHighlightCapturesUnderCursor`.  

Check What’s Setting It:  
- Run `:verbose hi GroupName` (replace `GroupName` from step 1).  

Override the Color:  
- Edit `~/.config/nvim/lua/custom/init.lua` and add:  
  vim.api.nvim_create_autocmd("VimEnter", {
    callback = function()
      vim.cmd [[ hi! GroupName guifg=#ff79c6 ]]
    end,
  })
  Replace `GroupName` and `#ff79c6` as needed.  

Restart & Verify:  
- Run `:nvim`, then `:verbose hi GroupName` to confirm.  
