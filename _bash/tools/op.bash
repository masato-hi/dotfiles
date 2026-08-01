#!/usr/bin/env bash

declare -F opx >/dev/null && unset -f opx

if [ -n "$(type -P op)" ]; then
  opx() {
    if [ -n "$OP_ENVIRONMENT_ID" ]; then
      op run --environment "$OP_ENVIRONMENT_ID" -- "$@"
    else
      op run -- "$@"
    fi
  }
fi
