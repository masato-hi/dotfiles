HISTTIMEFORMAT="%Y/%m/%d %H:%M:%S  ";
HISTSIZE=2000
HISTIGNORE=ls:history:ps:vmstat:iostat:pwd:exit
FIGNORE=".exe:.bat"
export EDITOR="$(which vim)"

[[ -f "$HOME/.profile" ]] && source "$HOME/.profile"
[[ -n "$PS1" ]] && [[ -f "$HOME/.bashrc" ]] && source "$HOME/.bashrc"
