#!/usr/bin/env bash

if [ -f /etc/bash_completion ] && ! shopt -oq posix; then
    source /etc/bash_completion
fi

# shellcheck disable=SC1091
[[ -n "$(type -P brew)" ]] && [[ -f "$(brew --prefix)/etc/bash_completion" ]] && source "$(brew --prefix)/etc/bash_completion"

[[ -z "$BASH_COMPLETION_DIR" && -z "$BASH_COMPLETION_COMPAT_DIR" && "${#BASH_COMPLETION_VERSINFO[@]}" -eq 0 ]] && return
