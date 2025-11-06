local set = vim.keymap.set

vim.g.mapleader = " "

--モード切替
set('i', 'jj', '<ESC>')

--括弧の自動補完
vim.keymap.set('i', '{', '{}<LEFT>')
vim.keymap.set('i', '[', '[]<LEFT>')
vim.keymap.set('i', '(', '()<LEFT>')
vim.keymap.set('i', '"', '""<LEFT>')

--nvim-treeのツリーをスペース＋eで開閉する
vim.keymap.set('n', '<leader>e', ':NvimTreeToggle<CR>', { desc = "Toggle file tree" })
