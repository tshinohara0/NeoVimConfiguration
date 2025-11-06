return {
  "nvim-tree/nvim-tree.lua",
  dependencies = { "nvim-tree/nvim-web-devicons" }, -- ファイルアイコン
  config = function()
    require("nvim-tree").setup({
      view = {
        width = 35,                -- ツリーの幅
        side = "left",             -- 左に表示
      },
      renderer = {
        highlight_git = true,      -- Git差分を色で表示
        icons = {
          show = {                 -- アイコンの表示制御
            file = true,
            folder = true,
            folder_arrow = true,
            git = true,
          },
        },
      },
      filters = {
        dotfiles = false,          -- ドットファイルを隠さない（trueにすると非表示）
      },
      actions = {
        open_file = {
          quit_on_open = false,    -- ファイルを開いてもツリーを閉じない
        },
      },
    })
  end,
}
