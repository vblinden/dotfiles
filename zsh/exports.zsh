# Directory colors follow the OS appearance (Merino Dark / GrokDay).
# The prompt theme applies them; this covers the case where that ran too early.
if typeset -f grok_apply_theme >/dev/null; then
  grok_apply_theme --force
fi

# History settings.
HISTFILE=$HOME/.zsh_history
HISTSIZE=50000
SAVEHIST=50000

setopt INC_APPEND_HISTORY     # Immediately append to history file
setopt EXTENDED_HISTORY       # Record timestamp in history
setopt HIST_EXPIRE_DUPS_FIRST # Expire duplicate entries first when trimming history
setopt HIST_IGNORE_DUPS       # Don't record an entry that was just recorded again
setopt HIST_IGNORE_ALL_DUPS   # Delete old recorded entry if new entry is a duplicate
setopt HIST_FIND_NO_DUPS      # Do not display a line previously found
setopt HIST_IGNORE_SPACE      # Don't record an entry starting with a space
setopt HIST_SAVE_NO_DUPS      # Don't write duplicate entries in the history file
setopt SHARE_HISTORY          # Share history between all sessions

# Execute commands using history (e.g. !$) immediately
unsetopt HIST_VERIFY

export LANG=en_US.UTF-8
export EDITOR=nvim

# PATH — the one place it is built. Earlier entries win.
# Homebrew first, so its env (MANPATH, etc.) is set up too.
if [[ -x /opt/homebrew/bin/brew ]]; then
  eval "$(/opt/homebrew/bin/brew shellenv)"
elif [[ -x /usr/local/bin/brew ]]; then
  eval "$(/usr/local/bin/brew shellenv)"
elif [[ -x /home/linuxbrew/.linuxbrew/bin/brew ]]; then
  eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv)"
fi

export BUN_INSTALL="$HOME/.bun"

typeset -U path # drop duplicates, keep the first
# (N-/) keeps only directories that exist, so missing tools leave no stale entries.
path=(
  $HOME/.local/bin(N-/)
  $HOME/.grok/bin(N-/)
  $HOME/.opencode/bin(N-/)
  $HOME/.laravel/bin(N-/)
  $HOME/.config/composer/vendor/bin(N-/)
  $HOME/.composer/vendor/bin(N-/)
  $HOME/go/bin(N-/)
  $HOME/.cargo/bin(N-/)
  $path
  # Globally installed bun packages; after Homebrew so brew's bun is the default.
  $BUN_INSTALL/bin(N-/)
  $HOME/.turso(N-/)
)
export PATH

# Prefer bat as the man pager when available
if command -v bat &>/dev/null; then
  export MANPAGER="sh -c 'col -bx | bat -l man -p'"
fi
