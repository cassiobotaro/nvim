vim.pack.add {
  'https://github.com/neovim/nvim-lspconfig',
  'https://github.com/mason-org/mason.nvim',
  'https://github.com/folke/lazydev.nvim',
  'https://github.com/b0o/schemastore.nvim', -- JSON/YAML schemas from SchemaStore for jsonls/yamlls
}

require('lazydev').setup {
  library = {
    { path = '${3rd}/luv/library', words = { 'vim%.uv' } },
  },
}

-- This is where you enable features that only work
-- if there is a language server active in the file
vim.api.nvim_create_autocmd('LspAttach', {
  desc = 'LSP actions',
  callback = function(event)
    local function map(keys, fn, desc)
      vim.keymap.set('n', keys, fn, { buf = event.buf, desc = desc })
    end

    local fzf = require 'fzf-lua'
    map('gd', fzf.lsp_definitions, 'Go to definition')
    map('grt', fzf.lsp_typedefs, 'Go to type definition')
    map('grr', fzf.lsp_references, 'List references')
    map('gri', fzf.lsp_implementations, 'Go to implementation')
    vim.keymap.set({ 'n', 'x' }, 'gra', fzf.lsp_code_actions, { buf = event.buf, desc = 'Code action' })
    map('gs', vim.lsp.buf.signature_help, 'Signature help')
    map('gy', fzf.lsp_document_symbols, 'Document symbols')
    map('gW', fzf.lsp_live_workspace_symbols, 'Workspace symbols')

    -- the global 'foldexpr' (treesitter) stays as the fallback
    local client = assert(vim.lsp.get_client_by_id(event.data.client_id))
    if client:supports_method 'textDocument/foldingRange' then
      for _, win in ipairs(vim.fn.win_findbuf(event.buf)) do
        vim.wo[win][0].foldexpr = 'v:lua.vim.lsp.foldexpr()'
      end
    end
  end,
})

vim.lsp.inlay_hint.enable()
vim.keymap.set('n', '<leader>th', function()
  vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled())
end, { desc = 'Toggle inlay hints' })

require('mason').setup {
  ui = {
    icons = {
      package_installed = '✓',
      package_uninstalled = '✗',
      package_pending = '⟳',
    },
  },
}

-- installing linters/lsp/formatters
local packages = {
  'bash-language-server',
  'css-lsp',
  'docker-language-server',
  'eslint-lsp',
  'gofumpt',
  'goimports',
  'gopls',
  'html-lsp',
  'json-lsp',
  'lua-language-server',
  'prettier',
  'ruff',
  'shellcheck',
  'shfmt',
  'stylua',
  'tombi',
  'tsc',
  'ty',
  'yaml-language-server',
}
local registry = require 'mason-registry'
vim.schedule(function()
  registry.refresh(function()
    for _, pkg in pairs(packages) do
      if not registry.is_installed(pkg) then
        local ok, p = pcall(registry.get_package, pkg)
        if ok then
          p:install()
        end
      end
    end
  end)
end)

-- nvim detects compose files as plain yaml, and docker_language_server only
-- attaches to yaml.docker-compose
vim.filetype.add {
  pattern = {
    ['.*/compose%.[%w%-_.]*ya?ml'] = 'yaml.docker-compose',
    ['.*/docker%-compose%.[%w%-_.]*ya?ml'] = 'yaml.docker-compose',
  },
}

vim.lsp.enable {
  'bashls',
  'cssls',
  'docker_language_server',
  'eslint',
  'gopls',
  'html',
  'jsonls',
  'lua_ls',
  'ruff',
  'tombi',
  'tsc',
  'ty',
  'yamlls',
}

vim.diagnostic.config {
  severity_sort = true,
  virtual_text = false,
  -- show the full message below the cursor line only, instead of trailing
  -- virtual text on every diagnostic
  virtual_lines = { current_line = true },
  signs = {
    text = {
      [vim.diagnostic.severity.ERROR] = '✘',
      [vim.diagnostic.severity.WARN] = '▲',
      [vim.diagnostic.severity.HINT] = '⚑',
      [vim.diagnostic.severity.INFO] = '»',
    },
  },
}
