vim.g.mapleader = ' '
vim.g.maplocalleader = ' '

vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.signcolumn = 'yes'
vim.opt.cursorline = true
vim.opt.termguicolors = true
vim.opt.scrolloff = 8
vim.opt.sidescrolloff = 8
vim.opt.splitbelow = true
vim.opt.splitright = true
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.hlsearch = true
vim.opt.incsearch = true
vim.opt.wrap = false
vim.opt.tabstop = 2
vim.opt.shiftwidth = 2
vim.opt.softtabstop = 2
vim.opt.expandtab = true
vim.opt.autoindent = true
vim.opt.smartindent = true
vim.opt.undofile = true
vim.opt.swapfile = false
vim.opt.backup = false
vim.opt.updatetime = 250
vim.opt.timeoutlen = 1000
vim.opt.completeopt = { 'menu', 'menuone', 'noselect' }
vim.opt.autoread = true

vim.api.nvim_create_autocmd({ 'FocusGained', 'BufEnter' }, {
  group = vim.api.nvim_create_augroup('RefreshExternalChanges', { clear = true }),
  command = 'checktime',
})

local lockfile = vim.fn.stdpath('config') .. '/lazy-lock.json'
local lock = vim.json.decode(table.concat(vim.fn.readfile(lockfile), '\n'))
local lazypath = vim.fn.stdpath('data') .. '/lazy/lazy.nvim'
if not vim.uv.fs_stat(lazypath) then
  local output = vim.fn.system({
    'git', 'clone', '--filter=blob:none', '--no-checkout',
    'https://github.com/folke/lazy.nvim.git', lazypath,
  })
  if vim.v.shell_error ~= 0 then
    error('lazy.nvim clone failed: ' .. output)
  end
end
local output = vim.fn.system({ 'git', '-C', lazypath, 'checkout', '--detach', lock['lazy.nvim'].commit })
if vim.v.shell_error ~= 0 then
  error('lazy.nvim checkout failed: ' .. output)
end
vim.opt.rtp:prepend(lazypath)

