
[[ -n "$ASDF_DIR" && -n "$(asdf which cargo)" ]] && export "$(asdf env cargo | grep '^PATH')"
