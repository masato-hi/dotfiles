
[[ -n "$ASDF_DIR" && -n "$(asdf which go > /dev/null 2>&1)" ]] && export "$(asdf env go | grep '^PATH')"
