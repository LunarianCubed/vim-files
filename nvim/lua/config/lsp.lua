vim.diagnostic.config({
  virtual_text = true,
  update_in_insert = false,
  underline = true,
  severity_sort = true,
  float = { border = "rounded" },
})

vim.lsp.config('clangd', {
  cmd = {
    'clangd',
    '--clang-tidy',
    '--background-index',
    '--offset-encoding=utf-8',
  },
  root_markers = {
  ".clangd", ".clang-tidy", ".clang-format", "compile_commands.json", 
  "compile_flags.txt", "configure.ac", ".git" },
  filetypes = {'c', 'cpp', 'objc', 'objcpp', 'cuda'},
})
vim.lsp.enable('clangd')

vim.lsp.config('pyright', {
  cmd = { 'pyright-langserver', '--stdio' },

  root_markers = {
    'pyproject.toml',
    'setup.py',
    'setup.cfg',
    'requirements.txt',
    'Pipfile', 
    'pyrightconfig.json', 
    '.git',
  },

  filetypes = { 'python' },

  settings = {
    python = {
      analysis = {
        typeCheckingMode = "basic", -- "off" | "basic" | "strict"
        autoSearchPaths = true,
        useLibraryCodeForTypes = true,
        diagnosticMode = "workspace",
      },
    },
  },
})

vim.lsp.enable('pyright')
