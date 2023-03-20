
[[ -d "/opt/homebrew/bin/" ]] && export PATH="/opt/homebrew/bin/:$PATH"
[[ -n "$(which brew)" ]] && eval "$(brew shellenv)"
