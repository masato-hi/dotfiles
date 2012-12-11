#!/bin/sh

# include
. `echo $(cd $(dirname $0) && pwd)/define.sh`

# change directory to cloned dotfiles directory.
cd $DOTFILES_DIR

# find dotfiles installer
for installer in `find . -mindepth 2 -name 'install.sh'`; do
  echo $installer
  sh $installer
done

# change directory pre
cd $ORIGINALLY_DIR

