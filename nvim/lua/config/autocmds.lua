vim.api.nvim_create_autocmd("FileType", {
  pattern = "markdown",
  callback = function(ev)
    local function bind(key, cmd)
      vim.keymap.set("n", "<leader>m" .. key, "<cmd>" .. cmd .. "<cr>", { buf = ev.buf, desc = cmd })
    end
    bind("p", "MarkdownPreviewToggle")
    bind("r", "RenderMarkdown toggle")
    bind("t", "TableModeToggle")
  end,
})
