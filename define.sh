#!/bin/sh

BACKUPS_DIR="$HOME/.backups/mapoyon-dotfiles" 
DOTFILES_DIR=`echo $(cd $(dirname $0) && pwd)/`
ORIGINALLY_DIR=`pwd`

# make backups dir
if [ ! -d "$BACKUPS_DIR" ]; then
  mkdir -p "$BACKUPS_DIR"
fi

