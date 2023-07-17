alias hoot="aplay /hoot-hoot.wav"

alias ?=duck
alias ??=google

alias ta="tmux attach"

alias gs="git status"
alias gc="git commit"
alias ga="git add"
alias gd="git diff"
alias gl="git log"

alias ytdl_audiobook='yt-dlp -x --audio-format mp3'
if [[ "$HOSTNAME" == VARN ]]
then
    alias ssc_connect='ssh -l bio001 192.168.218.10'
fi
