# sync env vars with systemd (fixes brave's issues with file picker)
systemctl --user import-environment DISPLAY XAUTHORITY
dbus-update-activation-environment --systemd DISPLAY XAUTHORITY

urxvtd -o -q -f

warpd

xrdb -merge "$HOME/.config/X11/.Xresources"
# source a file with laptop-specific configuration such as dpi, if we have it
if [[ -f ~/.Xresources.local ]]; then
    xrdb -merge ~/.Xresources.local
fi

setxkbmap -layout 'us,ru' -option 'grp:win_space_toggle,grp_led:none,ctrl:nocaps'
xcape -e 'Control_L=Escape'

# export script from arandr if it exists (in case default screen layout doesn't fit)
[ -f "$HOME/.screenlayout/layout.sh" ] && . "$HOME/.screenlayout/layout.sh"

# must always be at the end of the config
exec i3
