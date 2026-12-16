require("nvchad.configs.lspconfig").defaults()

local servers = { "html", "cssls", "ts_ls", "svelte", "roslyn_ls", "pyright", "jsonls" }
vim.lsp.enable(servers)

-- Auto-suggest/validate against schemas picked by filename from schemastore.org
local schemastore = require "schemastore"
vim.lsp.config("jsonls", {
  settings = { json = { schemas = schemastore.json.schemas(), validate = { enable = true } } },
})

local cli_config_root = vim.env.CLI_CONFIG_ROOT
if cli_config_root then
  vim.lsp.config('roslyn_ls', {
    cmd = {
      'dotnet',
      vim.fs.joinpath(cli_config_root, 'current/path/Microsoft.CodeAnalysis.LanguageServer.osx-arm64.5.4.0-2.26080.13.nupkg/content/LanguageServer/osx-arm64/Microsoft.CodeAnalysis.LanguageServer.dll'),
    '--logLevel',
    'Information',
    '--extensionLogDirectory',
    vim.fs.joinpath(vim.uv.os_tmpdir(), 'roslyn_ls/logs'),
    '--stdio'
    }
  })
end

-- read :h vim.lsp.config for changing options of lsp servers

