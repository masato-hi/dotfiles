
[[ -n "$ASDF_DIR" && -n "$(asdf which cargo > /dev/null 2>&1)" ]] && export "$(asdf env cargo | grep '^PATH')"
