#!/usr/bin/env bash

[[ -z "$PS1" ]] && return

__BASH_PROMPT_FG_BLACK="\[$(tput setaf 0)\]"
__BASH_PROMPT_FG_RED="\[$(tput setaf 1)\]"
__BASH_PROMPT_FG_GREEN="\[$(tput setaf 2)\]"
__BASH_PROMPT_FG_YELLOW="\[$(tput setaf 3)\]"
__BASH_PROMPT_FG_BLUE="\[$(tput setaf 4)\]"
__BASH_PROMPT_FG_MAGENTA="\[$(tput setaf 5)\]"
__BASH_PROMPT_FG_CYAN="\[$(tput setaf 6)\]"
__BASH_PROMPT_FG_WHITE="\[$(tput setaf 7)\]"
__BASH_PROMPT_FG_LRED="\[$(tput setaf 9)\]"
__BASH_PROMPT_FG_LGREEN="\[$(tput setaf 10)\]"
__BASH_PROMPT_FG_LYELLOW="\[$(tput setaf 11)\]"
__BASH_PROMPT_FG_LBLUE="\[$(tput setaf 12)\]"
__BASH_PROMPT_FG_LMAGENTA="\[$(tput setaf 13)\]"
__BASH_PROMPT_FG_LCYAN="\[$(tput setaf 14)\]"
__BASH_PROMPT_FG_LWHITE="\[$(tput setaf 15)\]"

__BASH_PROMPT_BOLD="\[$(tput bold)\]"
__BASH_PROMPT_UNDERLINED="\[$(tput smul)\]"
__BASH_PROMPT_RESET="\[$(tput sgr0)\]"
__BASH_PROMPT_SPACE=" "


[[ -z "$debian_chroot" ]] && [[ -r /etc/debian_chroot ]] && debian_chroot=$(cat /etc/debian_chroot)

case "$TERM" in
     screen*)
         if [[ -z "$STY" ]]; then
             __set_screen_title='\[\033k[\h]\033\134\]'
         else
             __set_screen_title='\[\033k\033\134\033k\W\033\134\]'
         fi
         ;;
esac

__BASH_PROMPT_PREFIX=$(printf "%s%s%s%s%s%s%s" \
"${__set_screen_title}" \
"\[\e]0;\u@\h: \w\a\]" \
"${debian_chroot:+($debian_chroot)}" \
"$__BASH_PROMPT_FG_LGREEN\u$__BASH_PROMPT_FG_LWHITE@$__BASH_PROMPT_FG_LMAGENTA\h" \
"${__BASH_PROMPT_FG_CYAN}[\t]" \
"$__BASH_PROMPT_FG_GREEN:$__BASH_PROMPT_UNDERLINED\w$__BASH_PROMPT_RESET" \
"$__BASH_PROMPT_SPACE" \
)


__BASH_PROMPT_INTERFIX=''

if [ -f "$HOME/.local/share/bash-completion/completions/git-prompt.sh" ]; then
    source "$HOME/.local/share/bash-completion/completions/git-prompt.sh"
    export GIT_PS1_SHOWDIRTYSTATE=1
    __BASH_PROMPT_INTERFIX="$__BASH_PROMPT_INTERFIX$__BASH_PROMPT_FG_RED\$(__git_ps1 \"(%s)\")$__BASH_PROMPT_RESET"
fi

# python virtualenv
function __virtualenv_ps1() {
    [[ -n "$VIRTUAL_ENV" ]] && echo "(+ $(basename "$VIRTUAL_ENV"))"
}

__BASH_PROMPT_INTERFIX="$__BASH_PROMPT_INTERFIX$__BASH_PROMPT_FG_GREEN\$(__virtualenv_ps1)$__BASH_PROMPT_RESET"

__BASH_PROMPT_SUFFIX="$__BASH_PROMPT_FG_LMAGENTA\$$__BASH_PROMPT_SPACE$__BASH_PROMPT_RESET"

export PS1="$__BASH_PROMPT_PREFIX$__BASH_PROMPT_INTERFIX$__BASH_PROMPT_SUFFIX"

# 直前の出力が改行で終わっていない場合に、プロンプトを次の行へ送る（zsh の PROMPT_SP 相当）。
__prompt_sp() {
    local status=$?
    printf '%*s\r' "${COLUMNS:-80}" ''
    return "$status"
}

if [[ "$(declare -p PROMPT_COMMAND 2>/dev/null)" == "declare -a"* ]]; then
    PROMPT_COMMAND=("__prompt_sp" "${PROMPT_COMMAND[@]}")
else
    # shellcheck disable=SC2178,SC2128
    PROMPT_COMMAND="__prompt_sp${PROMPT_COMMAND:+;$PROMPT_COMMAND}"
fi
