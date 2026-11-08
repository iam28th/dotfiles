#!/bin/sh
# usage: mountAsUser [mount options] DEVICE DIR
#
# (script will ask for for sudo passowrd)

if [ "$#" -lt 2 ]; then
	echo "usage: mountAsUser [mount options] DEVICE DIR" >&2
	exit 1
fi

exec sudo mount -o "uid=$(id -u),gid=$(id -g)" "$@"
