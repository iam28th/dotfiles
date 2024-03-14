# ~/.profile: executed by the command interpreter for login shells.
# This file is not read by bash(1), if ~/.bash_profile or ~/.bash_login
# exists.
# see /usr/share/doc/bash/examples/startup-files for examples.
# the files are located in the bash-doc package.

# the default umask is set in /etc/profile; for setting the umask
# for ssh logins, install and configure the libpam-umask package.
#umask 022

# if running bash
if [ -n "$BASH_VERSION" ]; then
    # include .bashrc if it exists
    if [ -f "$HOME/.bashrc" ]; then
	. "$HOME/.bashrc"
    fi
fi

# set PATH so it includes user's private bin if it exists
if [ -d "$HOME/bin" ] ; then
    PATH="$HOME/bin:$PATH"
fi

# set PATH so it includes user's private bin if it exists
if [ -d "$HOME/.local/bin" ] ; then
    PATH="$HOME/.local/bin:$PATH"
fi

export LD_LIBRARY_PATH="$LD_LIBRARY_PATH:/usr/local/lib"
export XDG_CONFIG_HOME="$HOME/.config"
export DOTFILES="$HOME/dotfiles"
export EDITOR=vim

sra_path="$HOME/bin/sratoolkit/bin"
if [ -d "$sra_path" ] ; then
    PATH="$PATH:$sra_path"
fi

if [ -d "/home/iam28th/.local/bin" ] ; then
    PATH="$PATH:/home/iam28th/.local/bin"
fi

if [ -f ~/dotfiles/bash/scripts/git-completion.bash ]; then
  . ~/dotfiles/bash/scripts/git-completion.bash
fi

# for `pipx`
export PATH="$PATH:/home/iam28th/.local/bin"
