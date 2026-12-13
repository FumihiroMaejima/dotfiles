# Git Memo

---

# Mac環境でアップグレードする方法

```shell
brew upgrade git
```

---

# SSH経由でgithubリポジトリをclone

```shell
git clone git@github.com:accountName/RepositoryName.git
```

---

# Git管理に追加

```shell
# 初期化
git init

# 変更のステージ
git add -A
git add .

# コミット
git commit -m "first commit"
```

---

# 直前のCommit メッセージの修正

コマンドを実行すると`vi`などで直前のコミットメッセージを修正出来る。

```shell
git commit --amend
```

---

# commitのrevert

指定したコミットIDのコミットをrevertする。

```shell
git revert --no-edit commitId
```

---

# ブランチの削除

```shell
git branch --delete branchName
```

---

# リモートリポジトリの最新の履歴の取得

```shell
git fetch origin develop
```

---

# (ローカルに履歴として残っている)リモートで削除されているリモートブランチの削除

```shell
git remote prune origin
```

---

# リモートリポジトリの最新の履歴の取得

```shell
git fetch origin develop
```

---

# ブランチ一覧

```shell
git branch
```

---

# チェックアウト

```shell
git checkout -b feature/branch-name-b feature/branch-name-a

### commitIDを指定してチェックアウト
git checkout -b feature/branch-name-b commitId
```

---

# タグからブランチをチェックアウト

```shell
git checkout -b feature/branch-name refs/tags/tagName
```

---

# タグの発行

```shell

git tag v1.0.0

# 注釈付きタグ
git tag -a v1.0.0 -m "Release v1.0.0"
# 既存コミットにタグ付け
git tag v1.0.0 <commit-hash>
# 作成ずみのタグをリモートへ送る
git push origin v1.0.0
# 未送信のタグをまとめて送る
git push origin --tags
```

---

# タグの削除

```shell
# リモートのタグの削除(タグ名を指定)
git push origin --delete v1.0.0
## 別の手段
git push origin :refs/tags/v1.0.0

# ローカルの参照の削除
git tag -d v1.0.0


```

---

# チェリーピック

```shell
git cherry-pick commid-id
```

---

# rebase

リベースされる対象のブランチを最新にして、変更が無い状態で下記のコマンドを実行されるとrebaseが実行される。


```shell
git rebase develop
```

競合がある場合、競合を解決した上で下記のコマンドを実行すると続きのrebase処理を実行してくれる。

```shell
git rebase --continue
```

```shell
# 失敗したrebaseの取り消し
git rebase --aborts
```

```shell
# commitをまとめる
git rebase -i HEAD~
```

---

# ブランチ間のdiffをファイル出力

```shell
git diff feature/branch-name-a feature/branch-name-b > ./test.txt
```

---

# 現在のブランチのコミット一覧

```shell
git log --online --first-parent
```

---

# 直前のコミットの打ち消し

```shell
git reset --sort HEAD^
```

---

# 直前のコミットを削除(revert)

```shell
git revert HEAD

# 特定のコミットを削除する(ID指定)
git revert testCommitId
```

---

# squash merge(コマンド実行後に手動commitが必須)

```shell
git merge --squash feature/branch/name
```

---

# 完了していないマージを中止

```shell
git merge --abort
```

---

# merge commitのrevert

```shell
# -mオプションには1,2の値を指定する
# 1=マージされた側のブランチ
# 2=マージする側のブランチ
# マージしたコミットそのものをrevertする時は1を指定する
# コミットIDは直前のもので無くても良い
git revert -m 1 testCommitID
```

---

# ローカルの作業ブランチを削除してしまった時

```shell
# 履歴の確認
git reflog

# 履歴のHEAD@{*}を参考に、branchをチェックアウトすると、復旧出来る。

git branch feature/recover_target_banch HEAD@{1}
```

---

# ブランチのコミット履歴の確認

```shell
git log
```

---

# check global config

```shell
git config --global -l
```

---

## メールアドレス設定の確認

```shell
git config --global user.email
git config --global user.name

### GitHubの秘匿アドレスに書き換え(`user.name`にすると良い)
git config --global user.email "xxx@users.noreply.github.com"
#### GithubのEmail Setting=>`Keep my email addresses private`に表示される番号を頭につけて設定するとgithubのactivityに反映される。
git config --global user.email 00000000+xxx@users.noreply.github.com

```

---
# リモートリポジトリのURLチェック

```shell
git remote -v
origin  https://github.com/user_name/repository_name (fetch)
origin  https://github.com/user_name/repository_name (push)
```

---

# リモートリポジトリのURLの変更

```shell
git remote -v
origin  https://github.com/user_name/repository_name (fetch)
origin  https://github.com/user_name/repository_name (push)

git remote set-url origin git@github.com:user_name/repository_name.git

git remote -v
origin  git@github.com:user_name/repository_name.git (fetch)
origin  git@github.com:user_name/repository_name.git (push)

```


# ローカルで新規作成したプロジェクトをgitリポジトリ化し、リモートリポジトリのURLの設定を追加(Unityなど)

```shell
# gitリポジトリ化
git init
Initialized empty Git repository in /path/to/project/.git/

git add README.md
git commit -m "first commit"

# 初回実行時は何も表示されない。
git remote -v

# 設定を追加
git remote add origin git@github.com:user_name/repository_name.git

git remote -v
origin  git@github.com:user_name/repository_name.git (fetch)
origin  git@github.com:user_name/repository_name.git (push)
```

---

# git flow


```shell
# brew install
brew install git-flow

# init
git flow init

# feature branch
git flow feature start branch-name
# release
git flow release start branch-name
### 基準のブランチを指定してリリースブランチの作成
git flow release start v1.0.0 develop
### 全ての対応がマージされたらfinishを掛ける
git flow release finish 'v1.0.0'
#### 実行後に`main`,`develop`ブランチ両方にreleaseブランチがマージされる。
#### タグはmain側に設定される。
### releaseのpublishの実行
git flow release publish v1.0.0
# hotfix
git flow hotfix start branch-name

```

---

# github-cli


```shell
# brew install
brew install gh

gh --version

# Githubにログイン
gh auth login

gh auth login
? Where do you use GitHub? GitHub.com
? What is your preferred protocol for Git operations on this host? SSH
? Upload your SSH public key to your GitHub account? $HOME/.ssh/id_rsa_test.pub
? Title for your SSH key: test-key-name
? How would you like to authenticate GitHub CLI? Login with a web browser

! First copy your one-time code: xxxx-xxxx
Press Enter to open https://github.com/login/device in your browser... 
# (この時点で手動で既にログインしているブラウザで開いて良し)

✓ Authentication complete.
- gh config set -h github.com git_protocol ssh
✓ Configured git protocol
✓ SSH key already existed on your GitHub account: $HOME/.ssh/id_rsa_test.pub
✓ Logged in as UserName

# ログイン状態の確認
gh auth status


# skills(GitHubのリポジトリに公開されているAIエージェント向けスキルをgh経由でインストール・アップデート・公開)
gh skill --help


```

---


---
