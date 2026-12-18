#!/bin/bash

# TODO: warn if some older files get overwritten, add --forced option
export DOTFILES="$HOME/dotfiles"
export XDG_CONFIG_HOME="$HOME/.config"
export TRASH="$HOME/.trash"

# common directories to organize my stuff
mkdir -p "$HOME"/{Blue,Red,Silver}Tide

mkdir -p "$HOME/bin"
mkdir -p "$TRASH"

# preferred apps for various mimetypes
ln -sf "$DOTFILES/mimeapps.list" "$XDG_CONFIG_HOME"
mkdir -p "$XDG_DATA_HOME/applications/"
for f in "$DOTFILES/custom-desktop-entries/"*".desktop"; do
	ln -sf "$f" "$XDG_DATA_HOME/applications/"
done

# X11
rm -rf "$XDG_CONFIG_HOME/X11"
ln -sf "$DOTFILES/X11" "$XDG_CONFIG_HOME"
ln -sf "$DOTFILES/X11/.xinitrc" "$HOME/.xsession" # some environments use .xsession

# i3
rm -rf "$XDG_CONFIG_HOME/i3"
ln -s "$DOTFILES/i3" "$XDG_CONFIG_HOME"

# dmenu
rm -f "$HOME/.cache/dmenu_run"
ln -sf "$DOTFILES/dmenu/dmenu_path" "$HOME/bin"

# git
rm -rf "$XDG_CONFIG_HOME/git"
ln -sf "$DOTFILES/git/" "$XDG_CONFIG_HOME"

# neovim
NEOVIM="$XDG_CONFIG_HOME/nvim"
mkdir -p "$NEOVIM" "$NEOVIM/undo" "$NEOVIM/plugin"
ln -sf "$DOTFILES/nvim/init.lua" "$XDG_CONFIG_HOME/nvim"
ln -sf "$DOTFILES/nvim/config.vim" "$XDG_CONFIG_HOME/nvim"
shopt -s dotglob
for f in "$DOTFILES/neo-vim-common/"*".vim"; do
	if [[ -f "$f" ]]; then
		# files in ~/.config/nvim/plugin are sourced automatically
		ln -sf "$f" "$HOME/.config/nvim/plugin"
	fi
done
shopt -u dotglob

# vim
mkdir -p "$HOME/.vim"
mkdir -p "$HOME/.vim/plugin"
ln -sf "$DOTFILES/vimrc" "$HOME/.vim/vimrc"
# file in ~/.vim/plugin are sourced automatically
# only link bbye.vim for now;
ln -sf "$DOTFILES/neo-vim-common/bbye.vim" "$HOME/.vim/plugin"

# clangd
ln -sf "$DOTFILES/clangd" "$XDG_CONFIG_HOME"

# cmus
mkdir -p "$XDG_CONFIG_HOME/cmus"
ln -sf "$DOTFILES/cmus/rc" "$XDG_CONFIG_HOME/cmus/rc"

# lf
rm -rf "$XDG_CONFIG_HOME/lf"
ln -sf "$DOTFILES/lf" "$XDG_CONFIG_HOME/lf"

# newsboat
mkdir -p "$XDG_CONFIG_HOME/newsboat"
ln -sf "$DOTFILES/newsboat/config" "$XDG_CONFIG_HOME/newsboat"

# conky
rm -rf "$XDG_CONFIG_HOME/conky"
ln -sf "$DOTFILES/conky" "$XDG_CONFIG_HOME"

# mpv
rm -rf "$XDG_CONFIG_HOME/mpv"
ln -sf "$DOTFILES/mpv" "$XDG_CONFIG_HOME"

# polybar
rm -rf "$XDG_CONFIG_HOME/polybar"
ln -s "$DOTFILES/polybar" "$XDG_CONFIG_HOME"
BAT=$(ls /sys/class/power_supply/ | grep BAT)
sed "s/TEMPLATE_BAT/$BAT/" "$XDG_CONFIG_HOME/polybar/config_template.ini" > "$XDG_CONFIG_HOME/polybar/config.ini"


