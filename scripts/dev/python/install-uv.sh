#!/bin/sh

CURRENT_DIR=$(cd $(dirname $0); pwd)
DELIMITER_LINE='------------------------------------------------------'

TARGET_PYTHON_VERSION='3.14.3'
PROFILE_FILE_NAME='.zprofile'
SHELL_RC_FILE_NAME='.zshrc'
# SHELL_RC_FILE_NAME='.bashrc'
IS_RE_INSTALL="${1:-}"

# uvのインストール(インストール済みなら不要)
if $(uv --version > /dev/null 2>&1); then
  echo "uv is already installed."
  if [ "$IS_RE_INSTALL" = "true" ]; then
    echo "remove old setting & reinstall uv..."
    # 古いデータの削除
    ## バージョンの削除
    # uv python uninstall "$TARGET_PYTHON_VERSION"
    ## storeデータの削除
    uv cache clean
    rm -r "$(uv python dir)"
    rm -r "$(uv tool dir)"
    ## uvのバイナリ削除
    rm $HOME/.local/bin/uv $HOME/.local/bin/uvx

    # uvのインストール(インストール済みなら不要)
    curl -LsSf https://astral.sh/uv/install.sh | sh
  else
    echo "Finished."
    exit 0
  fi
fi

if [ -z "$IS_RE_INSTALL" ] && [ "$IS_RE_INSTALL" != "true" ]; then
  # uvのインストール(インストール済みなら不要)
  curl -LsSf https://astral.sh/uv/install.sh | sh
fi

# profileへの反映(設定済みなら不要)
if [ $(cat $HOME/"$SHELL_RC_FILE_NAME" | grep -cE "generate-shell-completion") -eq 0 ]; then
  echo 'eval "$(uv generate-shell-completion zsh)"' >> $HOME/"$SHELL_RC_FILE_NAME"
  echo 'eval "$(uvx --generate-shell-completion zsh)"' >> $HOME/"$SHELL_RC_FILE_NAME"
  ### bash
  # echo 'eval "$(uv generate-shell-completion bash)"' >> $HOME/"$SHELL_RC_FILE_NAME"
  # echo 'eval "$(uvx --generate-shell-completion bash)"' >> $HOME/"$SHELL_RC_FILE_NAME"
fi

# upgrade
# uv self update

source $HOME/"$SHELL_RC_FILE_NAME"

uv --version

# インストールするバージョンの確認
# uv python list

# Pythonのインストール
uv python install "$TARGET_PYTHON_VERSION"
# 有効化
uv python pin "$TARGET_PYTHON_VERSION"

