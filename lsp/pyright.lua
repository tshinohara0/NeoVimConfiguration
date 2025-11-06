return {
  -- Command and arguments to start the server.
  cmd = { "pyright-langserver", "--stdio" },

  -- Filetypes to automatically attach to.
  filetypes = { 'python' },

  -- Sets the "root directory" to the parent directory of the file in the
  -- current buffer that contains either a ".luarc.json" or a
  -- ".luarc.jsonc" file. Files that share a root directory will reuse
  -- the connection to the same LSP server.
  -- Nested lists indicate equal priority, see |vim.lsp.Config|.
  root_markers = { 'pyproject.toml', '.git' },

  --root_markers = { "pyproject.toml"}--, "setup.py", "setup.cfg"}--, ".git" }

  -- Specific settings to send to the server. The schema for this is
  -- defined by the server. 
  -- can be found here https://microsoft.github.io/pyright/#/command-line?id=json-output
  --settings = {
  --
  --}
}
