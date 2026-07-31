#!/usr/bin/env bash

if [ -n "$(type -P direnv)" ]; then
  eval "$(direnv hook bash)"
fi
