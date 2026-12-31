# Neovim • Linux / Windows

**[中文速查表](NEOVIM-ZH.md)** · [Markdown 笔记](NEOVIM-ZH.md#markdown-笔记) · [项目搜索](NEOVIM-ZH.md#项目搜索) · [插件与排错](NEOVIM-ZH.md#插件与排错)

One Lua configuration for Neovim 0.13.0 (Release). The last Vim configuration is in commit `9c1038f`. Only Neovim is maintained.

## Linux (including VMware guests)

Install git, curl, tar, a C compiler, CMake, Ninja, gettext, make, ripgrep and tree-sitter CLI 0.27.3 (upstream binary). Optional tools are fd, Marksman, clangd, pyright-langserver and a clipboard provider such as wl-clipboard or xclip. Use CaskaydiaMono Nerd Font Mono in your terminal. Run inside a user session.

```bash
git clone git@github.com:LunarianCubed/vim-files.git ~/vim-files
cd ~/vim-files
export PATH="$HOME/.local/bin:$PATH"
bash build-linux.sh
bash install.sh
source ~/vim-files/shell/nvim.sh
git config --global core.editor nvim
```

Persist the PATH and source lines in your shell profile. The installer links the repository's nvim directory into the standard XDG config location. It moves a prior configuration to a timestamped backup first. The source build installs in ~/.local. Linux CI includes the exact x86-64 tree-sitter CLI download and checksum.

## Windows

Use PowerShell with Git, MinGW-w64 (including libiconv), CMake 3.x, Ninja and Git's Unix tools available. Place MinGW before Git's usr/bin on PATH. Run `./build-windows.ps1` and add `%LOCALAPPDATA%\Programs\Neovim\bin` to user PATH. This build disables libintl message translations. Install ripgrep, fd, tree-sitter CLI, and optional language servers on PATH. Run `./install.ps1` to create the configuration junction. Dot-source shell/nvim.ps1 in PowerShell or source shell/nvim.sh in Git Bash. Use CaskaydiaMono NFM for Windows Terminal.

## Editing

Tokyo Night Storm uses its own background. Hybrid line numbers and mouse input are enabled. Markdown hides the end-of-line marker. Space ff and Space fg search from the nearest Git root of the current file, falling back to the working directory. Unnamed buffers use the working directory to locate the root. These shortcuts leave the working directory unchanged.

Space is Leader. Use ff / fg / fb / fh / fr for files, text, buffers, help and recent files. Use e for Neo-tree. Markdown adds mp for local browser preview (including Mermaid), mr for inline rendering and mt for table editing. Use gd, gr, K and Space rn for LSP navigation, references, hover and rename. Place .marksman.toml or .git at the notebook root. Use gcc and gc for built-in commenting. :MtB version shows command output in a scratch window.

C, Python, Java, HTML, JSON, YAML and Markdown have parser-based highlighting. Markdown also uses markdown_inline. C/C++, Python and Markdown language servers are enabled when present. Java highlighting works without a JDK language server. Desktop preview requires a browser. On a headless guest use inline rendering.

## Maintenance

After git pull run the installer again to restore locked plugins, install missing parsers and run tests. For deliberate upgrades use :Lazy update and :TSUpdate, restart, then run `nvim --headless "+luafile tests/smoke.lua"` and review lazy-lock.json. Keep machine-specific data outside the repository. The shell helpers alias vi, vim and vimdiff and set EDITOR and VISUAL.
