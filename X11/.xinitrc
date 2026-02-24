urxvtd -o -q -f

warpd

# xrdb "$HOME/.config/X11/.Xresources"
xrdb -merge "$HOME/.config/X11/.Xresources"

[ -f .screenlayout/layout.sh ] && .screenlayout/layout.sh

setxkbmap -option 'caps:ctrl_modifier'; xcape -e 'Caps_Lock=Escape' &
setxkbmap -layout 'us,ru' -option 'grp:win_space_toggle'

# must always be at the end of the config
exec i3
