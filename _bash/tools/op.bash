#!/usr/bin/env bash
#
# 機密情報を1passwordから取得して実行する関数を定義する
#
# 環境変数
#   OP_ENVIRONMENT_VAULT_ID: OSのパスワードマネージャから1passwordのenvironment idを取得する際の識別子。vault.bashを参照
#   OP_ENVIRONMENT_ID: 1passwordのenvironment idを直接指定する場合の値
#
# direnvを使い、.envファイルにOP_ENVIRONMENT_VAULT_IDのみを指定することを推奨
#

declare -F opx >/dev/null && unset -f opx

if [ -n "$(type -P op)" ]; then
  opx() {
    if [ -n "$OP_ENVIRONMENT_VAULT_ID" ]; then
      local op_environment_id
      op_environment_id="$(__vault_read "$OP_ENVIRONMENT_VAULT_ID")"
      op run --environment "$op_environment_id" -- "$@"
    elif [ -n "$OP_ENVIRONMENT_ID" ]; then
      op run --environment "$OP_ENVIRONMENT_ID" -- "$@"
    else
      op run -- "$@"
    fi
  }
fi
