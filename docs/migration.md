# Migrating an existing machine

Chezmoi will show the exact changes before it applies them. Back up any local
configuration you want to retain, then move only machine-specific additions to
the unmanaged override file.

```zsh
mkdir -p "$HOME/.dotfiles-backup"
cp -R "$HOME/.config/nvim" "$HOME/.dotfiles-backup/nvim" 2>/dev/null || true
cp "$HOME/.zshrc" "$HOME/.dotfiles-backup/zshrc" 2>/dev/null || true
cp "$HOME/.zprofile" "$HOME/.dotfiles-backup/zprofile" 2>/dev/null || true
cp "$HOME/.config/cmux/cmux.json" "$HOME/.dotfiles-backup/cmux.json" 2>/dev/null || true
cp "$HOME/.config/ghostty/config" "$HOME/.dotfiles-backup/ghostty" 2>/dev/null || true

chezmoi diff
chezmoi apply
```

Put work-only exports, private aliases, SDK paths, and account selection in
`~/.zshrc.local`. Do not copy credentials into this repository.

The old Ghostty location under `~/Library/Application Support` is intentionally
not managed. After verifying `~/.config/ghostty/config` loads correctly, archive
or remove the old file so there is only one source of truth.

Neovim plugins and Mason packages are regenerated from the tracked LazyVim
configuration and lockfile. Project dependencies remain project-local: use
`uv` for Python, `go.mod` for Go, Cargo for Rust, and the repository's package
manager for TypeScript.
