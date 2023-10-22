#!/bin/sh
backup () {
    cp "$1" "$1.bckp"
}
# TODO: accept arbitrary number of files
backup "$1"
