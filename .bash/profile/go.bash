
[[ -n "$ASDF_DIR" && -n "$(asdf which go 2>/dev/null)" ]] && export "$(asdf env go | grep '^PATH')"
