return {
  "nvim-treesitter/nvim-treesitter",
  branch = "main",
  lazy = false,
  init = function()
    if vim.fn.has("win32") == 1 and not vim.env.CC and vim.fn.executable("gcc") == 1 then
      vim.env.CC = "gcc"
    end
  end,
  build = ":TSUpdate",
  config = function()
    local ts = require("nvim-treesitter")
    local languages = {
      "c", "cpp", "python", "java", "html", "json", "yaml",
      "markdown", "markdown_inline", "lua", "bash", "javascript", "vim",
    }
    vim.api.nvim_create_user_command("InstallParsers", function()
      ts.install(languages):wait(300000)
    end, {})
    vim.api.nvim_create_autocmd("FileType", {
      callback = function(ev)
        local lang = vim.treesitter.language.get_lang(ev.match)
        if lang and vim.treesitter.language.add(lang) then
          vim.treesitter.start(ev.buf, lang)
        end
      end,
    })
  end,
}

