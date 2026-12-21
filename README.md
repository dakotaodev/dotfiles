# Dakota's development dotfiles

One public, reproducible macOS environment for local development and agent
orchestration. [chezmoi](https://www.chezmoi.io/) owns the configuration;
Homebrew owns the tools.

## Included

- **cmux**: agent-aware workspaces, Agent Lab, isolated Git-worktree agents,
  localhost previews, hibernation, and a workspace-local Neovim server.
- **Ghostty**: Catppuccin Macchiato, split-friendly spacing, large scrollback,
  shell integration, and multiline agent prompts.
- **Neovim / LazyVim**: navigation, Git review, testing, debugging, and complete
  Python, Go, Rust, and TypeScript language tooling.
- **zsh**: cached completion, autosuggestions, syntax highlighting, fuzzy
  history/file/directory search, shared pane history, and cmux helpers.
- **Starship and OpenCode**: portable public configuration without credentials.

## Install on a new Mac

Install Homebrew first if the machine does not already have it. Then run:

```zsh
brew install chezmoi
chezmoi init dakotaodev
"$(chezmoi source-path)/bootstrap.sh"
```

The bootstrap installs the Brewfile, applies the dotfiles, registers the cmux
OpenCode hook, syncs Neovim plugins, and installs editor-facing tools through
Mason. It is safe to run again.

Before the first apply on an existing machine, review `chezmoi diff`. See
[docs/migration.md](docs/migration.md) if the machine already has customized
shell, cmux, Ghostty, or Neovim files.

## Keep personal and work machines aligned

Pull reviewed changes on either machine with:

```zsh
chezmoi update
brew bundle --file "$(chezmoi source-path)/Brewfile"
```

Edit shared configuration from either machine with `chezmoi cd`, commit it on a
branch, and merge it through GitHub. Run `chezmoi diff` before every apply.

Machine-only or confidential shell configuration belongs in `~/.zshrc.local`.
That file is sourced automatically but is never managed by this repository.
Keep work credentials, API keys, cloud profiles, SSH keys, Git identity, and
company-specific paths out of this public repo.

## Daily entry points

- `cproj [dir]` opens a project in cmux.
- `v` opens Neovim in the current project.
- `ccheat` opens the shared shortcut sheet.
- Right-click cmux `+` for **Agent Lab** or **Agent in New Worktree**.
- `Space a o` in Neovim opens an OpenCode surface.

The full cross-tool reference is at
[`dot_config/cmux/CHEATSHEET.md`](dot_config/cmux/CHEATSHEET.md).

## Validate changes

```zsh
"$(chezmoi source-path)/tests/validate.py"
```

Validation renders templates, checks JSON and shell/Lua syntax, scans for
accidental secrets and hard-coded home paths, and uses the installed cmux and
Ghostty validators when available.
