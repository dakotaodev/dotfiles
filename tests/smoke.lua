local ok, err = pcall(function()
  assert(vim.g.mapleader == ' ')
  assert(vim.g.maplocalleader == ' ')
  assert(vim.o.timeoutlen == 1000)
  assert(vim.o.autoread)
  assert(vim.g.colors_name == 'tokyonight-night')
  for _, name in ipairs({ 'nvim-tree', 'telescope', 'gitsigns', 'cmp', 'mason-lspconfig', 'lualine', 'bufferline' }) do
    assert(require(name))
  end
  for _, lhs in ipairs({ '<Space>e', '<Space>ff', '<Space>gv', '<Space>fr', '<Space>bn' }) do
    assert(vim.fn.maparg(lhs, 'n') ~= '', 'Missing mapping: ' .. lhs)
  end
  assert(vim.lsp.config.pyright)
  assert(vim.lsp.config.ts_ls)
  assert(vim.lsp.config.lua_ls)
  assert(vim.fn.exists(':DiffviewOpen') == 2)
  assert(vim.fn.exists(':GrugFar') == 2)
  print('PASS: Neovim startup')
end)
if not ok then
  vim.api.nvim_err_writeln(tostring(err))
  vim.cmd('cquit 1')
else
  vim.cmd('qa!')
end
