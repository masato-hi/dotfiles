#!/bin/bash

alias ll='ls -l'
alias la='ls -A'
alias df='df -h'
alias du='du -h'
alias sudo='sudo -H'

[[ -n "$(which gsed)" ]] && alias sed='gsed'
[[ -n "$(which gawk)" ]] && alias gawk='gawk'
[[ -n "$(which gfind)" ]] && alias find='gfind'

[[ ! "$(uname)" == "Linux" ]] && alias ls='ls -GF'

[[ -n "$(which xdg-open)" ]] && alias open='xdg-open'

if [ -x /usr/bin/dircolors ]; then
    if [ -r ~/.dircolors ]; then
      eval "$(dircolors -b ~/.dircolors)"
    else
      eval "$(dircolors -b)"
    fi
    alias ls='ls --color=auto'
    alias grep='grep --color=auto'
    alias fgrep='fgrep --color=auto'
    alias egrep='egrep --color=auto'
fi

alias git-diff="git diff --word-diff-regex='\\w+|[^[:space:]]'"
alias git-graph="git log --graph --date=iso --all --pretty=format:'%h %Cgreen%ad %Cblue%cn %Creset%s %Cred%d'"
