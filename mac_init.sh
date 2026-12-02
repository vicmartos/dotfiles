#!/usr/bin/env bash

# Install Homebrew if needed, then the packages used by the mac Stow profile
# (zsh, bin, git, lazygit, nvim, tmux, tmux-sessionizer). Stow itself is included so
# ./mac can run afterwards. Language servers and formatters are left to Mason.

set -euo pipefail

if ! command -v brew >/dev/null 2>&1; then
  if [[ -x /opt/homebrew/bin/brew ]]; then
    eval "$(/opt/homebrew/bin/brew shellenv bash)"
  elif [[ -x /usr/local/bin/brew ]]; then
    eval "$(/usr/local/bin/brew shellenv bash)"
  else
    echo "Installing Homebrew..."
    NONINTERACTIVE=1 /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
    if [[ -x /opt/homebrew/bin/brew ]]; then
      eval "$(/opt/homebrew/bin/brew shellenv bash)"
    elif [[ -x /usr/local/bin/brew ]]; then
      eval "$(/usr/local/bin/brew shellenv bash)"
    else
      echo "Homebrew install finished, but brew was not found." >&2
      exit 1
    fi
  fi
fi

brew install \
  stow \
  git git-delta gh \
  neovim tree-sitter node ripgrep fd lazygit \
  tmux fzf jq \
  starship zoxide eza zsh-autosuggestions zsh-syntax-highlighting

brew install --cask git-credential-manager
