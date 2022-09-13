urxvtd -o -q -f

setxkbmap -option 'caps:ctrl_modifier'; xcape -e 'Caps_Lock=Escape' &
setxkbmap -layout 'us,ru' -option 'grp:win_space_toggle'

xrdb -merge "$HOME/.config/X11/.Xresources"
# must always be at the end of the config
exec i3  
