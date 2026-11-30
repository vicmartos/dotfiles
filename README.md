# dotfiles

Install the appropriate profile with GNU Stow:

```bash
./omarchy
# or
./arch_wsl
# or
./mac
```

The profiles install shared shell (Bash or Zsh), Git, Neovim, and local-bin
configuration.

## Zsh (macOS)

The Zsh setup is minimal and does not use Oh My Zsh. The prompt is
[Starship](https://starship.rs); autosuggestions and syntax highlighting are
sourced directly from their packages.

```bash
brew install starship zoxide fzf eza zsh-autosuggestions zsh-syntax-highlighting
```

- `.zshenv`: minimal environment for every shell.
- `.zprofile`: login shell PATH, Homebrew, and .NET setup.
- `.zshrc`: interactive configuration (history, completion, aliases, tools).
- `~/.zshrc.local` (untracked) is sourced last for machine-specific overrides.

Stow will refuse to overwrite existing `~/.zshrc` and `~/.zprofile` files, so
move them away first.

## TODO

- [ ] Add an option to manage database connections and run sql scripts
