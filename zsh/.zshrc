# ~/.zshrc: interactive shell configuration.
# Environment variables and PATH live in ~/.zshenv and ~/.zprofile.

export EDITOR='nvim'
export VISUAL='nvim'

# --- History ---------------------------------------------------------------
HISTFILE="$HOME/.zsh_history"
HISTSIZE=50000
SAVEHIST=50000
setopt HIST_IGNORE_ALL_DUPS HIST_REDUCE_BLANKS HIST_IGNORE_SPACE
setopt SHARE_HISTORY INC_APPEND_HISTORY

# --- Shell options ---------------------------------------------------------
setopt AUTO_CD AUTO_PUSHD PUSHD_IGNORE_DUPS PUSHD_SILENT
setopt INTERACTIVE_COMMENTS

# --- Completion ------------------------------------------------------------
# Rebuild the completion dump at most once a day; otherwise trust the cache.
autoload -Uz compinit
_zcompdump=${ZDOTDIR:-$HOME}/.zcompdump
_zcompdump_stale=( $_zcompdump(N.mh+24) ) # non-empty when older than 24h
if [[ -s $_zcompdump ]] && (( ! ${#_zcompdump_stale} )); then
  compinit -C -d "$_zcompdump"
else
  compinit -d "$_zcompdump"
fi
unset _zcompdump _zcompdump_stale
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}' # case-insensitive
zstyle ':completion:*' menu select
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"

# --- Key bindings ----------------------------------------------------------
bindkey -e # emacs-style line editing; use `bindkey -v` for vi mode
# Edit the current command line in $EDITOR (nvim)
autoload -Uz edit-command-line
zle -N edit-command-line
bindkey '^X^E' edit-command-line

# --- Aliases ---------------------------------------------------------------
alias lg=lazygit
# Inside Orca, layer the overlay that opens files in Orca tabs
if [[ ${TERM_PROGRAM-} == Orca && -f $HOME/.config/lazygit/orca.yml ]]; then
  alias lg='lazygit -ucf "$HOME/.config/lazygit/config.yml,$HOME/.config/lazygit/orca.yml"'
fi
alias t=tmux-sessionizer
alias hw=herdr-workspacer
alias ls=eza
alias v=nvim

# --- Tools -----------------------------------------------------------------
# fzf: Ctrl-R history, Ctrl-T files, Alt-C directories
(( $+commands[fzf] )) && source <(fzf --zsh)

# zoxide: `--cmd cd` makes `cd` itself smart (plus `cdi` for interactive)
(( $+commands[zoxide] )) && eval "$(zoxide init zsh --cmd cd)"

# Prompt
(( $+commands[starship] )) && eval "$(starship init zsh)"

# --- Plugins (installed via brew on macOS, pacman on Arch) -----------------
_zsh_plugin_dirs=(
  /opt/homebrew/share
  /usr/share/zsh/plugins
)
_zsh_load_plugin() {
  local dir file
  for dir in $_zsh_plugin_dirs; do
    for file in "$dir/$1/$1.zsh" "$dir/$1/$1.plugin.zsh"; do
      [[ -r $file ]] && { source "$file"; return 0; }
    done
  done
  return 1
}
_zsh_load_plugin zsh-autosuggestions
# Must be sourced last
_zsh_load_plugin zsh-syntax-highlighting
unset _zsh_plugin_dirs
unfunction _zsh_load_plugin

# --- Machine-specific overrides (not tracked) ------------------------------
[[ -r ~/.zshrc.local ]] && source ~/.zshrc.local
