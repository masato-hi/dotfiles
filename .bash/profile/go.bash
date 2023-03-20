
[[ -n "$ASDF_DIR" && -n "$(asdf which go)" ]] && export "$(asdf env go | grep '^PATH')"
