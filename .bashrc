#!/bin/bash

shopt -s histappend
shopt -s checkwinsize
HISTTIMEFORMAT="%Y/%m/%d %H:%M:%S  ";
HISTSIZE=2000
HISTIGNORE=ls:history:ps:vmstat:iostat:pwd:exit
FIGNORE=".exe:.bat"
EDITOR="$(which vim)"
export HISTTIMEFORMAT
export HISTSIZE
export HISTIGNORE
export FIGNORE
export EDITOR
export LC_ALL=en_US.UTF-8
export PATH=/opt/local/bin:/opt/local/sbin:/usr/local/bin:/usr/local/sbin:/usr/bin:/usr/sbin:/bin:/sbin

[[ -f "$HOME/.bash_aliases" ]] && source "$HOME/.bash_aliases"
[[ -f "$HOME/.bash/rc/history.bash" ]] && source "$HOME/.bash/rc/history.bash"
[[ -f "$HOME/.bash/rc/homebrew.bash" ]] && source "$HOME/.bash/rc/homebrew.bash"
[[ -f "$HOME/.bash/rc/prompt.bash" ]] && source "$HOME/.bash/rc/prompt.bash"
[[ -f "$HOME/.bash/rc/completion.bash" ]] && source "$HOME/.bash/rc/completion.bash"
[[ -f "$HOME/.bash/rc/ls.bash" ]] && source "$HOME/.bash/rc/ls.bash"
[[ -f "$HOME/.bash/rc/path.bash" ]] && source "$HOME/.bash/rc/path.bash"
[[ -f "$HOME/.bash/rc/direnv.bash" ]] && source "$HOME/.bash/rc/direnv.bash"
# shellcheck disable=SC1091
[[ -f "$HOME/.bashrc.local" ]] && source "$HOME/.bashrc.local"
