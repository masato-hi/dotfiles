
[[ -d "$HOME/.nodenv/bin" ]] && export PATH="$HOME/.nodenv/bin:$PATH"
[[ -n "$(which nodenv)" ]] && eval "$(nodenv init -)"
