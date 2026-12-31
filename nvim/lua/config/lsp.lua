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
  },
  root_markers = {
  ".clangd", ".clang-tidy", ".clang-format", "compile_commands.json",
  "compile_flags.txt", "configure.ac", ".git" },
  filetypes = {'c', 'cpp', 'objc', 'objcpp', 'cuda'},
})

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

vim.lsp.config("marksman", {
  cmd = { "marksman", "server" },
  filetypes = { "markdown" },
  root_markers = { ".marksman.toml", ".git" },
})

for _, name in ipairs({ "clangd", "pyright", "marksman" }) do
  if vim.fn.executable(vim.lsp.config[name].cmd[1]) == 1 then
    vim.lsp.enable(name)
  end
end
