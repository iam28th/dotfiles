alias hoot="aplay ~/dotfiles/misc/hoot.wav"
alias nightride='vlc --intf ncurses "https://stream.nightride.fm/nightride.m4a"'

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
alias gapp="find . -name '*.cpp' -or -name '*.h' -or -name '*.c' | xargs git add"  # add all files in c++ project
alias gapy="find . -name '*.py' | xargs git add"  # add all files in python project
alias gd="git diff"
alias gdt="git difftool"
alias gmt="git mergetool"
alias gb="git branch"
alias gl="git log --oneline"
alias gdesc='git describe --tag'
alias gcb='git checkout -'

alias gcc_flags="readelf -p .GCC.command.line"
alias vtune="/opt/intel/oneapi/vtune/2024.0/bin64/vtune"

alias startx='startx ~/.config/X11/.xinitrc'

alias ytdl_audiobook='yt-dlp -x --audio-format mp3'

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
