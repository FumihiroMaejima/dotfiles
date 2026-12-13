#!/bin/sh

CURRENT_DIR=$(cd $(dirname $0); pwd)
DELIMITER_LINE='------------------------------------------------------'

# How To Use
# 1. Check Node Version By `nvm ls-remote`.
# 2. Set Current Node Version To PRE_NODE_VERSION.
# 3. Set New Node Version You Want To TARGET_NODE_VERSION.
# 4. Execute This Script.

# Check target version
PRE_NODE_VERSION='24.13.0'
TARGET_NODE_VERSION='24.15.0'
PROFILE_FILE_NAME='.zprofile'
NVM_DIR=$HOME/.nvm;
NVM_PRE_NODE_VERSION_DIR="$NVM_DIR/versions/node/v$PRE_NODE_VERSION"

changeNodeVersion() {
  cd ${CURRENT_DIR}/../.. && \
  sed -i -e "s/^NODE_VERSION=v$1$/NODE_VERSION=v$2/g" ${PROFILE_FILE_NAME} && \
  rm -rf ${PROFILE_FILE_NAME}-e
}

# nvmのインストール(インストール済みなら不要。nvmを更新したい場合は実行。)
# git clone https://github.com/creationix/nvm.git $HOME/.nvm
# source $HOME/.nvm/nvm.sh
# vim $HOME/.zprofile
# [[ -s $HOME/.nvm/nvm.sh ]] && . $HOME/.nvm/nvm.sh
# nvm use stable

# nvmディレクトリ有無の確認(nvm自体を更新した時など無い場合)
if [ ! -d "$NVM_DIR" ]; then
  echo "No NVM Directory: " . $NVM_DIR
  exit 0
fi

# nvmの有効化
source $NVM_DIR/nvm.sh;

# 既存バージョンのディレクトリ有無の確認
if [ -d "$NVM_PRE_NODE_VERSION_DIR" ]; then
  # 現在のNode.jsのバージョンでインストールしているパッケージの確認
  ls $NVM_PRE_NODE_VERSION_DIR/bin
fi

# インストールするバージョンの確認
# nvm ls-remote

# 現在のNode.jsのバージョンでインストールしているパッケージの確認
# ls $NVM_PRE_NODE_VERSION_DIR/bin

# nodeのインストール
nvm install "$TARGET_NODE_VERSION"
nvm use "$TARGET_NODE_VERSION"

# profileへの反映(設定済みなら不要)
# echo 'export NODE_PATH=_modules:$HOME/.nvm/versions/node/"$TARGET_NODE_VERSION"/lib/node_modules' >> $HOME/"$PROFILE_FILE_NAME"

changeNodeVersion "$PRE_NODE_VERSION" "$TARGET_NODE_VERSION"
source $HOME/"$PROFILE_FILE_NAME"

# パッケージのインストール(vの接頭辞をつける)
$HOME/.nvm/versions/node/v$TARGET_NODE_VERSION/bin/npm install -g yarn typescript npm-check-updates @aws-amplify/cli aws-cdk @google/clasp pnpm
