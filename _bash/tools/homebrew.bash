#!/usr/bin/env bash

if [ -x "/opt/homebrew/bin/brew" ]; then
  eval "$(/opt/homebrew/bin/brew shellenv)"
  [[ -f "/opt/homebrew/etc/bash_completion" ]] && source "/opt/homebrew/etc/bash_completion"
fi
