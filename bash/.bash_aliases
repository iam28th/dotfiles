alias hoot="paplay ~/dotfiles/misc/hoot.wav"
alias nightride='vlc --intf ncurses "https://stream.nightride.fm/nightride.m4a"'
# TODO: use env.var
alias del="mv -t ~/.trash"

alias shutdown="sudo shutdown"
alias reboot="sudo reboot"

alias info="info --vi-keys"

alias ?=duck
alias ??=google

alias tm="tmux"
alias tmu="tmux"
alias ta="tmux attach"

alias g="git status"
alias gs="git status"
alias gc="git commit"
alias ga="git add"
alias gp="git push"
alias gpom="git push origin master"
alias gapp="find . -name '*.cpp' -or -name '*.h' -or -name '*.c' | xargs git add"  # add all files in c++ project
alias gapy="find . -name '*.py' | xargs git add"  # add all files in python project
alias gd="git diff"
alias gdt="git difftool"
alias gmt="git mergetool"
alias gb="git branch -vv"
alias gl="git log --oneline"
alias gdesc='git describe --tag'
alias gcb='git checkout -'

alias gcc_flags="readelf -p .GCC.command.line"
alias vtune="/opt/intel/oneapi/vtune/2024.0/bin64/vtune"

alias make="make --warn-undefined-variables"

alias startx='startx ~/.config/X11/.xinitrc'

# TODO as yt-dlp presetts
alias yt_audio='yt-dlp --remote-components ejs:github -x --audio-format mp3'
alias yt_video='yt-dlp --remote-components ejs:github -f "bv*[height<=720][vcodec^=avc1]+ba[acodec^=mp4a]/best[height<=720]"'

if [[ "$HOSTNAME" == VARN3 ]]
then
    check_ipython()
    {
        python_prefix=$(python <<< 'import sys; print(sys.prefix.split("/")[-1])')
        if [[ $python_prefix == usr ]]
        then
            source $HOME/BlueTide/ed/bin/activate
        fi
        ipython
    }
    alias ipython=check_ipython
fi

# ========================================
# "original" aliases from ubuntu(?) bashrc
# ========================================

# some more ls aliases
alias ll='ls -alF'
alias la='ls -A'
alias l='ls -CF'

# enable color support of ls and also add handy aliases
if [ -x /usr/bin/dircolors ]; then
    test -r ~/.dircolors && eval "$(dircolors -b ~/.dircolors)" || eval "$(dircolors -b)"
    alias ls='ls --color=auto'
    #alias dir='dir --color=auto'
    #alias vdir='vdir --color=auto'

    alias grep='grep --color=auto'
    alias fgrep='fgrep --color=auto'
    alias egrep='egrep --color=auto'
fi

# Add an "alert" alias for long running commands.  Use like so:
#   sleep 10; alert
alias alert='notify-send --urgency=low -i "$([ $? = 0 ] && echo terminal || echo error)" "$(history|tail -n1|sed -e '\''s/^\s*[0-9]\+\s*//;s/[;&|]\s*alert$//'\'')"'
