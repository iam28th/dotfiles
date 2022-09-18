source "$XDG_CONFIG_HOME/zsh/aliases"

setopt AUTO_PARAM_SLASH

# globbing expressions with no match will be left as is
setopt +o nomatch
# unsetopt CASE_GLOB
setopt NO_HUP


# -------------
# Autocomletion
# -------------
autoload -Uz compinit; compinit
# autocomplete hidden files
_comp_options+=(globdots)
source ~/dotfiles/zsh/external/completion.zsh

# to autoload everything from external folder
# i.e. anything that was not written by myself...
fpath=($ZDOTDIR/external $fpath)
# run selected command with one Enter
zmodload -i zsh/complist
bindkey -M menuselect '^M' .accept-line


# -------------
# Custom promtp
# -------------
autoload -Uz prompt_purification_setup; prompt_purification_setup 


# ---------------
# Directory stack
# ---------------
# push current directory visited atop the stack
setopt AUTO_PUSHD
# do not store duplicate directories in the stuck
setopt PUSHD_IGNORE_DUPS
# do not print the stack after push/pop
setopt PUSHD_SILENT

# Vim input hotkeys
bindkey -v
export KEYTIMEOUT=1  # faster transition between modes
# cursor to indicate mode
autoload -Uz cursor_mode && cursor_mode
bindkey \^U backward-kill-line
bindkey \^W backward-kill-word
# Vim-style autocomplete
bindkey -M menuselect 'h' vi-backward-char
bindkey -M menuselect 'j' vi-down-line-or-history
bindkey -M menuselect 'k' vi-up-line-or-history
bindkey -M menuselect 'l' vi-forward-char


# edit commands with neovim...
autoload -Uz edit-command-line
zle -N edit-command-line
bindkey -M vicmd v edit-command-line

# automatically start i3
if [ "$(tty)" = "/dev/tty1" ];
then 
    pgrep i3 || exec startx "$XDG_CONFIG_HOME/X11/.xinitrc"
fi

LFCD="$DOTFILES/lf/lfcd.sh"
if [ -f "$LFCD" ]; then
    source "$LFCD"
fi
bindkey -s '^o' 'lfcd\n'  # zsh


# syntax highlightning - must be at the end
source /usr/share/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
