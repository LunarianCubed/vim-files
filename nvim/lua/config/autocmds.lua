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

-- listchars is window-local. Keep other whitespace markers intact.
vim.api.nvim_create_autocmd({ "FileType", "BufWinEnter", "WinEnter" }, {
  callback = function(ev)
    if vim.bo[ev.buf].buftype ~= "" then return end
    for _, win in ipairs(vim.fn.win_findbuf(ev.buf)) do
      vim.api.nvim_win_call(win, function()
        if vim.bo.filetype == "markdown" then
          vim.opt_local.listchars:remove("eol")
        else
          vim.opt_local.listchars:append({ eol = "$" })
        end
      end)
    end
  end,
})
