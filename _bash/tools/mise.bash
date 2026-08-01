#!/usr/bin/env bash

[[ -x "$HOME/.local/bin/mise" ]] && eval "$("$HOME/.local/bin/mise" activate bash)"
[[ -x "$HOME/.local/bin/mise" ]] && eval "$("$HOME/.local/bin/mise" completion bash)"
