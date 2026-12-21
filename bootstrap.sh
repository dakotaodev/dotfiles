#!/bin/zsh
set -euo pipefail

source_dir="${0:A:h}"

if [[ "$(uname -s)" != Darwin ]]; then
  print -u2 "This setup currently targets macOS."
  exit 1
fi

if ! (( $+commands[brew] )); then
  print -u2 "Homebrew is required: https://brew.sh"
  exit 1
fi

brew bundle --file "$source_dir/Brewfile"
chezmoi apply --source "$source_dir"

if (( $+commands[cmux] )); then
  cmux hooks setup --agent opencode || true
  cmux reload-config || true
fi

if (( $+commands[nvim] )); then
  nvim --headless "+Lazy! sync" "+qa"
  nvim --headless \
    "+lua require('lazy').load({plugins={'mason.nvim'}})" \
    "+lua if vim.fn.exists(':MasonToolsInstallSync') == 2 then vim.cmd('MasonToolsInstallSync') end" \
    "+qa"
fi

print "Development environment is synchronized."
print "Open a new shell, launch nvim, and run :LazyHealth and :checkhealth."
print "Use ccheat for the cross-tool shortcut reference."
