#!/bin/sh
backup () {
    cp "$1" -r "$1.bckp"
}
# TODO: accept arbitrary number of files
for a in "${@%/}"
do
    backup "$a"
done
