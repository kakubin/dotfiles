#!/bin/sh

set -eu

DOTFILES="$HOME/dotfiles"

has() {
  command -v "$1" > /dev/null 2>&1
}

install_git() {
  case "$(uname)" in
    Darwin)
      # /usr/bin/gitはCommand Line Toolsがないと動かない
      if ! xcode-select -p > /dev/null 2>&1; then
        xcode-select --install
        echo "Command Line Toolsのインストール完了を待っています..."
        until xcode-select -p > /dev/null 2>&1; do
          sleep 5
        done
      fi
      ;;
    *)
      if ! has git; then
        sudo apt-get update
        sudo apt-get install -y git
      fi
      ;;
  esac
}

main() {
  install_git

  if [ -d "$DOTFILES/.git" ]; then
    echo "Already cloned: $DOTFILES"
  else
    # 非公開のsecretサブモジュールは認証後に取得する(README参照)
    git clone https://github.com/kakubin/dotfiles.git "$DOTFILES"
  fi

  if [ -t 0 ]; then
    exec "$DOTFILES/bin/setup"
  else
    exec "$DOTFILES/bin/setup" < /dev/tty
  fi
}

main
