#!/usr/bin/env bash

COMMANDS=(
  "prompt.bash"
  "ls.bash"
  "path.bash"
  "prompt.bash"
)

for command in "${COMMANDS[@]}"; do
  [[ -f "$HOME/.bash/rc/$command" ]] && source "$HOME/.bash/rc/$command"
done
