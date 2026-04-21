#!/bin/bash
set -e

SRC_DIR=~/src/fancy_tools

add_if_missing() {
    grep -qF "$1" ~/.bashrc || echo "$1" >> ~/.bashrc
}

echo "backup bashrc"
cp ~/.bashrc ~/.bashrc.bak_$(date +%s)

mkdir -p ~/src

if [ ! -d "$SRC_DIR" ]; then
    cp -r . "$SRC_DIR"
fi

add_if_missing "source ~/src/fancy_tools/.aliases"
add_if_missing "source ~/src/fancy_tools/fancy_functions.sh"
add_if_missing "export PATH=\$PATH:~/bin"

echo "install OK"
