#!/bin/bash

# Terminate already running bar instances
killall -q polybar
# If all your bars have ipc enabled, you can also use
# polybar-msg cmd quit

# read dpi from xrdb
POLYBAR_DPI=$(xrdb -query | awk '$1 == "Xft.dpi:" { print $2; exit }')
export POLYBAR_DPI="${POLYBAR_DPI:-96}"

polybar example 2>&1 | tee -a /tmp/polybar.log & disown

echo "Polybar launched..."
