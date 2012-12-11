#!/bin/sh

# include
INSTALLER_DIR=`echo $(cd $(dirname $0) && pwd)`
DEFINE_PATH=$INSTALLER_DIR/../define.sh
. $DEFINE_PATH

cd $INSTALLER_DIR

for dotfile in `ls . | grep -v install.sh`; do
  target="."$dotfile
  TARGET_PATH="$HOME/$target" 
  if [ -e "$TARGET_PATH" ]; then
    rm -rf "$BACKUPS_DIR/$target"
    cp -rf "$TARGET_PATH" "$BACKUPS_DIR/$target"
    rm -f "$TARGET_PATH"
  fi
  ln -s "$INSTALLER_DIR/$dotfile" "$HOME/$target"
done


