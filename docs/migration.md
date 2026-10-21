# Migration and safety

## Existing machines

Back up your existing targets outside this repository before applying.
Do not treat `.gitignore` as a secret detector: it is only a secondary guard.
Inspect both the filenames and contents of every proposed addition.

The supplied `.zshrc` is newly written; the original shell file was not copied
or printed because it contains sensitive configuration. It initializes
Homebrew on Apple Silicon or Intel, adds the cmux bundled CLI when present,
sets `EDITOR`/`VISUAL`, initializes completion and Starship, and optionally
sources `~/.zshrc.local`. It does not install a shell framework. Move only
reviewed machine-specific additions to that local file yourself, with
appropriate permissions. Do not move credentials into Git.

Existing Neovim Lua files are left in place, but this init does not import
them. Plugins, Mason packages, swap/undo files, and caches are recreated in
Neovim's normal local data/state locations, not tracked here. Existing
environment variables such as `NVIM_APPNAME` or `XDG_CONFIG_HOME` can change
where apps look for configuration; the install instructions assume the
standard macOS paths.

OpenCode can merge config from multiple locations. A preexisting
`opencode.json`, project `.opencode` directory, environment override, managed
configuration, or plugin can still contribute settings. Back up and inspect
these locally before assuming this template is your complete config.
The setup deliberately does not delete them or reuse the source machine's
provider settings. Obtain and authorize credentials independently on the
destination. Do not transfer auth stores.

cmux may also read local saved preferences, workspace data, and
`~/Library/Application Support/com.cmuxterm.app/config.ghostty`.
That app-specific file is not managed here. Review an existing override if
cmux looks different from Ghostty. Regenerate OpenCode integration with
`cmux hooks setup --agent opencode` on each machine rather than transferring
generated hooks. Save editor buffers before closing/restoring workspaces.

## Managed files

| Source | Target relative to home |
| --- | --- |
| `dot_zshrc` | `.zshrc` |
| `dot_config/nvim/init.lua` | `.config/nvim/init.lua` |
| `dot_config/nvim/lazy-lock.json` | `.config/nvim/lazy-lock.json` |
| `dot_config/opencode/opencode.jsonc` | `.config/opencode/opencode.jsonc` |
| `dot_config/starship.toml` | `.config/starship.toml` |
| `dot_config/cmux/cmux.json` | `.config/cmux/cmux.json` (macOS only) |
| `Library/Application Support/com.mitchellh.ghostty/config.ghostty` | same path (macOS only) |

The Brewfile, docs, and validation script stay in the chezmoi source directory;
they are not installed into home. There are no automatic install/apply hooks.
Non-macOS hosts skip cmux and the Library tree; this is not a supported Linux
or Windows migration recipe.

## Undo

For an unwanted change, restore the affected home file from your own backup.
To stop managing a file without deleting the home copy, use
`chezmoi forget <target>` and commit the corresponding source removal if
intentional. Do not use `chezmoi destroy` as an uninstall command: it deletes
the destination as well. Restore plugins from the reviewed lockfile after
reverting a Neovim upgrade.
