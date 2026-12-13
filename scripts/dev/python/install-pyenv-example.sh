#!/bin/sh

CURRENT_DIR=$(cd $(dirname $0); pwd)
DELIMITER_LINE='------------------------------------------------------'

TARGET_PYTHON_VERSION='3.14.2'
PROFILE_FILE_NAME='.zprofile'

# pyenvのインストール(インストール済みなら不要)
# git clone https://github.com/pyenv/pyenv.git $HOME/.pyenv
# 古いバージョンの削除
# rm -rf $HOME/.pyenv
# 古いバージョンの退避
# mv $HOME/.pyenv $HOME/.pyenv_2.x.x
# バージョン設定ファイルも退避
# mv $HOME/.python-version $HOME/.python-version_3.x.x

# profileへの反映(設定済みなら不要)
# echo 'export PYENV_ROOT="$HOME/.pyenv"' >> $HOME/"$PROFILE_FILE_NAME"
# echo 'export PATH="$PYENV_ROOT/bin:$PATH"' >> $HOME/"$PROFILE_FILE_NAME"
# echo 'eval "$(pyenv init --path)"' >> $HOME/"$PROFILE_FILE_NAME"

source $HOME/"$PROFILE_FILE_NAME"

# インストールするバージョンの確認
# pyenv install --list

# Pythonのインストール
$HOME/.pyenv/bin/pyenv install "$TARGET_PYTHON_VERSION"

# 有効化
$HOME/.pyenv/bin/pyenv global "$TARGET_PYTHON_VERSION"
$HOME/.pyenv/bin/pyenv local "$TARGET_PYTHON_VERSION"

# パッケージのインストール
# $HOME/.pyenv/shims/pip install awscli
# $HOME/.pyenv/shims/pip uninstall awscli
