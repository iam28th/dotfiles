#!/bin/bash

# TODO: accept from stdin
if xsel -h > /dev/null; then
	echo $* | xsel -b
else
	echo $* | xclip -sel c
fi
