require("nvchad.configs.lspconfig").defaults()

local servers = { "html", "cssls", "vtsls", "rust_analyzer", "gopls", "pyright", "tailwindcss", "eslint"}

vim.lsp.enable(servers)

-- read :h vim.lsp.config for changing options of lsp servers 
