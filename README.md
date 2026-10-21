# Portable coding dotfiles

A deliberately small macOS [chezmoi](https://www.chezmoi.io/) setup for Neovim,
OpenCode, cmux, Ghostty, zsh, and Starship. This is configuration, not a backup
of a machine. The repository is public: never add credentials or work-specific
configuration.

## Install on another Mac

Install Apple's Command Line Tools (`xcode-select --install`) and
[Homebrew](https://brew.sh/) first. Use a supported macOS release for the
current Ghostty/cmux casks.

```sh
brew install chezmoi
chezmoi init https://github.com/dakotaodev/dotfiles.git
brew bundle --file="$(chezmoi source-path)/Brewfile"
chezmoi managed
chezmoi diff
```

`init` above does **not** apply files. Before continuing, back up existing
targets shown by `managed`, especially `.zshrc`, `.config/nvim`,
`.config/opencode`, `.config/cmux`, and Ghostty's config. Review `diff`:
chezmoi replaces managed files; it does not merge arbitrary shell/Lua/JSON
settings. Existing unmanaged files are not deleted and may still affect apps.
See [migration details](docs/migration.md) before applying to an existing setup.

When satisfied with the preview, run these commands yourself:

```sh
chezmoi apply
exec zsh
nvim --headless '+Lazy! restore' +qa
```

First Neovim startup downloads lazy.nvim at its recorded commit and installs
plugins. `Lazy restore` converges the rest to `lazy-lock.json`. Requires
Neovim 0.11.3+ (source setup used 0.12.5), Git, and internet access.
Open `nvim`, run `:Mason`, and wait for `pyright`, `ts_ls`
(typescript-language-server), and `lua_ls` to install. Node/npm and Python are
in the Brewfile. Run `:checkhealth` to diagnose host-specific dependencies.

Open Ghostty/cmux and select zsh as your shell if needed. cmux reads Ghostty's
rendering configuration when it has no app-specific override. If the Meslo
font name differs on your Mac, select the installed Meslo Nerd Font in the
Ghostty config. An existing cmux-specific `config.ghostty` can override it.

## OpenCode and cmux

The OpenCode config is a **new public-provider template**, not an export of
the original providers, models, MCP servers, permissions, or plugins.
Choose your provider/model in OpenCode. For the supplied OpenAI template,
make `OPENAI_API_KEY` available through a local secret manager/environment;
alternatively remove the `apiKey` override and run `opencode auth login`.
Do not paste keys into this repository. Login credentials remain local.
No model, paid subscription, or working authentication is bundled.

After OpenCode and cmux are installed, regenerate the official integration:

```sh
cmux hooks setup --agent opencode
```

Review the resulting local changes; generated integration hooks/plugins must
not be added here. cmux manages workspaces and panes (one workspace per Git
worktree is a useful convention); Neovim manages buffers and editor splits.
Close warnings and agent auto-resume are explicit. Layout restore is **not**
a snapshot of arbitrary running programs, authentication, or unsaved buffers.
See the [workflow reference](docs/workflow.md).

## Update and maintain

Preview upstream changes before applying:

```sh
chezmoi git pull -- --ff-only
chezmoi diff
chezmoi apply
```

`chezmoi update` pulls **and applies** in one step; use it only when you are
comfortable applying without the separate preview. Brew upgrades and Mason
server updates are separate from chezmoi.

Edit portable settings with `chezmoi edit ~/.config/nvim/init.lua` (or another
managed target), inspect `chezmoi diff`, then apply. Prefer editing in the
source directory for multiple-file changes. In Neovim, use `:Lazy update`
only for deliberate upgrades; review and commit the changed source lockfile
along with the config. If Neovim changed the destination lockfile, copy back
**only that reviewed file** with `chezmoi add ~/.config/nvim/lazy-lock.json`.
After pulling someone else's lock update, run `:Lazy restore`.

Homebrew packages and Mason language servers are not version-locked; only
Neovim plugin commits (including the lazy.nvim bootstrap) are pinned.
Restores require those public upstream commits to remain available.

Keep machine-only shell additions in `~/.zshrc.local`, which is optional and
unmanaged. Never run `chezmoi add ~` or bulk-add `.config`. Review every file
and staged diff before committing or pushing.

## Scope and validation

Included: the active standalone Neovim init (no unused Kickstart/custom Lua
modules), its plugin lock, selected Ghostty appearance settings, explicit cmux
preferences, a newly written minimal zsh config, a simplified Starship prompt,
the OpenCode template, and a curated Brewfile. Starship cloud/cluster modules
are disabled rather than carrying over context-oriented preferences.

Excluded: the original shell file, credentials, auth stores, `.env`, SSH
material, company endpoints/repository identifiers/models/MCP/skills/docs,
OpenCode generated hooks and session data, caches, downloaded plugins,
cmux saved workspace state, unused Neovim Lua modules, and machine-only paths.
No cmux-specific Ghostty override existed at export time, so none is supplied.
This does not migrate shell aliases/plugins or OpenCode custom instructions
and commands whose portability could not be established.

Run isolated checks with Python 3.11+ without changing your real home:

```sh
python3 tests/validate.py
# Optional networked, fresh-plugin restore and startup check:
python3 tests/validate.py --plugins
```

Checks render/apply only into temporary HOME/XDG directories and verify the
exact target set, idempotence, syntax, and basic Neovim behavior. The optional
check downloads public plugins and language servers into the temporary
destination. It never starts a model session or uses provider credentials.
These checks are not full second-machine, GUI, or authenticated-agent testing.
