#!/bin/sh

CURRENT_DIR=$(cd $(dirname $0); pwd)

### インストールしたNeovimのディレクトリ
NVIM_MACOS_ARM64_DIR=nvim-macos-arm64
NVIM_LINUX_X86_64_DIR=nvim-linux-x86_64

# 各種スクリプトのパス
INSTALL_NVIM_PATH=${CURRENT_DIR}/install-nvim.sh

function settingProfile() {
  ### .zprofileに設定を反映(設定済みなら不要)
  # echo 'eval "$(/opt/homebrew/bin/brew shellenv)"' >> $HOME/.zprofile
  echo "sourcing $HOME/.zprofile"
  source $HOME/.zprofile
}

function settingProfileWithBash() {
  # ファイルが無い場合
  if [ ! -e $HOME/.bash_profile ]; then
    touch $HOME/.bash_profile
    chmod 755 $HOME/.bash_profile
  fi
  echo "sourcing $HOME/.bash_profile"
  source $HOME/.bash_profile
}

loadProfile() {
  case "$(basename "${SHELL:-}")" in
    zsh) settingProfile ;;
    bash) settingProfileWithBash ;;
    *)
      echo "Unknown shell: ${SHELL:-}. Loading both profiles."
      exit 1
      ;;
  esac
}

################
# Neovim Update Script
################

echo "Starting Neovim update..."
echo "SHELL is ${SHELL:-}"

if [[ "$(nvim --version 2>/dev/null)" == "" ]]; then
  # 未インストールの場合
  echo "Not Installed."
  exit
fi

### 各種シンボリックリンクの解除と古いNeovimの削除
if [ -L /usr/local/bin/nvim ]; then
  unlink /usr/local/bin/nvim
  echo "Unlinked /usr/local/bin/nvim"
fi

if [[ "$(uname -m)" == "arm64" ]]; then
  echo "Detected arm64 architecture."
  sudo rm -rf /usr/local/$NVIM_MACOS_ARM64_DIR
elif [[ "$(uname -m)" == "x86_64" ]]; then
  echo "Detected x86_64 architecture."
  sudo rm -rf /usr/local/$NVIM_LINUX_X86_64_DIR
else
  echo "Unknown architecture: $(uname -m)"
  exit 1
fi

if [ -d $HOME/.config ]; then
  echo "$HOME/.config exists."
  unlink $HOME/.config/nvim
  echo "Unlinked $HOME/.config/nvim"
fi


echo "Running install script..."
$($SHELL $INSTALL_NVIM_PATH)