# bash
shopt -s dotglob
for f in "$DOTFILES/bash/"*
do
	if [[ -f "$f" ]]; then
	    ln -sf "$f" "$HOME"
	fi
done
shopt -u dotglob

# inputrc - everything that uses GNU readline
ln -sf "$DOTFILES/inputrc" "$HOME/.inputrc"

# dunst - desktop notifications
mkdir -p "$XDG_CONFIG_HOME/dunst"
ln -sf "$DOTFILES/dunst/dunstrc" "$XDG_CONFIG_HOME/dunst"

# w3m
mkdir -p "$HOME/.w3m"
ln -sf "$DOTFILES/w3m/config" "$HOME/.w3m"
ln -sf "$DOTFILES/w3m/keymap" "$HOME/.w3m"
ln -sf "$DOTFILES/w3m/siteconf" "$HOME/.w3m"
ln -sf "$DOTFILES/w3m/search-page.html" "$HOME/.w3m/homepage.html"
ln -sf "$DOTFILES/w3m/cgi-bin" "$HOME/.w3m/cgi-bin"

# tmux
TMUX_VERSION="$(tmux -V | cut -d ' ' -f 2 | head -c3)"
echo "tmux: v $TMUX_VERSION"
if [[ "$TMUX_VERSION" < "3.1" ]]
then
    echo "tmux: linking conf file"
    ln -sf "$DOTFILES/tmux/tmux.conf" "$HOME/.tmux.conf"
else
    echo "tmux: linking folder"
    ln -sf "$DOTFILES/tmux" "$XDG_CONFIG_HOME"
fi

# yt-dlp
mkdir -p "$XDG_CONFIG_HOME/yt-dlp"
ln -sf "$DOTFILES/yt-dlp/config" "$XDG_CONFIG_HOME/yt-dlp"

# zathura
mkdir -p "$XDG_CONFIG_HOME/zathura"
ln -sf "$DOTFILES/zathura/zathurarc" "$XDG_CONFIG_HOME/zathura"

# TODO: select .sh files with wildcard at once
# misc scripts
ln -sf "$DOTFILES/bash/scripts/path.sh" "$HOME/bin/path"
ln -sf "$DOTFILES/bash/scripts/cl.sh" "$HOME/bin/cl"
ln -sf "$DOTFILES/bash/scripts/backup.sh" "$HOME/bin/backup"
ln -sf "$DOTFILES/bash/scripts/passmenu" "$HOME/bin/passmenu"
ln -sf "$DOTFILES/bash/scripts/mountAsUser.sh" "$HOME/bin/mountAsUser"
ln -sf "$DOTFILES/bash/scripts/review.sh" "$HOME/bin/review"
ln -sf "$DOTFILES/scripts/bcdl.py" "$HOME/bin/bcdl"
ln -sf "$DOTFILES/scripts/google" "$HOME/bin/google"
ln -sf "$DOTFILES/scripts/duck" "$HOME/bin/duck"
ln -sf "$DOTFILES/scripts/vim-in-new-terminal.sh" "$HOME/bin/vim-in-new-terminal"
ln -sf "$DOTFILES/conky/conky_start" "$HOME/bin/conky_start"

# urxvt extensions
mkdir -p "$HOME/.urxvt"
rm -rf "$HOME/.urxvt/ext"
ln -sf "$DOTFILES/urxvt/ext" "$HOME/.urxvt/ext"

# python
mkdir -p "$XDG_CONFIG_HOME/ruff"
ln -sf "$DOTFILES/python/ruff.toml" "$XDG_CONFIG_HOME/ruff"
mkdir -p "$HOME/.ipython/profile_default/"
ln -sf "$DOTFILES/python/ipython_config.py" "$HOME/.ipython/profile_default/"

# Wallpapers
mkdir -p "$HOME/Pictures"
ln -sf "$DOTFILES/Wallpapers" "$HOME/Pictures/"

if [ -f "$DOTFILES/Private/install.sh" ]
then
    cd "$DOTFILES/Private" && ./install.sh
fi
