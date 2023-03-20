shopt -s histappend
shopt -s checkwinsize
HISTTIMEFORMAT="%Y/%m/%d %H:%M:%S  ";
HISTSIZE=2000
HISTIGNORE=ls:history:ps:vmstat:iostat:pwd:exit
FIGNORE=".exe:.bat"
export EDITOR="$(which vim)"
export LC_ALL=en_US.UTF-8
export PATH=/opt/local/bin:/opt/local/sbin:/usr/local/bin:/usr/local/sbin:/usr/bin:/usr/sbin:/bin:/sbin

[[ -f "$HOME/.bash_aliases" ]] && source "$HOME/.bash_aliases"
[[ -f "$HOME/.bash/rc/prompt.bash" ]] && source "$HOME/.bash/rc/prompt.bash"
[[ -f "$HOME/.bash/rc/completion.bash" ]] && source "$HOME/.bash/rc/completion.bash"
[[ -f "$HOME/.bash/rc/ls.bash" ]] && source "$HOME/.bash/rc/ls.bash"
[[ -f "$HOME/.bash/rc/path.bash" ]] && source "$HOME/.bash/rc/path.bash"
[[ -f "$HOME/.bash/rc/direnv.bash" ]] && source "$HOME/.bash/rc/direnv.bash"
[[ -f "$HOME/.bashrc.local" ]] && source "$HOME/.bashrc.local"
