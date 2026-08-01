#!/usr/bin/env bash

__load_bash_completions(){
  local commands=(
    "completion.bash"
    "prompt.bash"
    "ls.bash"
    "path.bash"
    "prompt.bash"
  )

  for command in "${commands[@]}"; do
    [[ -f "$HOME/.bash/rc/$command" ]] && source "$HOME/.bash/rc/$command"
  done
}

__load_bash_completions
