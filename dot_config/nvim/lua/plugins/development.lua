return {
  {
    "sindrets/diffview.nvim",
    cmd = { "DiffviewOpen", "DiffviewClose", "DiffviewFileHistory" },
    keys = {
      { "<leader>gv", "<cmd>DiffviewOpen<cr>", desc = "Review working-tree changes" },
      { "<leader>gV", "<cmd>DiffviewOpen --cached<cr>", desc = "Review staged changes" },
      { "<leader>gh", "<cmd>DiffviewFileHistory %<cr>", desc = "Current file history" },
    },
    opts = { enhanced_diff_hl = true, use_icons = true },
  },
  {
    "mason-org/mason.nvim",
    opts = function(_, opts)
      opts.ensure_installed = opts.ensure_installed or {}
      vim.list_extend(opts.ensure_installed, {
        "codelldb",
        "debugpy",
        "delve",
        "golangci-lint",
        "gopls",
        "gofumpt",
        "goimports",
        "js-debug-adapter",
        "prettierd",
        "pyright",
        "ruff",
        "rust-analyzer",
        "shellcheck",
        "shfmt",
        "stylua",
        "vtsls",
      })
    end,
  },
  {
    "neovim/nvim-lspconfig",
    opts = {
      diagnostics = {
        underline = true,
        update_in_insert = false,
        virtual_text = { spacing = 4, source = "if_many" },
        severity_sort = true,
        float = { border = "rounded", source = true },
      },
    },
  },
}

