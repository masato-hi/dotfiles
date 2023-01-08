
[[ -d "$HOME/.pyenv/bin" ]] && export PATH="$HOME/.pyenv/bin:$PATH"

if [ -n "$(which pyenv)" ]; then
    eval "$(pyenv init -)"
    if [ -d "$(pyenv root)/plugins/pyenv-virtualenv" ];then
        eval "$(pyenv virtualenv-init -)"
    fi
fi