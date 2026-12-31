local path = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.uv.fs_stat(path) then
  local result = vim.system({
    "git", "clone", "--filter=blob:none", "--branch=stable",
    "https://github.com/folke/lazy.nvim.git", path,
  }, { text = true }):wait()
  assert(result.code == 0, result.stderr)
end
vim.opt.rtp:prepend(path)
require("lazy").setup({ spec = { { import = "plugins" } }, concurrency = 5, rocks = { enabled = false } })
