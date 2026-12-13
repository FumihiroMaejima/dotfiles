#!/bin/sh

CURRENT_DIR=$(cd $(dirname $0); pwd)
DELIMITER_LINE='------------------------------------------------------'

# Check target version
CURRENT_DOTNET_VERSION='10.0.402'
# macOSの場合はブラウザからインストーラーをダウンロードしてインストールのが手っ取り早い
# 下記はブラウザに記載されているpkgファイルのURL
# DOTNET_DOWNLOAD_PATH=https://builds.dotnet.microsoft.com/dotnet/Sdk/9.0.306/dotnet-sdk-9.0.306-osx-arm64.pkg
## バージョンアップ時も、ブラウザから直接ダウンロードしてインストールするのが手っ取り早い
DOTNET_DOWNLOAD_PATH=https://builds.dotnet.microsoft.com/dotnet/Sdk/10.0.402/dotnet-sdk-10.0.402-osx-arm64.pkg

# dotnetのダウンロードとインストール(未検証)
# curl -L -o dotnet-installer.pkg $DOTNET_DOWNLOAD_PATH
# sudo installer -pkg dotnet-installer.pkg -target /

if $(dotnet --version 2>/dev/null | grep -q "$CURRENT_DOTNET_VERSION"); then
  echo "dotnet SDK $CURRENT_DOTNET_VERSION is already installed."
  exit 1
fi

DOTNET_ROOT=$(which dotnet)
echo "# for dotnet" >> ~/.zprofile
echo "export DOTNET_ROOT=$DOTNET_ROOT" >> ~/.zprofile
echo 'export PATH="$PATH:$DOTNET_ROOT"' >> ~/.zprofile

# SDKのインストールパスのシンボリックリンクを設定(VSCodeなどから参照する為の設定)
# sudo unlink /usr/local/bin/dotnet # 既に存在する場合は削除
# sudo ln -s /usr/local/share/dotnet/x64/dotnet /usr/local/bin/
sudo ln -s /usr/local/share/dotnet/dotnet /usr/local/bin/

source $HOME/.zprofile

# 各種バージョン確認
dotnet --version
dotnet --list-sdks

