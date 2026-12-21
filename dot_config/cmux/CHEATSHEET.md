# Local Development Shortcut Sheet

`Leader` in Neovim is the **Space bar**. This sheet is installed at
`~/.config/cmux/CHEATSHEET.md`; run `ccheat` or press `Space a c` in Neovim to
open it in a cmux Markdown pane.

## Daily workflow

| Goal | Action |
| --- | --- |
| Open a project in cmux | `cproj [directory]` |
| Open Neovim in the current project | `v` or `nvim .` |
| Start the full editor/agent layout | Right-click cmux `+` → **Agent Lab** |
| Start an isolated parallel task | Right-click cmux `+` → **Agent in New Worktree** |
| See running agents and processes | `cagents` |
| Jump to the next unread agent | `cnext` |
| Review the branch diff in cmux | `cdiff` or `Space a d` in Neovim |
| Open this reference | `ccheat` or `Space a c` in Neovim |

## cmux

| Shortcut | Action |
| --- | --- |
| `Cmd+N` | New workspace |
| Right-click `+` | Workspace templates: Agent Lab and Worktree Agent |
| `Cmd+T` | New terminal tab |
| `Cmd+Shift+O` | New OpenCode agent tab |
| `Cmd+Shift+P` | Command Palette |
| `Cmd+P` | Go to workspace, ordered by recent use |
| `Cmd+B` | Toggle workspace sidebar |
| `Cmd+Shift+B` | Return to the pane where you last sent a prompt |
| `Ctrl+Cmd+1…9` | Focus pane by number |
| `Cmd+Shift+I` | Agent inbox |
| `Opt+Cmd+F` | Search across cmux |
| `Cmd+Shift+,` | Reload cmux and Ghostty configuration |

## Ghostty terminal layer

| Shortcut | Action |
| --- | --- |
| `Cmd+D` | Split right |
| `Cmd+Shift+D` | Split down |
| `Cmd+[` / `Cmd+]` | Previous / next split |
| `Cmd+Opt+Arrow` | Focus split in that direction |
| `Cmd+Ctrl+Arrow` | Resize split |
| `Cmd+Ctrl+=` | Equalize splits |
| `Cmd+Shift+Enter` | Zoom/unzoom current split |
| `Cmd+Up` / `Cmd+Down` | Previous / next shell prompt |
| `Shift+Enter` | Insert a newline into an agent prompt |
| `Cmd+K` | Clear terminal screen |

## Shell completion and history

| Shortcut | Action |
| --- | --- |
| `Tab` | Complete or open the selectable completion menu |
| `Shift+Tab` | Move backward through completion choices |
| `Right Arrow` | Accept the visible autosuggestion |
| `Ctrl+R` | Fuzzy-search command history |
| `Ctrl+T` | Fuzzy-select a file and insert its path |
| `Alt+C` | Fuzzy-select and enter a directory |
| `Up` / `Down` | Search history matching the text already typed |
| `Ctrl+P` / `Ctrl+N` | Previous / next matching history entry |

Completion is case-insensitive and understands partial path components split
by `.`, `_`, and `-`. Valid commands are highlighted as you type; missing
commands and malformed shell syntax appear in warning colors before execution.

## Neovim essentials

| Shortcut | Action |
| --- | --- |
| `Space Space` | Find files in project |
| `Space /` | Grep across project |
| `Space ,` | Switch open buffer |
| `Space e` | Project explorer |
| `Space w` | Save |
| `Space q` | Quit current window safely |
| `Ctrl+h/j/k/l` | Move between Neovim windows |
| `Space -` | Split below |
| `Space \|` | Split right |
| `Space w m` | Zoom/unzoom Neovim window |
| `Space u z` | Zen mode |
| `Space s k` | Search all keymaps |
| `Space l` | Plugin manager |
| `Space c m` | Mason tool manager |

## Code navigation and editing

These become available when the language server attaches.

| Shortcut | Action |
| --- | --- |
| `g d` | Go to definition |
| `g r` | Find references |
| `g I` | Go to implementation |
| `K` | Hover documentation |
| `Space c a` | Code action |
| `Space c r` | Rename symbol |
| `Space c f` | Format file or selection |
| `Space c d` | Line diagnostics |
| `] d` / `[ d` | Next / previous diagnostic |
| `] h` / `[ h` | Next / previous Git hunk |
| `Space y p` | Copy absolute file path and line |

## Git and reviews

| Shortcut | Action |
| --- | --- |
| `Space g g` | Lazygit |
| `Space g s` | Git status picker |
| `Space g b` | Blame current line |
| `Space g p` | Preview Git hunk |
| `Space g v` | Diffview working-tree changes |
| `Space g V` | Diffview staged changes |
| `Space g h` | Current file history |
| `Space a d` | Open branch diff in a cmux panel |

## Tests and debugging

| Shortcut | Action |
| --- | --- |
| `Space t r` | Run nearest test |
| `Space t t` | Run tests in current file |
| `Space t T` | Run all test files |
| `Space t o` | Show test output |
| `Space t d` | Debug nearest test |
| `Space d b` | Toggle breakpoint |
| `Space d c` | Start/continue debugger |
| `Space d i` / `Space d O` | Step into / step out |
| `Space d o` | Step over |
| `Space d u` | Toggle debugger UI |

## Language toolchains

| Language | Included development support |
| --- | --- |
| Python | Pyright, Ruff, debugpy, pytest/neotest, formatting and imports |
| Go | gopls, gofumpt, goimports, golangci-lint, Delve, Go tests |
| Rust | rust-analyzer, rustaceanvim, Codelldb, Cargo tests and diagnostics |
| TypeScript | vtsls, ESLint, Prettier/prettierd, js-debug-adapter, test integration |

Language dependencies remain project-local: use `uv` for Python environments,
`go.mod` for Go, Cargo for Rust, and the repository's package manager for
TypeScript. Mason installs editor-facing language servers and debug adapters.

## Agent integration from Neovim

| Shortcut | Action |
| --- | --- |
| `Space a o` | Open an OpenCode agent tab in the current cmux workspace |
| `Space a d` | Open the current branch diff in cmux |
| `Space a c` | Open this cheat sheet |
| `Space y p` | Copy `file:line` for an agent prompt |

## First run and maintenance

1. Start `nvim` and let Lazy and Mason finish installing tools.
2. Run `:LazyHealth` and address anything marked as an error.
3. Use `:Lazy update` to update plugins.
4. Use `:Mason` to inspect language servers, formatters, and debuggers.
5. Use `:checkhealth` for deeper diagnostics.

