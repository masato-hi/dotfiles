#!/bin/sh

BACKUPS_DIR="$HOME/.backups/masato-hi-dotfiles"
DOTFILES_DIR=`echo $(cd $(dirname $0) && pwd)/`
ORIGINALLY_DIR=`pwd`

# make backups dir
if [ ! -d "$BACKUPS_DIR" ]; then
  mkdir -p "$BACKUPS_DIR"
fi

