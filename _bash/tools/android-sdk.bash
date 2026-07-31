#!/usr/bin/env bash

[[ -d "$HOME/Android/Sdk" ]] && export ANDROID_HOME="$HOME/Android/Sdk"
[[ -d "$HOME/Android/Sdk/cmdline-tools/latest/bin" ]] && export PATH="$HOME/Android/Sdk/cmdline-tools/latest/bin:$PATH"
[[ -d "$HOME/Android/Sdk/platform-tools" ]] && export PATH="$HOME/Android/Sdk/platform-tools:$PATH"
[[ -d "$HOME/Android/Sdk/emulator" ]] && export PATH="$HOME/Android/Sdk/emulator:$PATH"
