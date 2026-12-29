# Enable the subsequent settings only in interactive sessions
case $- in
  *i*) ;;
    *) return;;
esac

# Auto-start tmux with session restoration
if [[ -z "$TMUX" ]] && command -v tmux >/dev/null; then
  tmux attach || tmux
fi

# Path to your oh-my-bash installation.
export OSH="$HOME/.oh-my-bash"

OSH_THEME="clean"

# If you set OSH_THEME to "random", you can ignore themes you don't like.
# OMB_THEME_RANDOM_IGNORED=("powerbash10k" "wanelo")
# You can also specify the list from which a theme is randomly selected:
# OMB_THEME_RANDOM_CANDIDATES=("font" "powerline-light" "minimal")

# Uncomment the following line to use case-sensitive completion.
# OMB_CASE_SENSITIVE="true"

# Uncomment the following line to disable bi-weekly auto-update checks.
# DISABLE_AUTO_UPDATE="true"

# Uncomment the following line to change how often to auto-update (in days).
# export UPDATE_OSH_DAYS=30

# Uncomment the following line to disable colors in ls.
# DISABLE_LS_COLORS="true"

# Uncomment the following line to disable auto-setting terminal title.
# DISABLE_AUTO_TITLE="true"

# Uncomment the following line to enable command auto-correction.
# ENABLE_CORRECTION="true"

# Uncomment the following line to display red dots whilst waiting for completion.
# COMPLETION_WAITING_DOTS="true"

# Uncomment the following line if you want to disable marking untracked files
# under VCS as dirty. This makes repository status check for large repositories
# much, much faster.
# DISABLE_UNTRACKED_FILES_DIRTY="true"

# Uncomment the following line if you don't want the repository to be considered dirty
# if there are untracked files.
# SCM_GIT_DISABLE_UNTRACKED_DIRTY="true"

# Uncomment the following line if you want to completely ignore the presence
# of untracked files in the repository.
# SCM_GIT_IGNORE_UNTRACKED="true"

OMB_USE_SUDO=true

completions=(
  git
  composer
  ssh
  nvm
)

aliases=(
  general
)

plugins=(
  git
  bashmarks
  npm
  nvm
)

source "$OSH"/oh-my-bash.sh

# fzf: Ctrl+R searches the history, Ctrl+T files, Alt+C folders. Not through the
# oh-my-bash plugin, which needs a newer fzf than Ubuntu 24.04 has.
if fzf --bash >/dev/null 2>&1; then
  eval "$(fzf --bash)"
elif [ -f /usr/share/doc/fzf/examples/key-bindings.bash ]; then
  . /usr/share/doc/fzf/examples/key-bindings.bash
fi

alias tmuxterm="tmux new-session"
alias lg="lazygit"
alias recompile-wm='~/.config/dadwm/scripts/recompile.sh'
[ -f "$HOME/.cargo/env" ] && . "$HOME/.cargo/env"

alias claude-personal='CLAUDE_CONFIG_DIR=~/.claude-personal claude'
alias claude-work='CLAUDE_CONFIG_DIR=~/.claude-work claude'

alias nvim-personal='CLAUDE_CONFIG_DIR=~/.claude-personal nvim'
alias nvim-work='CLAUDE_CONFIG_DIR=~/.claude-work nvim'

# Settings of this machine only, not in the repository
[ -f ~/.bashrc.local ] && . ~/.bashrc.local
