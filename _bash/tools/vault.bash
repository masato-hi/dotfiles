#!/usr/bin/env bash
#
# OSのパスワードマネージャを操作する関数を定義する
#
# 関数一覧
#   __vault_prefix: パスワードマネージャに対してスコープの指定が必要な場合に使われる値を出力する
#   __vault_write: パスワードマネージャに機密情報を保存する
#   __vault_read: パスワードマネージャから機密情報を取得する
#   __vault_delete: パスワードマネージャから機密情報を削除する
#

declare -F __vault_prefix >/dev/null && unset -f __vault_prefix
declare -F __vault_write >/dev/null && unset -f __vault_write
declare -F __vault_read >/dev/null && unset -f __vault_read
declare -F __vault_delete >/dev/null && unset -f __vault_delete

__vault_prefix() {
  echo -n "my-secret"
}

__vault_write() {
  local vault_id="$1"
  if [ -z "$vault_id" ]; then
    echo "Usage:"
    echo "  __vault_write [vault_id]"
    return 1
  fi

  if [ -n "$(__vault_read "$vault_id")" ]; then
    echo "A secret already exists. Do you want to overwrite it?"
    local reply
    read -r -p "[Y/n]" reply
    case "$reply" in
      "y" | "Y" | "yes")
        ;;
      *)
        echo "cancelled!"
        return 1
        ;;
    esac
  fi

  if [ -n "$(type -P secret-tool)" ]; then
    secret-tool store --label "$(__vault_prefix)/$vault_id" "$(__vault_prefix)" "$vault_id"
  fi
}

__vault_read() {
  local vault_id="$1"
  [[ -n "$vault_id" ]] || return 1

  if [ -n "$(type -P secret-tool)" ]; then
    secret-tool lookup "$(__vault_prefix)" "$vault_id" | tr -d '\n'
  fi
}

__vault_delete() {
  local vault_id="$1"
  if [ -z "$vault_id" ]; then
    echo "Usage:"
    echo "  __vault_delete [vault_id]"
    return 1
  fi

  if [ -n "$(type -P secret-tool)" ]; then
    secret-tool clear "$(__vault_prefix)" "$vault_id"
  fi
}
