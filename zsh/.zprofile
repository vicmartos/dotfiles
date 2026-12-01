# ~/.zprofile: login shell setup (PATH and tool environments).
# On macOS /etc/zprofile runs path_helper before this file, so PATH set here
# is not reordered afterwards (unlike ~/.zshenv).

# Keep PATH entries unique
typeset -U path PATH

# Homebrew (provides PATH, MANPATH, FPATH for completions)
if [[ -x /opt/homebrew/bin/brew ]]; then
  eval "$(/opt/homebrew/bin/brew shellenv zsh)"
fi

# .NET
export DOTNET_ROOT="$HOME/.dotnet"
path=(
  "$HOME/.dotnet"
  $path
  "$HOME/.dotnet/tools"
  "$HOME/.dotnetup"
  "$HOME/.local/share/dotnetup/dotnet"
)

# dotnetup: begin
if [[ -x "$HOME/.dotnetup/dotnetup" ]]; then
  eval "$("$HOME/.dotnetup/dotnetup" env script --shell zsh --dotnet --dotnetup)"
fi
# dotnetup: end

# User binaries
path=(
  "$HOME/.local/bin"
  "$HOME/.local/tmux-sessionizer"
  $path
)

export PATH