require('lazy').setup({
  {
    'folke/tokyonight.nvim',
    lazy = false,
    priority = 1000,
    config = function()
      vim.cmd([[colorscheme tokyonight-night]])
    end,
  },
  {
    'nvim-tree/nvim-web-devicons',
    opts = { default = true },
  },
  {
    'nvim-lualine/lualine.nvim',
    dependencies = { 'nvim-tree/nvim-web-devicons' },
    opts = {
      options = {
        theme = 'tokyonight',
        globalstatus = false,
        component_separators = '',
        section_separators = '',
      },
      sections = {
        lualine_a = { 'mode' },
        lualine_b = { 'filetype' },
        lualine_c = { { 'filename', path = 1 }, 'diff', 'diagnostics' },
        lualine_x = { 'encoding', 'fileformat', 'branch' },
        lualine_y = { 'progress' },
        lualine_z = { 'location' },
      },
      inactive_sections = {
        lualine_a = {},
        lualine_b = {},
        lualine_c = { { 'filename', path = 1 } },
        lualine_x = { 'location' },
        lualine_y = {},
        lualine_z = {},
      },
      extensions = { 'nvim-tree' },
    },
  },
  {
    'akinsho/bufferline.nvim',
    version = '*',
    lazy = false,
    dependencies = { 'nvim-tree/nvim-web-devicons' },
    opts = {
      options = {
        diagnostics = 'nvim_lsp',
        separator_style = 'thin',
        offsets = {
          { filetype = 'NvimTree', text = 'Project', text_align = 'left' },
          { filetype = 'DiffviewFiles', text = 'Source Control', text_align = 'left' },
          { filetype = 'DiffviewFileHistory', text = 'File History', text_align = 'left' },
        },
      },
    },
    keys = {
      { '<leader>bn', '<Cmd>BufferLineCycleNext<CR>', desc = 'Next buffer tab' },
      { '<leader>bp', '<Cmd>BufferLineCyclePrev<CR>', desc = 'Previous buffer tab' },
    },
  },
  {
    'sindrets/diffview.nvim',
    dependencies = { 'nvim-tree/nvim-web-devicons' },
    cmd = {
      'DiffviewOpen', 'DiffviewClose', 'DiffviewFileHistory',
      'DiffviewToggleFiles', 'DiffviewFocusFiles', 'DiffviewRefresh',
    },
    keys = {
      { '<leader>gv', '<Cmd>DiffviewOpen<CR>', desc = 'Review Git changes' },
      { '<leader>gV', '<Cmd>DiffviewOpen --cached<CR>', desc = 'Review staged Git changes' },
      { '<leader>gc', '<Cmd>DiffviewClose<CR>', desc = 'Close Git review' },
      { '<leader>gh', '<Cmd>DiffviewFileHistory %<CR>', desc = 'Current file Git history' },
      { '<leader>gH', '<Cmd>DiffviewFileHistory<CR>', desc = 'Repository Git history' },
    },
    opts = {
      use_icons = true,
      enhanced_diff_hl = true,
      view = {
        default = { layout = 'diff2_horizontal', winbar_info = true },
        file_history = { layout = 'diff2_horizontal', winbar_info = true },
      },
      file_panel = {
        listing_style = 'list',
        win_config = { position = 'left', width = 32 },
      },
    },
  },
  {
    'nvim-tree/nvim-tree.lua',
    dependencies = { 'nvim-tree/nvim-web-devicons' },
    opts = {
      disable_netrw = true,
      hijack_netrw = true,
      view = { width = 30 },
      filters = { dotfiles = false },
      git = { enable = true, ignore = false },
    },
    config = function(_, opts)
      require('nvim-tree').setup(opts)
    end,
  },
  {
    'nvim-telescope/telescope.nvim',
    tag = '0.1.8',
    dependencies = { 'nvim-lua/plenary.nvim' },
    config = function()
      require('telescope').setup({
        defaults = {
          file_ignore_patterns = {
            '.git/', '.venv/', '__pycache__/', '.mypy_cache/',
            '.ruff_cache/', '.pytest_cache/', 'reports/', '.worktrees/',
          },
        },
      })
      local builtin = require('telescope.builtin')
      vim.keymap.set('n', '<leader>ff', builtin.find_files, { desc = 'Find files' })
      vim.keymap.set('n', '<leader>fg', builtin.live_grep, { desc = 'Grep text' })
      vim.keymap.set('n', '<leader>fb', builtin.buffers, { desc = 'Buffers' })
      vim.keymap.set('n', '<leader>fh', builtin.help_tags, { desc = 'Help' })
    end,
  },
  {
    'MagicDuck/grug-far.nvim',
    dependencies = { 'nvim-tree/nvim-web-devicons' },
    cmd = { 'GrugFar', 'GrugFarWithin' },
    keys = {
      { '<leader>fr', ':GrugFar<CR>', mode = { 'n', 'x' }, desc = 'Find and replace' },
    },
    opts = {},
  },
  {
    'lewis6991/gitsigns.nvim',
    opts = {
      on_attach = function(bufnr)
        local gitsigns = require('gitsigns')
        local function map(lhs, rhs, desc)
          vim.keymap.set('n', lhs, rhs, { buffer = bufnr, desc = desc })
        end
        map(']c', function()
          if vim.wo.diff then
            vim.cmd.normal({ ']c', bang = true })
          else
            gitsigns.nav_hunk('next')
          end
        end, 'Next Git hunk')
        map('[c', function()
          if vim.wo.diff then
            vim.cmd.normal({ '[c', bang = true })
          else
            gitsigns.nav_hunk('prev')
          end
        end, 'Previous Git hunk')
        map('<leader>gp', gitsigns.preview_hunk, 'Preview Git hunk')
        map('<leader>gs', gitsigns.stage_hunk, 'Stage Git hunk')
        map('<leader>gb', gitsigns.blame_line, 'Git blame line')
        map('<leader>gd', gitsigns.diffthis, 'Diff against Git index')
      end,
    },
  },
  {
    'hrsh7th/nvim-cmp',
    dependencies = {
      'hrsh7th/cmp-nvim-lsp', 'hrsh7th/cmp-buffer', 'hrsh7th/cmp-path',
    },
    config = function()
      local cmp = require('cmp')
      cmp.setup({
        snippet = {
          expand = function(args)
            vim.snippet.expand(args.body)
          end,
        },
        mapping = cmp.mapping.preset.insert({
          ['<C-Space>'] = cmp.mapping.complete(),
          ['<C-n>'] = cmp.mapping.select_next_item(),
          ['<C-p>'] = cmp.mapping.select_prev_item(),
          ['<C-e>'] = cmp.mapping.abort(),
          ['<CR>'] = cmp.mapping.confirm({ select = false }),
        }),
        sources = cmp.config.sources({
          { name = 'nvim_lsp' }, { name = 'path' },
        }, {
          { name = 'buffer' },
        }),
      })
    end,
  },
  {
    'mason-org/mason-lspconfig.nvim',
    dependencies = {
      { 'mason-org/mason.nvim', opts = {} },
      'neovim/nvim-lspconfig',
      'hrsh7th/cmp-nvim-lsp',
    },
    config = function()
      vim.lsp.config('*', {
        capabilities = require('cmp_nvim_lsp').default_capabilities(),
      })
      vim.lsp.config('lua_ls', {
        settings = {
          Lua = {
            diagnostics = { globals = { 'vim' } },
            workspace = {
              checkThirdParty = false,
              library = { vim.env.VIMRUNTIME },
            },
          },
        },
      })
      vim.diagnostic.config({
        severity_sort = true,
        underline = true,
        virtual_text = true,
        float = { border = 'rounded', source = true },
      })
      vim.api.nvim_create_autocmd('LspAttach', {
        group = vim.api.nvim_create_augroup('EditorLspMappings', { clear = true }),
        callback = function(event)
          local function map(lhs, rhs, desc)
            vim.keymap.set('n', lhs, rhs, { buffer = event.buf, desc = desc })
          end
          map('gd', vim.lsp.buf.definition, 'Go to definition')
          map('gr', require('telescope.builtin').lsp_references, 'Find references')
          map('K', vim.lsp.buf.hover, 'Hover documentation')
          map('<leader>rn', vim.lsp.buf.rename, 'Rename symbol')
          map('<leader>ca', vim.lsp.buf.code_action, 'Code action')
          map('<leader>ds', require('telescope.builtin').lsp_document_symbols, 'Document symbols')
        end,
      })
      require('mason-lspconfig').setup({
        ensure_installed = { 'pyright', 'ts_ls', 'lua_ls' },
      })
    end,
  },
}, {
  lockfile = lockfile,
  install = { missing = true },
  checker = { enabled = false },
})

