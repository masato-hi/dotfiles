#!/usr/bin/env bash

__ansible_completion_prompt_command() {
  local commands=(
    "ansible"
    "ansible-config"
    "ansible-console"
    "ansible-doc"
    "ansible-galaxy"
    "ansible-inventory"
    "ansible-playbook"
    "ansible-pull"
    "ansible-vault"
  )

  if [ -n "$(type -P register-python-argcomplete)" ] && [ -n "$(type -P ansible)" ]; then
    if [[ ! "$(complete -p)" == *"ansible"* ]]; then
      for command in "${commands[@]}"; do
        eval "$(register-python-argcomplete "$command")"
      done
    fi
  elif [[ "$(complete -p)" == *"_python_argcomplete"* ]] && [[ "$(complete -p)" == *"ansible"* ]]; then
    for command in "${commands[@]}"; do
      complete -r "$command">/dev/null 2>&1
    done
  fi
}

__ansible_completion_add_prompt_command() {
  if [[ "$(declare -p PROMPT_COMMAND 2>/dev/null)" == "declare -a"* ]]; then
    if [[ " ${PROMPT_COMMAND[*]} " != *" __ansible_completion_prompt_command "* ]]; then
      PROMPT_COMMAND=("__ansible_completion_prompt_command" "${PROMPT_COMMAND[@]}")
    fi
  elif [[ ";${PROMPT_COMMAND:-};" != *";__ansible_completion_prompt_command;"* ]]; then
    local _ansible_completion_prompt_command_value="${PROMPT_COMMAND-}"
    printf -v PROMPT_COMMAND '%s' "__ansible_completion_prompt_command${_ansible_completion_prompt_command_value:+;$_ansible_completion_prompt_command_value}"
  fi
}

__ansible_completion_add_prompt_command
