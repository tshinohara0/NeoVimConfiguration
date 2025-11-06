-- This actually just enables the lsp servers.
-- The configuration is found in the lsp folder inside the nvim config folder,
-- so in ~.config/lsp/lua_ls.lua for lua_ls, for example.
vim.lsp.enable('lua_ls')
vim.lsp.enable('pyright')

--ログレベルを落として検証
vim.lsp.set_log_level("DEBUG")

vim.api.nvim_create_autocmd('LspAttach', {
  callback = function(ev)
    local opts = { buffer = ev.buf, silent = false }
    -- 定義ジャンプなど（任意）
    vim.keymap.set('n', 'gD', vim.lsp.buf.definition, opts)
    
    -- 💡 ホバー情報の表示（これを追加）
    vim.keymap.set('n', 'K', vim.lsp.buf.hover, opts)
    
    -- （必要に応じて他の機能も）
    vim.keymap.set('n', 'gr', vim.lsp.buf.references, opts)
    vim.keymap.set('n', '<leader>rn', vim.lsp.buf.rename, opts)

    local client = vim.lsp.get_client_by_id(ev.data.client_id)
    if client and client:supports_method(vim.lsp.protocol.Methods.textDocument_completion) then
      vim.opt.completeopt = {'menu', 'menuone', 'noinsert', 'fuzzy', 'popup' }
      vim.lsp.completion.enable(true, client.id, ev.buf, { autotrigger = true })
      vim.keymap.set('i', '<C-Space>', function()
        vim.lsp.completion.get()
      end)
    end
  end,
})

-- Diagnostics
vim.diagnostic.config({
  -- Use the default configuration
  virtual_lines = true

  -- Alternatively, customize specific options
  --virtual_lines = {
    -- Only show virtual line diagnostics for the current cursor line
    --current_line = true,
  --},
})
