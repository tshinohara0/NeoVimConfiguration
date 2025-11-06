-- 基本オプションの設定
require('options')

-- キーマップの設定
require('keymaps')

-- プラグインの設定
require('config.lazy')

-- 各種セットアップ（例：Tree-sitter, LSPなど）
--require('setup.treesitter')
require('setup.lspconfig')
