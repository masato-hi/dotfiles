#!/usr/bin/env bash

[[ -n "$(type -P uv)" ]] && eval "$(uv generate-shell-completion bash)"
[[ -n "$(type -P uvx)" ]] && eval "$(uvx --generate-shell-completion bash)"
