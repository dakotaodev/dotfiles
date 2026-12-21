-- Options are loaded automatically before lazy.nvim starts.
vim.g.mapleader = " "
vim.g.maplocalleader = " "
vim.g.lazyvim_picker = "snacks"
vim.g.autoformat = true
vim.g.root_spec = { "lsp", { ".git", "lua" }, "cwd" }

vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.cursorline = true
vim.opt.signcolumn = "yes"
vim.opt.scrolloff = 8
vim.opt.sidescrolloff = 8
vim.opt.wrap = false
vim.opt.splitbelow = true
vim.opt.splitright = true
vim.opt.confirm = true
vim.opt.undofile = true
vim.opt.swapfile = false
vim.opt.timeoutlen = 500
vim.opt.updatetime = 200
vim.opt.laststatus = 3
vim.opt.termguicolors = true

