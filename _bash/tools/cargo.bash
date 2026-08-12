#!/usr/bin/env bash

[[ -e "$HOME/.cargo/env" ]] && . "$HOME/.cargo/env"

if [ -n "$(type -P rustup)" ]; then
  eval "$(rustup completions bash)"
  eval "$(rustup completions bash cargo)"
fi
