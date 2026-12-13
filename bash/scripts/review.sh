#!/bin/bash
if (($#)); then
	cmd=":Git difftool -y"
	for arg in "$@"; do
		cmd+=" $arg"
	done
	exec vim -c "$cmd"
fi
exec vim -c ':Git difftool -y'