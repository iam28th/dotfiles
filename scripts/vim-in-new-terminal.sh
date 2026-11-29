#!/bin/bash

exec urxvt -e bash -ic 'vim "$@"' bash "$@"

# TODO: manage desktop files and mime-types
#
# inteded to be used with a desktop file:
# [Desktop Entry]
# Name=Terminal Vim
# Exec=vim-in-new-terminal %F
# Type=Application
# Terminal=false
# NoDisplay=true
# MimeType=text/markdown;text/x-markdown;text/plain;
