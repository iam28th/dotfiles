# for dotfiles
export XDG_CONFIG_HOME="$HOME/.config"

# for specific data...
export XDG_DATA_HOME="$XDG_CONFIG_HOME/local/share"

# for cached files..
export XDG_CACHE_HOME="$XDG_CONFIG_HOME/cache"

export EDITOR="nvim"  # defines editor for small tasks
export VISUAL="nvim"  # defines editor for large tasks

# determines location of Zsh config
export ZDOTDIR="$XDG_CONFIG_HOME/zsh"

export HISTFILE="$ZDOTDIR/.zhistory"  # history file
export HISTSIZE=10000  # max. events for interntal history
export SAVEHIST=10000  # max. events in history file

export DOTFILES="$HOME/dotfiles"

export PATH="$HOME/bin:$PATH"
