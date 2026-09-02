#!/usr/bin/env bash

__load_bash_tools() {
  local tools=(
    "vault.bash"
    "op.bash"
    "homebrew.bash"
    "direnv.bash"
    "mise.bash"
    "vscode.bash"
    "cargo.bash"
    "go.bash"
    "deno.bash"
    "flutter.bash"
    "android-sdk.bash"
    "uv.bash"
    "ansible.bash"
  )

  for tool in "${tools[@]}"; do
    [[ -f "$HOME/.bash/tools/$tool" ]] && source "$HOME/.bash/tools/$tool"
  done
}

__load_bash_tools
