local capabilities = vim.lsp.protocol.make_client_capabilities()

capabilities = require('blink.cmp').get_lsp_capabilities()

return {
  cmd = { 'basedpyright-langserver', '--stdio' },

  filetypes = { 'python' },

  root_markers = { 
    'pyproject.toml', 
    'setup.py', 
    'setup.cfg', 
    'requirements.txt', 
    '.git' 
  },

  capabilities = capabilities,

  settings = {
    basedpyright = {
      analysis = {
        autoSearchPaths = true,
        useLibraryCodeForTypes = true,
        diagnosticMode = 'openFilesOnly',
        typeCheckingMode = 'standard',
      },
    },
  },
}
