local capabilities = vim.lsp.protocol.make_client_capabilities()

capabilities = require('blink.cmp').get_lsp_capabilities()

return {
  cmd = { 'texlab' },
  filetypes = { 'tex', 'plaintex', 'bib' },
  root_markers = { '.git', '.latexmkrc', '.tex', '.texlabroot' },
  capabilities = capabilities,
  settings = {
    texlab = {
      build = {
        executable = 'latexmk',
        args = {
          '-lualatex',
          '-file-line-error',
          '-synctex=1',
          '-interaction=nonstopmode',
          '%f'
        },
        onSave = false,
        forwardSearchAfter = false,
      },
      chktex = {
        onOpenAndSave = false,
        onEdit = false,
      },
      latexFormatter = 'latexindent',
      latexindent = {
        ['local'] = nil,
        modifyLineBreaks = false,
      },
      bibtexFormatter = 'texlab',
      formatterLineLength = 80,
    },
  }
}
