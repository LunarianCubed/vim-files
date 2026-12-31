
local opt = vim.opt

opt.wrap = true
opt.linebreak = true

opt.number = true
opt.relativenumber = false
opt.list = true
opt.listchars = {
    eol = "$",
}

opt.tabstop = 4
opt.expandtab = true
opt.shiftwidth = 4
opt.termguicolors = true
opt.scrolloff=25
opt.cursorline = true

opt.wildignorecase = true
opt.ignorecase = true
opt.smartcase = true
opt.wildignore = { "*.o", "*.a", "__pycache__" }
opt.clipboard = "unnamedplus"

opt.mouse=""
opt.guifont = "CaskaydiaMono NFM:h12"
