# Editor and terminal workflow

Leader and local leader are Space; key-sequence timeout is 1000 ms.
Tokyonight Night is the editor theme; Catppuccin Macchiato is the terminal
theme. Shift+Enter sends a newline in the terminal.

| Keys / command | Action |
| --- | --- |
| `Space e` / `Space pv` | Toggle / focus project tree |
| `Space ff` / `Space fg` | Find files / grep text |
| `Space fb` / `Space fh` | Buffers / help |
| `Space fr` | Find and replace with grug-far |
| `Space bn` / `Space bp` | Next / previous buffer |
| `Space w` / `Space q` | Save / quit |
| `Space h` | Clear search highlights |
| `Space gv` / `Space gV` | Review unstaged / staged Git changes |
| `Space gc` | Close Diffview |
| `Space gh` / `Space gH` | File / repository history |
| `]c` / `[c` | Next / previous Git hunk |
| `Space gp` / `Space gs` | Preview / stage hunk |
| `Space gb` / `Space gd` | Blame line / diff against index |
| `gd` / `gr` / `K` | Definition / references / hover (LSP attached) |
| `Space rn` / `Space ca` | Rename / code action (LSP attached) |
| `Space ds` | Document symbols (LSP attached) |
| `Space de` / `Space dl` | Show / list diagnostics |
| `Ctrl+Space` / `Ctrl+n` / `Ctrl+p` | Completion menu / next / previous |
| `Enter` / `Ctrl+e` | Confirm selected completion / dismiss |
| `:Lazy restore` | Restore recorded plugin commits |
| `:Mason` / `:checkhealth` | Language server installs / diagnostics |

Use one cmux workspace per Git worktree, with separate panes for Neovim,
OpenCode, and shell commands. Use cmux's command palette for workspace/pane
actions; app shortcuts can change between versions.

Neovim checks for on-disk changes on focus and buffer entry. Unmodified
buffers reload automatically; a modified buffer still requires a deliberate
save/reload decision. Review agent edits with Diffview before staging.
cmux agent auto-resume does not preserve arbitrary processes or unsaved
Neovim buffers. Save your work before closing a pane.
