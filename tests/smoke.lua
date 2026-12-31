local function check()
  assert(vim.fn.has("nvim-0.13") == 1)
  assert(vim.v.errmsg == "", vim.v.errmsg)
  assert(vim.o.number and vim.o.relativenumber and vim.o.mouse == "a")
  assert(vim.api.nvim_get_hl(0, { name = "Normal" }).bg, "theme background")
  local samples = {
    c = "int main(void) { return 0; }",
    python = "def run(): return 42",
    java = "public class Example {}",
    html = "<h1>Hello</h1>",
    json = '{"key":true}',
    yaml = "key: true",
    markdown = "# Title",
  }
  for lang, line in pairs(samples) do
    vim.cmd("enew!")
    local buf = vim.api.nvim_get_current_buf()
    vim.api.nvim_buf_set_lines(buf, 0, -1, false, { line })
    vim.bo.filetype = lang
    local eol = vim.opt_local.listchars:get().eol
    assert(eol == (lang ~= "markdown" and "$" or nil), "EOL marker: " .. lang)
    local parser = assert(vim.treesitter.get_parser(buf, lang))
    local root = parser:parse()[1]:root()
    assert(not root:has_error(), lang)
    assert(vim.treesitter.highlighter.active[buf], "highlighter: " .. lang)
    local query = assert(vim.treesitter.query.get(lang, "highlights"))
    local total = 0
    for _ in query:iter_captures(root, buf) do total = total + 1 end
    assert(total > 0, lang)
    print(lang, total, "captures")
  end
  assert(vim.treesitter.language.add("markdown_inline"))
  vim.cmd("enew!")
  vim.bo.filetype = "markdown"
  for _, cmd in ipairs({ "MarkdownPreviewToggle", "RenderMarkdown", "TableModeToggle" }) do
    assert(vim.fn.exists(":" .. cmd) == 2, cmd)
  end
  vim.cmd("RenderMarkdown toggle")
  vim.cmd("RenderMarkdown toggle")
  vim.cmd("TableModeToggle")
  vim.cmd("TableModeToggle")
  for _, key in ipairs({ "ff", "fg", "fb", "fh", "fr", "mp", "mr", "mt" }) do
    assert(vim.fn.maparg(" " .. key, "n") ~= "", key)
  end
  assert(require("telescope.builtin").live_grep)
  assert(require("cmp"))
  local before = vim.api.nvim_get_current_buf()
  vim.cmd("MtB version")
  assert(before ~= vim.api.nvim_get_current_buf())
  vim.cmd("close")
  assert(vim.v.errmsg == "", vim.v.errmsg)
  print("PASS")
end
local ok, err = xpcall(check, debug.traceback)
if not ok then print(err) vim.cmd("cquit 1") end
vim.cmd("qa!")
