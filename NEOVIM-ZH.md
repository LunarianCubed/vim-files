# Neovim 中文速查表

适用本仓库的 Neovim 0.13 配置，Linux 和 Windows 共用。**先按 `Esc` 回普通模式**。`Space mp` 表示依次按空格、`m`、`p`，不用同时按。`Ctrl+w h` 表示按下组合键，松开后按 `h`。大小写有区别。以 `:` 开头的命令输完按回车。

[Markdown 笔记](#markdown-笔记) · [项目搜索](#项目搜索) · [日常编辑](#日常编辑) · [窗口与文件](#窗口与文件) · [代码与补全](#代码与补全) · [插件与排错](#插件与排错)

## Markdown 笔记

[链接与引用](#写一篇带链接的笔记) · [表格](#表格编辑与转换) · [Mermaid 与公式](#图表公式与任务列表)

| 想做什么 | 按键或命令 | 用法 |
| --- | --- | --- |
| 看源码或恢复美化 | `Space mr` | 默认自动渲染。此键切换全局渲染状态，只改显示，不会改写文件 |
| 只切换当前文件 | `:RenderMarkdown buf_toggle` | 对照两份笔记时使用 |
| 看浏览器预览 | `Space mp` | 再按一次切换，适合 Mermaid、公式和整体排版 |
| 编辑表格 | `Space mt` | 当前文件启用或关闭表格模式，默认关闭 |
| 立即对齐表格 | `:TableModeRealign` | 光标放在表内，会修改文本 |
| 按标题浏览 | `gO` | 大写 O。打开当前文档大纲，回车跳转，`:lclose` 关闭列表 |
| 跳过一节 | `]]` / `[[` | 下一节 / 上一节，普通模式使用 |
| 打开链接目标 | `gd` | 光标放在链接目标文字上，`Ctrl+o` 返回 |
| 查谁引用此处 | `gr` | 在可解析的链接或标题上查询引用 |
| 看链接信息或诊断 | `K` / `Space ls` | 悬浮信息 / 当前行诊断 |
| 在笔记库找内容 | `Space fg` | 输入关键词，回车跳到匹配行 |

`Space mp`、`Space mr`、`Space mt` 只在 Markdown 缓冲区绑定。用 `:set filetype?` 检查，应显示 `filetype=markdown`。临时指定可用 `:setlocal filetype=markdown`。本配置在 Markdown 中隐藏行尾 `$`，其他文件保留。

### 写一篇带链接的笔记

1. 在笔记库运行 `nvim index.md`。用 `:vsplit target.md` 打开右侧文件，输入 `# 目标笔记`，按 `Esc` 后执行 `:w`。
2. 按 `Ctrl+w h` 回到左侧，输入下面两种链接之一，保存。插入模式输入 `[[` 后可用 `Ctrl+n` 请求补全，`Tab` 选择，回车确认。
3. 光标放在 `target` 上按 `gd`，再用 `Ctrl+o` 返回。要查其他笔记对目标的引用，用 `gr`。要找未写成链接的普通文字，用 `Space fg`。

```markdown
[目标笔记](target.md)
[[target]]
```

**Marksman** 是外部 Markdown 语言服务器。把 `.marksman.toml`（可为空）或 `.git` 放在笔记库根目录，便于跨文件索引。`.marksman.toml` 只影响 Marksman，不改变 Telescope 搜索范围。普通 Markdown 链接适合 GitHub 阅读，Wiki 链接在不同阅读器中的支持有差异。

### 表格编辑与转换

**已有表格**　按 `Space mt`，编辑单元格后按 `Esc`，光标停在表内稍等自动对齐，或执行 `:TableModeRealign`。需要看清竖线时先按 `Space mr`。完成后 `:w` 保存。

```markdown
| 语言   | 工具    |
| ------ | ------- |
| C      | clangd  |
| Python | Pyright |
```

**把逗号分隔文本转成表格**　将下面三行粘进空文件，光标移到首行，按 `V2j` 选中三行，再按 `:`。Neovim 自动填入选区范围，接着只输入 `Tableize` 并回车。最后在表头下补一行 `| --- | --- |`，执行 `:TableModeRealign`。

```text
语言,工具
C,clangd
Python,Pyright
```

- 完整选区命令是 `:'<,'>Tableize`，默认按逗号分隔。本版本不要额外追加逗号。转换不合预期可按 `u` 撤销。
- 本配置关闭了 vim-table-mode 自带映射。请用 `Space mt` 或 `:TableModeEnable`、`:TableModeDisable`，不用照搬插件教程的默认键。
- render-markdown.nvim 负责显示，vim-table-mode 负责修改表格文本。只想看排版时不必开启表格模式。

### 图表、公式与任务列表

把下面的内容复制进 `.md` 文件，保存后按 `Space mp`。浏览器预览由 markdown-preview.nvim 提供，默认仅本机访问。编辑器内未启用 LaTeX 转换。无桌面的 Linux 环境可继续用行内渲染。

````markdown
## 迁移检查
- [x] 安装解析器
- [ ] 验证跨文件跳转

```mermaid
graph LR
  A[编辑] --> B[预览]
  B --> C[提交]
```

$$
a^2 + b^2 = c^2
$$
````

- `:MarkdownPreview` 启动，`:MarkdownPreviewStop` 停止，`:MarkdownPreviewToggle` 对应 `Space mp`。
- `:RenderMarkdown enable` / `:RenderMarkdown disable` 明确开启 / 关闭行内渲染。
- 勾选任务可在原文模式把光标放在方括号之间的空格上，按 `rx`。取消时移到 `x` 上，按 `r` 再按空格。这里的 `r` 是普通模式的单字符替换。

## 项目搜索

| 普通模式 | telescope.nvim 功能 |
| --- | --- |
| `Space ff` | 按文件名模糊查找 |
| `Space fg` | 用 ripgrep 实时全文检索，支持正则 |
| `Space fb` | 已打开的缓冲区 |
| `Space fr` | 最近打开的文件 |
| `Space fh` | 搜索 Neovim 和插件的帮助标签 |

**搜索范围**　`Space ff` 和 `Space fg` 从当前文件向上找最近的 `.git`。未命名或特殊缓冲区从当前工作目录开始找。找不到仓库时回退到 `:pwd` 显示的目录。搜索不会修改工作目录。

要只查子目录，先用 `:lcd 路径` 切换当前窗口的工作目录，再直接执行 `:Telescope live_grep` 或 `:Telescope find_files`。这两个命令不经过仓库快捷键的根目录逻辑。查光标下的词可用 `:Telescope grep_string`。

| 搜索框内 | 操作 |
| --- | --- |
| `Ctrl+n` / `Ctrl+p` | 下一条 / 上一条 |
| `Ctrl+d` / `Ctrl+u` | 预览向下 / 向上滚动 |
| `Enter` | 打开结果 |
| `Ctrl+v` / `Ctrl+x` / `Ctrl+t` | 左右分屏 / 上下分屏 / 新标签页打开 |
| `Ctrl+q` | 将结果送到 Quickfix 列表并打开 |
| `Ctrl+c` | 插入模式直接关闭搜索框 |

**逐条核对匹配**　`Space fg` 搜索 → `Ctrl+q` → `:cnext` / `:cprev` 遍历 → `:cclose` 关闭列表。`:copen` 重新打开。标题大纲使用独立的位置列表，对应用 `:lnext`、`:lprev`、`:lopen`、`:lclose`。

## 日常编辑

| 任务 | 按键或命令 |
| --- | --- |
| 打开、新建、保存 | `:e 路径`、`:w`、`:saveas 新路径` |
| 保存退出 / 关闭 / 放弃修改 | `:wq` / `:q` / `:q!`（丢弃未保存修改，谨慎使用） |
| 保存全部 / 全部退出 | `:wa` / `:qa` |
| 插入与换行 | `i` 光标前，`a` 光标后，`I` 行首非空处，`A` 行尾，`o` / `O` 下方 / 上方新行 |
| 选择 | `v` 字符，`V` 整行，`Ctrl+v` 矩形选区（终端可能拦截） |
| 移动 | `w` / `b` 下一个 / 上一个词首，`0` / `$` 行首 / 行尾，`gg` / `G` 文件首 / 尾 |
| 长行与混合行号 | `gj` / `gk` 按屏幕行移动，`5j` 下移 5 个实际行，`42G` 到第 42 行 |
| 复制、删除、粘贴 | `yy` 复制行，`dd` 删除行，`p` / `P` 在后 / 前粘贴。默认使用系统剪贴板，Linux 需要剪贴板工具 |
| 保留剪贴板删除 | 普通模式 `x` 删除一个字符且不覆盖寄存器，`"_dd` 删除整行且不覆盖寄存器 |
| 修改文本对象 | `ciw` 改单词，`ci"` 改双引号内文本，`ci(` 改括号内文本，`dip` 删除段落内部 |
| 撤销、恢复、重复 | `u`、`Ctrl+r`、`.` |
| 注释 | `gcc` 切换当前行，选中多行后 `gc`，使用 Neovim 内置注释功能 |
| 数字加减 | `Space +` / `Space -` |
| 搜索 | `/关键词` 向下，`?关键词` 向上，`n` / `N` 同向 / 反向，`Space nh` 清除高亮 |
| 替换 | `:%s/旧/新/gc` 全文逐处确认，`y` 替换、`n` 跳过、`q` 结束。选区按 `:` 后输入 `s/旧/新/gc` |
| 查看帮助 | `:help 主题`，如 `:help text-objects`。帮助标签上用 `Ctrl+]` 跳转，`Ctrl+o` 返回 |

### flash.nvim 快速跳转

- `s` → 输入目标的几个字符 → 按屏幕标签跳转。`Esc` 取消。普通、可视和操作符等待模式都可用。
- `S` 按 Tree-sitter 语法节点选择范围，例如 `yS` 再按标签复制语法块。
- `r` 仅在等待操作对象时触发远程操作，例如 `yr` 后选远处目标，再用 `iw` 复制单词。`R` 在可视或操作符等待模式按语法树搜索。
- 本配置覆盖了普通模式的 `s`、`S`，想替换一个字符并继续输入可用 `cl`，改整行可用 `cc`。

## 窗口与文件

| 对象 | 按键或命令 |
| --- | --- |
| 分屏 | `Space sv` 左右，`Space sh` 上下，`Space se` 均分，`Space sx` 关闭当前窗口 |
| 窗口移动 | `Ctrl+w` 后按 `h` / `j` / `k` / `l`，依次向左 / 下 / 上 / 右 |
| 打开另一文件 | `:vsplit 路径` 左右分屏，`:split 路径` 上下分屏 |
| 缓冲区 | `Space bn` 下一个，`Space bp` 上一个，`Space bd` 移除当前缓冲区（不删除磁盘文件） |
| 列出与切换 | `:ls` 查看编号，`:b 3` 切到 3 号，`Ctrl+^` 切回交替文件 |
| 标签页 | `Space Tab o` 新建，`Space Tab x` 关闭，`Space Tab n` / `Space Tab p` 下一个 / 上一个 |
| 标签页别名 | `Space Tab ]` / `Space Tab [` 下一个 / 上一个。这里的 `Tab` 是制表键 |

### neo-tree.nvim 文件树

`Space e` 切换文件树，`:Neotree reveal` 定位当前文件。以下按键只在树内使用。

| 按键 | 功能 |
| --- | --- |
| `Enter` / `C` | 打开文件、展开目录 / 收起节点 |
| `s` / `S` | 左右 / 上下分屏打开文件 |
| `a` / `r` / `d` | 新建 / 重命名 / 删除磁盘文件，注意确认目标 |
| `y` / `p` | 在文件树内复制 / 粘贴 |
| `.` / `Backspace` | 以当前目录为根 / 上一级 |
| `H` / `R` | 切换过滤显示 / 刷新 |
| `?` / `q` | 查看映射 / 关闭文件树 |

## 代码与补全

**高亮与语言服务分开配置。** nvim-treesitter 管理的解析器已覆盖 C、Python、Java、HTML、JSON、YAML、Markdown 等，Markdown 同时使用 `markdown_inline`。clangd 服务 C/C++，Pyright 服务 Python，Marksman 服务 Markdown。Java、HTML、JSON、YAML 当前只配置高亮，未额外启用对应语言服务器。

| 普通模式 | LSP 操作，实际能力取决于服务器 |
| --- | --- |
| `gd` / `gi` / `gr` | 定义 / 实现 / 引用。`gr` 也是其他按键的前缀，可能稍等才响应，可用 `grr` |
| `K` | 悬浮文档 |
| `Ctrl+o` / `Ctrl+i` | 沿跳转历史返回 / 前进 |
| `Space lr` 或 `Space rn` | 符号重命名 |
| `Space la` | 代码操作 |
| `Space lf` | 异步格式化，要求服务端支持 |
| `Space ls` | 显示当前行诊断 |
| `]d` / `[d` | 下一条 / 上一条诊断 |

### nvim-cmp、LuaSnip 与自动配对

| 插入模式 | 行为 |
| --- | --- |
| `Ctrl+n` / `Ctrl+p` | 请求补全，列表出现后选下一项 / 上一项 |
| `Tab` / `Shift+Tab` | 有菜单时切换候选。无菜单时展开片段或在占位符间前进 / 后退 |
| `Enter` | 确认候选，未手动选择也可能接受第一项 |
| `Ctrl+e` | 取消补全。只想换行时先取消，再按回车 |
| `Ctrl+y` | 确认已选候选 |

- **LuaSnip** 展开片段，**friendly-snippets** 提供模板，**cmp_luasnip** 把模板放入补全菜单。
- **cmp-nvim-lsp**、**cmp-buffer**、**cmp-path** 分别提供语言服务、已有文本和文件路径候选。`/` 搜索补全来自缓冲区，`:` 命令行使用 **cmp-path** 和 **cmp-cmdline**。
- **nvim-autopairs** 补齐括号和引号，并处理部分函数候选的括号。输入成对符号后可直接在中间编辑。

## 插件与排错

| 需求 | 命令或处理方法 |
| --- | --- |
| 管理插件 | `:Lazy` 查看状态，`:Lazy restore` 按锁文件恢复，`:Lazy update` 主动升级并可能改写锁文件 |
| 补齐语法解析器 | `:InstallParsers` 安装本仓库定义的解析器，`:TSUpdate` 更新。完成后重新打开文件 |
| 检查高亮 | `:Inspect` 查光标下的高亮组，`:InspectTree` 看语法树 |
| 查消息 | noice.nvim 接管消息和命令行，nvim-notify 显示通知。`:Noice history` 历史，`:Noice last` 最近一条，`:Noice errors` 错误，`:Noice dismiss` 收起 |
| 读长输出 | `:MtB version` 或 `:MessagesToBuffer messages` 放到只读浮窗，按 `q` 关闭 |
| 查按键来源 | `:verbose nmap <Space>mt`、`:verbose nmap gd`、`:verbose imap <Tab>`。在相关文件和模式加载后查询 |
| 查服务 | `:checkhealth vim.lsp`，或用 `:lua vim.print(vim.tbl_map(function(c) return c.name end, vim.lsp.get_clients({bufnr=0})))` 查看当前缓冲区的客户端名称 |
| 查依赖 | `:checkhealth`。全文检索需要 `rg`，解析器安装需要 `tree-sitter`、C 编译器、`curl` 和 `tar` |
| 临时切换主题 | `:colorscheme tokyonight-storm` 恢复 tokyonight.nvim 的 Storm 配色。nvim-web-devicons 提供图标，方框乱码时检查终端是否使用 CaskaydiaMono NFM |
| 查配置目录 | `:echo stdpath('config')`。重启前保存修改；`nvim --clean` 可在终端启动无个人配置的对照环境 |

**无需单独操作的依赖**　plenary.nvim 为 Telescope、Neo-tree 等提供通用函数，nui.nvim 为 Neo-tree、Noice 等提供界面组件。由 lazy.nvim 统一管理。

### 终端入口

```bash
nvim notes.md             # 打开笔记
nvim +42 main.c           # 定位到第 42 行
nvim -O old.md new.md     # 左右分屏
nvim -d old.md new.md     # 对比两个文件
```

加载仓库的 [Bash](shell/nvim.sh) 或 [PowerShell](shell/nvim.ps1) 配置后，`vi` 和 `vim` 指向 `nvim`，`vimdiff` 对应 `nvim -d`。对比时用 `]c` / `[c` 在差异间移动。

[安装与同步](README.md) · [通用映射](nvim/lua/config/keymaps.lua) · [Markdown 映射](nvim/lua/config/autocmds.lua) · [插件配置](nvim/lua/plugins) · [锁定版本](nvim/lazy-lock.json)
