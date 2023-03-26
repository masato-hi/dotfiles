
[[ -n "$ASDF_DIR" && -n "$(asdf which cargo 2>/dev/null)" ]] && export "$(asdf env cargo | grep '^PATH')"
