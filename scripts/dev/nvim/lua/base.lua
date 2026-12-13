-- 文字コードをUTF-8
vim.scriptencoding = 'utf-8'
vim.opt.encoding = 'utf-8'
vim.opt.fileencoding = 'utf-8'
-- ファイルの改行コードをLFに統一
vim.opt.fileformat = 'unix'

vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
-- タブキーを押したときに挿入されるスペースの数
-- vim.opt.smarttab = 4
-- インデントを自動的に調整する
vim.opt.smartindent = true
vim.opt.autoindent = true
vim.opt.expandtab = true

-- バックスペースキーでインデント、行頭、改行コードの手前まで削除可能にする
vim.opt.backspace = 'indent,eol,start'

vim.opt.showmatch = true
vim.opt.matchtime = 1

-- 検索時に大文字と小文字を区別しない
-- vim.opt.ignorecase = true
-- 検索パターンに大文字が含まれている場合は大文字と小文字を区別する
vim.opt.smartcase = true
-- 検索時にインクリメンタルサーチを有効にする
vim.opt.incsearch = true
-- 検索時にヒットした箇所をハイライトする
vim.opt.hlsearch = true
-- 検索時にファイルの終端から先頭に戻る
vim.opt.wrapscan = true

-- 折り返し表示を有効にする
vim.opt.wrap = true

-- 編集中のファイルに行番号を表示する
vim.wo.number = true

-- 不必要なswapファイルを作成させない
vim.opt.swapfile = false

-- 検索設定
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.hlsearch = true
vim.opt.incsearch = true

