#!/bin/sh

PROFILE_FILE_NAME='.zprofile'
AWS_CLI_VERSION='2.27.13'

IS_REPRACE=$1
if [ "$IS_REPRACE" != "true" ]; then
  # ファイルが存在するか確認
  if [[ -f "/usr/local/bin/session-manager-plugin" ]]; then
    # インストール済みの場合
    echo "Alerady Installed."
    exit
  fi
fi


### 公式のMac用のインストーラーをダウンロード
curl "https://s3.amazonaws.com/session-manager-downloads/plugin/latest/mac_arm64/session-manager-plugin.pkg" -o "session-manager-plugin.pkg"


sudo installer -pkg ./session-manager-plugin.pkg -target /

sudo installer -pkg session-manager-plugin.pkg -target /
sudo ln -s /usr/local/sessionmanagerplugin/bin/session-manager-plugin /usr/local/bin/session-manager-plugin
### 不要になったインストーラーを削除
rm ./session-manager-plugin.pkg
