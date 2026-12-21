local map = vim.keymap.set

map("n", "<leader>w", "<cmd>w<cr>", { desc = "Save file" })
map("n", "<leader>q", "<cmd>confirm q<cr>", { desc = "Quit window" })
map("n", "<Esc>", "<cmd>nohlsearch<cr>", { desc = "Clear search" })

-- Keep window navigation mnemonic inside Neovim and cmux.
map("n", "<C-h>", "<C-w>h", { desc = "Focus left window" })
map("n", "<C-j>", "<C-w>j", { desc = "Focus lower window" })
map("n", "<C-k>", "<C-w>k", { desc = "Focus upper window" })
map("n", "<C-l>", "<C-w>l", { desc = "Focus right window" })

-- cmux integration.
map("n", "<leader>ao", function()
  vim.fn.jobstart({ "cmux", "new-surface", "--type", "terminal", "--command", "exec opencode", "--focus", "true" }, { detach = true })
end, { desc = "Open OpenCode agent in cmux" })

map("n", "<leader>ad", function()
  vim.fn.jobstart({ "cmux", "diff", "--source", "branch", "--cwd", vim.fn.getcwd(), "--no-focus" }, { detach = true })
end, { desc = "Open branch diff in cmux" })

map("n", "<leader>ac", function()
  vim.fn.jobstart({ "cmux", "markdown", "open", vim.fn.expand("~/.config/cmux/CHEATSHEET.md") }, { detach = true })
end, { desc = "Open cmux shortcut cheat sheet" })

map("n", "<leader>yp", function()
  local path = vim.fn.expand("%:p") .. ":" .. vim.fn.line(".")
  vim.fn.setreg("+", path)
  vim.notify("Copied " .. path)
end, { desc = "Copy file path and line" })