vim.keymap.set('n', '<leader>e', ':NvimTreeToggle<CR>', { desc = 'Toggle project tree', silent = true })
vim.keymap.set('n', '<leader>pv', ':NvimTreeFocus<CR>', { desc = 'Focus project tree', silent = true })
vim.keymap.set('n', '<leader>w', ':w<CR>', { desc = 'Write file', silent = true })
vim.keymap.set('n', '<leader>q', ':q<CR>', { desc = 'Quit', silent = true })
vim.keymap.set('n', '<leader>h', ':nohlsearch<CR>', { desc = 'Clear search highlight', silent = true })
vim.keymap.set('n', '<leader>de', vim.diagnostic.open_float, { desc = 'Show diagnostic' })
vim.keymap.set('n', '<leader>dl', vim.diagnostic.setloclist, { desc = 'List diagnostics' })

local function find_project_root(start_dir)
  start_dir = start_dir or vim.fn.getcwd()
  local current = start_dir
  while true do
    if vim.fn.isdirectory(current .. '/.git') == 1
      or vim.fn.filereadable(current .. '/.git') == 1
      or vim.fn.filereadable(current .. '/pyproject.toml') == 1
      or vim.fn.filereadable(current .. '/setup.py') == 1 then
      return current
    end
    local parent = vim.fn.fnamemodify(current, ':h')
    if parent == current then
      return start_dir
    end
    current = parent
  end
end

vim.api.nvim_create_autocmd({ 'BufEnter', 'VimEnter' }, {
  callback = function()
    local root = find_project_root(vim.fn.getcwd())
    vim.cmd('lcd ' .. vim.fn.fnameescape(root))
  end,
})
