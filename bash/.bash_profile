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
if [ -d "$HOME/.local/bin" ] ; then
    PATH="$HOME/.local/bin:$PATH"
fi

export LD_LIBRARY_PATH="$LD_LIBRARY_PATH:/usr/local/lib"

# variables used by default by make; they need to be set to empty,
# otherwise make --warn-undefined-variables will complain about their usage in implicit rules
export CFLAGS=
export CPPFLAGS=
export CXXFLAGS=
export LDFLAGS=
export LDLIBS=
export LOADLIBES=
export TARGET_ARCH=

export XDG_CONFIG_HOME="$HOME/.config"
export XDG_DATA_HOME="$HOME/.local/share"

export DOTFILES="$HOME/dotfiles"

export TRASH="$HOME/.trash"

export ADB=$(which adb 2> /dev/null)
export EDITOR=vim
export MANPAGER="vim +MANPAGER --not-a-term -"

export TEXTBROWSER='w3m'

# homepage for w3m
if [[ -f "$HOME/.w3m/homepage.html" ]]; then
	export WWW_HOME="$HOME/.w3m/homepage.html"
else
	export WWW_HOME="https://lite.duckduckgo.com/lite/"
fi

export SOURCE_LANG='ru' # default source language to for 'trans' cli

# ditch 'modern' python 3.13 REPL without .inputrc support
export PYTHON_BASIC_REPL=1

# ignore these executable for tab-completion and PATH search
export EXECIGNORE=\
"*/rist2rist:"\
"*/ristreceiver:"\
"*/ristsender:"\
"*/ristsrppasswd:"\
"*/risttunnel"

export BASH_PROFILE_SOURCED=1
