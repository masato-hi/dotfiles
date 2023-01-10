shopt -s histappend
shopt -s checkwinsize

[[ -f "$HOME/.bash_aliases" ]] && source "$HOME/.bash_aliases"
[[ -f "$HOME/.bash/rc/prompt.bash" ]] && source "$HOME/.bash/rc/prompt.bash"
[[ -f "$HOME/.bash/rc/homebrew.bash" ]] && source "$HOME/.bash/rc/homebrew.bash"
[[ -f "$HOME/.bash/rc/completion.bash" ]] && source "$HOME/.bash/rc/completion.bash"
[[ -f "$HOME/.bash/rc/ls.bash" ]] && source "$HOME/.bash/rc/ls.bash"
[[ -f "$HOME/.bash/rc/path.bash" ]] && source "$HOME/.bash/rc/path.bash"
[[ -f "$HOME/.bash/rc/direnv.bash" ]] && source "$HOME/.bash/rc/direnv.bash"
[[ -f "$HOME/.bash/rc/go.bash" ]] && source "$HOME/.bash/rc/go.bash"
[[ -f "$HOME/.bash/rc/pyenv.bash" ]] && source "$HOME/.bash/rc/pyenv.bash"
[[ -f "$HOME/.bash/rc/rbenv.bash" ]] && source "$HOME/.bash/rc/rbenv.bash"
[[ -f "$HOME/.bash/rc/nodenv.bash" ]] && source "$HOME/.bash/rc/nodenv.bash"
[[ -f "$HOME/.bash/rc/cargo.bash" ]] && source "$HOME/.bash/rc/cargo.bash"
[[ -f "$HOME/.bashrc.local" ]] && source "$HOME/.bashrc.local"

