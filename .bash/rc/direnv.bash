
if [ -n "$(which direnv)" ]; then
  eval "$(direnv hook bash)"
  if [ -e "$PWD/.envrc" ]; then
    direnv allow
  fi
fi
