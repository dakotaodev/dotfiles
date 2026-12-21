local group = vim.api.nvim_create_augroup("DakotaLocalDev", { clear = true })

-- Pick up edits made by agents without reopening buffers.
vim.api.nvim_create_autocmd({ "FocusGained", "BufEnter", "CursorHold" }, {
  group = group,
  command = "checktime",
})

-- Preserve the current config's safe auto-save-on-leave behavior.
vim.api.nvim_create_autocmd("BufLeave", {
  group = group,
  callback = function(event)
    local buffer = event.buf
    if vim.bo[buffer].buftype == ""
      and not vim.bo[buffer].readonly
      and vim.bo[buffer].modified
      and vim.api.nvim_buf_get_name(buffer) ~= ""
    then
      vim.api.nvim_buf_call(buffer, function()
        vim.cmd("silent update")
      end)
    end
  end,
})

-- Equalize Neovim splits when the cmux pane changes size.
vim.api.nvim_create_autocmd("VimResized", {
  group = group,
  command = "wincmd =",
})

