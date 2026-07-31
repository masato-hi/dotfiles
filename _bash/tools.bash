#!/usr/bin/env bash

TOOLS=(
  "homebrew.bash"
  "direnv.bash"
  "mise.bash"
  "cargo.bash"
  "go.bash"
  "deno.bash"
  "flutter.bash"
  "android-sdk.bash"
)

for tool in "${TOOLS[@]}"; do
  [[ -f "$HOME/.bash/tools/$tool" ]] && source "$HOME/.bash/tools/$tool"
done
