local opt = vim.opt

--ファイル名表示
opt.title = true

--テキストの表示
opt.display = "lastline"
opt.wrap = true

--クリップボード連携
opt.clipboard:append({"unnamedplus"})

--括弧関連
opt.showmatch = true
opt.matchtime = 1

-- 行番号の表示
opt.number = true
--opt.relativenumber = true

-- タブとインデントの設定
opt.tabstop = 4
opt.shiftwidth = 4
opt.expandtab = true
opt.autoindent = true

-- 検索設定
opt.hlsearch = true
opt.incsearch = true
opt.ignorecase = true
opt.smartcase = true
opt.wrapscan = true
opt.gdefault = true

--カーソルの挙動
opt.virtualedit = "all"

--スペース可視化
opt.list = true
opt.listchars = 'tab:>-,space:-'

-- helpを新しいタブで開く
vim.api.nvim_create_autocmd("BufWinEnter", {
  pattern = "*",
  callback = function()
    if vim.bo.buftype == "help" then
      vim.cmd("wincmd T")
    end
  end,
})
