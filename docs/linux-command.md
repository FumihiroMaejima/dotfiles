# Linux Commnad Memo

---

## テキスト、ファイル操作関連

### 文字列検索

```shell

# 指定された文言を含む行を検索(複数パターン)
grep -E "CONDION_STRING1|CONDION_STRING2" /path/to/test.log

# 指定したファイルの中から`YYYY-MM-DD HH:MM:SS`形式の日付の一覧を全て取得
## -o: 検索結果に一致した文字を表示
## -E: 拡張正規表現で検索
## \b: 単語境界有り(\Bは境界無し)
grep -oE '\b[0-9]{4}-[0-9]{2}-[0-9]{2} [0-9]{2}:[0-9]{2}:[0-9]{2}\b' /path/to/test.log

# 指定したファイルの中から`YYYY-MM-DD HH:MM:SS`形式の日付の一覧を全て取得し、重複している日付の一覧を取得
## -d: 重複している値を表示
grep -oE '\b[0-9]{4}-[0-9]{2}-[0-9]{2} [0-9]{2}:[0-9]{2}:[0-9]{2}\b' \
  /path/to/test.log | uniq -d

# 指定したファイルの中から指定された文言が含まれている行を取得し、その中から`YYYY-MM-DD HH:MM:SS`形式の日付の一覧を全て取得。その後、重複している日付の一覧を取得
grep "CONDION_STRING" /path/to/test.log \
  | grep -oE '\b[0-9]{4}-[0-9]{2}-[0-9]{2} [0-9]{2}:[0-9]{2}:[0-9]{2}\b' \
  | uniq -d

# 正の整数の一覧を取得
## [0-9]: いずれかの半角数字
grep -oE '\b[0-9]+\b' /path/to/test.log

# 正の整数の一覧を取得し、整数でソートして重複している数字の一覧を取得
## -n: 数値として並べ変え(ない場合はアルファベット順として並べ替える)
grep -oE '\b[0-9]+\b' /path/to/test.log | sort -n | uniq -d
### 特定の文言がある行に絞ってから数値を検索
grep "CONDION_STRING" /path/to/test.log \
  | grep -oE '\b[0-9]+\b' \
  | sort -n \
  | uniq -d

# 特定のHTML文字列の中から指定のnameプロパティを持つinputのvalue属性の自国の値を取得
## \s: スペース
cat test.html | grep -oE 'test_key_[0-9]+\"\svalue=\"[0-9]+:[0-9]+\"'

# swaggerのHTMLドキュメントに記載されている全てのエンドポイント名の抽出
### []を使用すると特定の文字が使用出来る
### [^]を使用する場合、[]に含まれない1文字がマッチする
cat text.txt | grep -oE 'prop-name="/api[^"]+"'
#### 2回目のgrepでは全ての「"」の文言を省略している。
cat text.txt | grep -oE 'prop-name="/api[^"]+"' | uniq | grep -oE '/api[^"]+'

### HTML内で読み込んでいるファイル一覧
cat text.html | grep -oE 'src=\"\/path\/to\/[A-Za-z0-9\.\-]+\.[a-z]+'

### 指定されたパス内のファイル一覧
cat text.html | grep -oE 'srcset=\"\/test\/path\/to\/[A-Za-z0-9\.\-]+\.[a-z]+' | uniq

### 対象のログファイルから実行時間の抽出(例はinsert ログ `*.*ms`の抽出)
cat test.log | grep "insert into" | grep -oE "\"[0-9]+.[0-9]+\sms"

# 指定されたディレクトリ内のファイル内から検索
grep -rE "target" path/to/**/*

# ダブルクォーテーション内でエスケープする場合、「\\」と2回バックスラッシュを入力する必要有り
grep -rE "extends \\\path\\\to\\\target" path/to/**/*

### ログに出力されていたAPIの実行回数をカウント
cat test.log | grep -oE '/api/[^ ?"]+' | sort | unic -c | sort -nr

# 特定のユーザーのIPをログから取得
cat test.log | grep ${USER_ID} | grep -oE '"ipAddress":"[A-Za-z0-9\.\/\?\=\&-_"+' | unic

# ログに出力されていたユーザー数
cat test.log | grep -oE '"user_is":"[A-Za-z0-9]"+,' | sort | unic | grep -ocE '"user_is":"[A-Za-z0-9]"+,'

# ログに出力されていた特定エラーのリクエストパラメーターから特定のキーの値を取得(-,_の値も取得)
cat test.log | grep -E '${ERROR_MESSAGE}' | grep -oE '"request_parameter":{"testKey":"[A-Za-z0-9\.\/\?\=\&-_]+"' | sort | unic -c | sort -nr

### ログ内の特定のユーザーの項目をカンマ区切りの値をソートして抽出
#### paste:行を結合するコマンド,-s:入力の各行を順番に繋げる,-d ',':繋ぎの区切り文字をカンマに指定,最後の` -`: ファイルではなく、パイプなどの標準入力を読む
cat test.log | grep -EA 2 "user_id: ユーザーID" | grep -oE "テストメッセージ: [0-9,]+" | grep -oE "[0-9,]+" | uniq | tr ',' '\n' | sort -n | tr '\n' ',' | paste -sd ',' -

# 該当のブランチ名の取得
echo $BRANCH_NAME | grep -oE 'TARGET_PREFIX(TEST1|TEST2|TEST3)-[0-9]+'

# 指定された文言を含む行数を取得
grep -c "CONDION_STRING" /path/to/test.log

# 指定された文言を含む行を除外
grep -v "CONDION_STRING" /path/to/test.log

# 指定された文言を含む行を除外(複数パターン)
grep -E -v "CONDION_STRING1|CONDION_STRING2" /path/to/test.log

# ファイル名を後方一致で検索
find ./ -type f -name '*Test.php'

# diffの出力
diff path/to/test1.log path/to/test2.log > test.txt
# 差分に`!`マークを付けて比較
diff -c path/to/test1.log path/to/test2.log > test.txt
# ユニファイド(unified)フォーマット(gitの差分表示に近い)
diff -u path/to/test1.log path/to/test2.log > test.txt
# 差分表示だけ出す場合(項目名に+,-が含まれていると避けに出力される為、正規表現でチェック)
## + はエスケープの必要有り
diff -u path/to/test1.log path/to/test2.log | grep -E "\b\+\b|\b-\b" > test.txt

### 行の先頭が+,-の行のみ取得(^)
diff -u path/to/test1.log path/to/test2.log | grep -E "^\+\b|^\-\b" > test.txt

### bashのプロセス置換による文字列の受け渡しの差分比較
diff -u <(echo 'test') <(echo 'test1') | grep -E "^\+\b|^\-\b"
diff -u <(echo "te\nst") <(echo "test") | grep -E "^\+\b|^\-\b"
diff -u <(echo "te\nst") <(echo "te\nst") | grep -E "^\+\b|^\-\b"

# ファイル間の重複している行の出力
# -uオプションでユニークを掛けている
# -12は`comm`コマンドの出力の1,2行目を非表示する。(3行目は両方のファイルにある行を出力する。)
comm -12 <(sort -u "$FILE_1") <(sort -u "$FILE_2")


# 対象ディレクトリ内のownerやgroupがapacheのファイルが含まれているディレクトリを探索
find /path/to/dir -type f -user apache -prinftf '%h\n' | sort -u

# 該当ファイル自体と所有権・権限も確認する場合
find /path/to/dir -type f -user apache -ls

# 配下のファイル数確認
find /path/to/dir | wc -l

# 配下のファイル数確認(ownerを指定)
find /path/to/dir -user apache | wc -l

```

