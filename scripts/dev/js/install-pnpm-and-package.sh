#!/bin/sh

CURRENT_DIR=$(cd $(dirname $0); pwd)
DELIMITER_LINE='------------------------------------------------------'

# How To Use
# 1. Check Node Version By `pnpm env list --remote lts`.
# 2. Set New Node Version You Want To TARGET_NODE_VERSION.
# 3. Execute This Script.

# Check target version
# TARGET_NODE_VERSION="${1:-24.18.0}"
TARGET_NODE_VERSION="${1:-}"
RC_FILE_NAME='.zshrc'

# MasOSの場合、Homebrewでpnpmをインストールすることも可能
# brew install pnpm


# 対象のバージョンが指定されていない場合は現在の状態だけ確認する
if [ -z "$TARGET_NODE_VERSION" ]; then
  echo "No target Node.js version specified. Current pnpm environment:"
  echo $DELIMITER_LINE
  pnpm env list
  echo $DELIMITER_LINE
  echo "Current pnpm Version: $(pnpm -v)"
  echo $DELIMITER_LINE
  echo "Current Node.js Version: $(node -v)"
  echo $DELIMITER_LINE
  echo "Exec 'pnpm env list --remote lts'"
  echo $DELIMITER_LINE
  exit 0
fi

# 既にインストールしている場合は何もしない
if pnpm -v >/dev/null 2>&1; then
# if command -v pnpm >/dev/null 2>&1; then
  echo "pnpm is already installed."
  # exit 0
else
  echo "Installing pnpm..."
  # curlコマンドでpnpmをインストールする(.zshrcにPATHを追加される)
  curl -fsSL https://get.pnpm.io/install.sh | sh -
fi

# pnpmのアップデート
# pnpm self-update

# pnpmのバージョンを指定してアップデートする場合の例
# pnpm self-update latest-12

# pnpm homeディレクトリ有無の確認
if [ ! -d "$PNPM_HOME" ]; then
  echo "No PNPM Directory: $PNPM_HOME"
  exit 0
fi

# インストールするバージョンの確認
if pnpm env list | grep "$TARGET_NODE_VERSION" >/dev/null 2>&1; then
  echo "pnpm environment for Node.js $TARGET_NODE_VERSION is already set."
  exit 0
fi

# インストールしたNode.jsのバージョンを確認
echo "Current Node.js Version: $(node -v)"
echo "Current pnpm Environment: $(pnpm env list)"

# インストール可能Node.jsのバージョンを確認
# pnpm env list --remote
### メジャーバージョン指定
# pnpm env list --remote 24
### LTSバージョン指定
# pnpm env list --remote lts

# グローバルに利用するNode.jsのバージョンをpnpmで指定する
pnpm runtime set node "$TARGET_NODE_VERSION" -g

# 下記のコマンドでpnpmのグローバルパッケージを確認できる
# pnpm list -g --depth=0
# runtimeバージョンの確認
# ls -al $HOME/Library/pnpm/global/v11/${radom_string}/package.json

source $HOME/"$RC_FILE_NAME"

echo $DELIMITER_LINE
echo "pnpm version: $(pnpm -v)"
echo "pnpm path: $(which pnpm)"
echo "Current Node.js Version: $(node -v)"

# パッケージのインストール(vの接頭辞をつける)
pnpm add -g typescript npm-check-updates @aws-amplify/cli aws-cdk @google/clasp

# aws-cdkのインストールとアンインストールの例
# pnpm add -g aws-cdk
# pnpm remove -g aws-cdk

# 対象のパッケージが最新化の確認
# get the current registry
# pnpm config get registry
### example: set the registry to a specific URL
# pnpm view aws-cdk dist-tags
# pnpm view aws-cdk version
# pnpm ls -g --depth=0 | grep aws-cdk

# その他コマンド

### 依存パッケージのビルド用スクリプトを実行してよいかを確認(pnpm buildが通らない時など。)
### pnpm-workspace.yamlの`allowBuilds`設定を確認する。追加したパッケージは反映される
# pnpm approve-builds

### `npx` を使っていた箇所は`pnpm exec`を実行する様にする
# pnpm exec <package> ex: pnpm exec tsc
