# dotfiles

```sh
curl -fsSL https://raw.githubusercontent.com/kakubin/dotfiles/master/install.sh | sh
```

dotfilesのclone後、`bin/setup` まで実行される。終わったら新しいターミナルでGitHubの認証を行う。

```sh
gh auth login --git-protocol ssh # 鍵の作成と登録もここで行う
cd ~/dotfiles
git remote set-url origin git@github.com:kakubin/dotfiles.git
git submodule update --init 
```

## Darwin
1. capsLockとctrlを入れ替える
2. 入力言語の切り替えを<⌘-Space>にする
3. [Chromeを入れる](https://www.google.com/intl/ja_jp/chrome/)
4. [mapture](https://anatoo.jp/mapture/)