## 調査関係

```shell
# ps(MacOSの場合は`-`がつかない)
ps -aux
## コマンド名で検索
ps -aux | grep $COMMAND_NAME

kill -9 $PID

# top
## プロセスIDで指定
top -p $PID

# du
## ディレクトリ内の容量の確認
du -h --max-depth=2 | sort -h
## ディスク容量の圧迫の確認
du -sh /var/log/**/*

# df
## 使用率の確認
df -hT -x tmpfs

# dig
dig google.com
## 逆引き
dig -x $IP

# ドメインやIPアドレスに対する登録者情報や管理情報を取得
whois $DOMAIN_OR_IP
```

## SSH

```shell
# ssh-agentに登録された秘密鍵の一覧
ssh-add -l
# 秘密鍵をエージェントへ追加
ssh-add ~/path/tp/test.pem
# use-keychainを使う場合
# ssh-add --apple-use-keychain ~/.ssh/id_rsa

# ssh-agentを利用して実行
ssh -A $USER@$IP_OR_HOST_NAME
# フィンガープリントの確認無し
ssh -A -o StrictHostKeyChecking=no $USER@$IP_OR_HOST_NAME
# SSH接続先のサーバーでコマンド実行
ssh -A -o StrictHostKeyChecking=no $USER@$IP_OR_HOST_NAME "echo 'test1' | echo 'test2'"

# known_hostsから特定のhostsを削除
ssh-keygen -R hostName

# ssh-agentのプロセス確認
ps aux | grep ssh

```

## 圧縮,SCP関連

```shell
# z: gzip方式の圧縮または展開を同時に行う
# c: 新しくアーカイブファイルを作成する
# v: 圧縮・展開するファイル名を表示する
# f: アーカイブファイル名を指定する
tar zcvf test.tar.gz

scp -i "$PEM_FILE" "$CURRENT_DIR/test.tar.gz" "$REMOTE_HOST:$REMOTE_DIR"

# 圧縮ファイルの解凍
tar xvzf $TARGET_ARCHIVE

```

## サーバー情報関係

```shell
# アーキテクチャ名(CPUの種類)を表示
uname -m
```

---

## サーバー容量確認、削減など

### MacOSなどログインユーザー内の使用容量の確認

```shell
du -d 1 -h ~
du -d 1 -h /Users/UserName/Library
du -d 1 -h /Users/UserName/Library/Containers
du -d 1 -h /Users/UserName/Library/Caches
```

### Docker のキャッシュ削除

```shell
### Dockerが使っているストレージ容量を確認
docker system df

### Build Cacheの削除
docker builder prune
```

---
