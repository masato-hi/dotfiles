
if [ -f /etc/bash_completion ] && ! shopt -oq posix; then
    source /etc/bash_completion
fi

# shellcheck disable=SC1091
[[ -n $(which brew) ]] && [[ -f $(brew --prefix)/etc/bash_completion ]] && source "$(brew --prefix)/etc/bash_completion"

[[ -z "$BASH_COMPLETION_DIR" && -z "$BASH_COMPLETION_COMPAT_DIR" && "${#BASH_COMPLETION_VERSINFO[@]}" -eq 0 ]] && return

[[ -f "$HOME/.bash/completion/git.bash" ]] && source "$HOME/.bash/completion/git.bash"
[[ -n "$(which docker)" ]] && [[ -f "$HOME/.bash/completion/docker.bash" ]] && source "$HOME/.bash/completion/docker.bash"
[[ -f "$HOME/.bash/completion/vagrant.bash" ]] && source "$HOME/.bash/completion/vagrant.bash"
[[ -f "$HOME/.bash/completion/ansible.bash" ]] && source "$HOME/.bash/completion/ansible.bash"
[[ -f "$HOME/.bash/completion/ansible-playbook.bash" ]] && source "$HOME/.bash/completion/ansible-playbook.bash"
[[ -f "$HOME/.bash/completion/ansible-vault.bash" ]] && source "$HOME/.bash/completion/ansible-vault.bash"
[[ -f "$HOME/.bash/completion/asdf.bash" ]] && source "$HOME/.bash/completion/asdf.bash"
