local capabilities = vim.lsp.protocol.make_client_capabilities()

capabilities = require('blink.cmp').get_lsp_capabilities()

return {
  cmd = { 'bunx', '--bun', 'vscode-html-language-server', '--stdio' },
  filetypes = { 'html', 'templ' },
  root_markers = { '.git', 'package.json' },
  capabilities = capabilities,
  init_options = {
    configurationSection = { "html", "css", "javascript" },
    embeddedLanguages = { css = true, javascript = true },
    provideFormatter = true,
  }
}
