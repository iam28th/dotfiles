#!/bin/bash

# nvim
mkdir -p "$XDG_CONFIG_HOME/nvim"
mkdir -p "$XDG_CONFIG_HOME/nvim/undo"
ln -sf "$DOTFILES/nvim/init.vim" "$XDG_CONFIG_HOME/nvim"

# X11
rm -rf "$XDG_CONFIG_HOME/X11"
ln -sf "$DOTFILES/X11" "$XDG_CONFIG_HOME"

# i3
rm -rf "$XDG_CONFIG_HOME/i3"
ln -s "$DOTFILES/i3" "$XDG_CONFIG_HOME"

# conky
rm -rf "$XDG_CONFIG_HOME/conky"
ln -sf "$DOTFILES/conky" "$XDG_CONFIG_HOME"

# polybar
rm -rf "$XDG_CONFIG_HOME/polybar"
ln -s "$DOTFILES/polybar" "$XDG_CONFIG_HOME"

# zsh
mkdir -p "$XDG_CONFIG_HOME/zsh"
ln -sf "$DOTFILES/zsh/.zshenv" "$HOME" 
ln -sf "$DOTFILES/zsh/.zshrc" "$XDG_CONFIG_HOME/zsh" 
# zsh aliases
ln -sf "$DOTFILES/zsh/aliases" "$XDG_CONFIG_HOME/zsh"
# ln -sf "$DOTFILES/zsh/aliases" "$XDG_CONFIG_HOME/zsh/aliases"
rm -rf "$XDG_CONFIG_HOME/zsh/external"
ln -sf "$DOTFILES/zsh/external" "$XDG_CONFIG_HOME/zsh"

# fonts
mkdir -p "$XDG_DATA_HOME"
cp -rf "$DOTFILES/fonts" "$XDG_DATA_HOME"

# dunst - desktop notifications
mkdir -p "$XDG_CONFIG_HOME/dunst"
ln -sf "$DOTFILES/dunst/dunstrc" "$XDG_CONFIG_HOME/dunst"

# tmux
mkdir -p "$XDG_CONFIG_HOME/tmux"
ln -sf "$DOTFILES/tmux/tmux.conf" "$XDG_CONFIG_HOME/tmux"

# yt-dlp
mkdir -p "$XDG_CONFIG_HOME/yt-dlp"
ln -sf "$DOTFILES/yt-dlp/config" "$XDG_CONFIG_HOME/yt-dlp"

# zathura
mkdir -p "$XDG_CONFIG_HOME/zathura"
ln -sf "$DOTFILES/zathura/zathurarc" "$XDG_CONFIG_HOME/zathura"

# # urxvt extensions
# rm -rf "$HOME/.urxvt/ext"
# ln -sf "$DOTFILES/urxvt/ext" "$HOME/.urxvt/ext" 
