-- Disable modern search highlighting after pressing Enter
vim.opt.hlsearch = false
vim.opt.incsearch = false

-- Revert statusline to standard Vim (no status bar for single windows)
vim.opt.laststatus = 1

-- Classic Vim tabs and indentation (4 spaces)
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true

-- Traditional line numbers (change to false if you want completely blank gutters)
vim.opt.number = true

-- Restore standard cursor behavior (disable mouse clicking/scrolling)
vim.opt.mouse = ""

-- Apply transparency to the main editor windows
vim.api.nvim_set_hl(0, "Normal", { bg = "none" })
vim.api.nvim_set_hl(0, "NormalFloat", { bg = "none" })
vim.api.nvim_set_hl(0, "NormalNC", { bg = "none" })
vim.api.nvim_set_hl(0, "SignColumn", { bg = "none" })

