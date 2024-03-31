urxvtd -o -q -f

warpd

# xrdb "$HOME/.config/X11/.Xresources"
xrdb -merge "$HOME/.config/X11/.Xresources"

setxkbmap -option 'caps:ctrl_modifier'; xcape -e 'Caps_Lock=Escape' &
setxkbmap -layout 'us,ru' -option 'grp:win_space_toggle'

wal -R -n

# must always be at the end of the config
exec i3
