# Two-machine workflow

## Consume changes

```zsh
chezmoi git pull -- --ff-only
chezmoi diff
chezmoi apply
brew bundle --file "$(chezmoi source-path)/Brewfile"
```

`chezmoi update` combines the pull and apply when no manual review is needed.

## Publish changes

```zsh
chezmoi cd
git switch -c config/describe-the-change
git add -A
git diff --cached
git commit -m "Describe the shared configuration change"
git push -u origin HEAD
```

Open a pull request, merge after review, then consume it on the other machine.
Avoid editing both machines' source states concurrently.

## Ownership boundary

| Shared through this repo | Remains local to each machine |
| --- | --- |
| cmux, Ghostty, Neovim, zsh behavior | `~/.zshrc.local` |
| Brew formulae and casks | Git author/email and signing keys |
| Keymaps, theme, shortcuts | SSH keys, API tokens, cloud profiles |
| Public OpenCode defaults | Company SDKs and private repository paths |

This keeps the interaction model identical without leaking work configuration
into a public repository.
