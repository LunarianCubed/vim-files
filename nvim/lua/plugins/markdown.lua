return {
  {
    "MeanderingProgrammer/render-markdown.nvim",
    lazy = false,
    dependencies = { "nvim-treesitter/nvim-treesitter", "nvim-tree/nvim-web-devicons" },
    opts = { latex = { enabled = false } },
  },
  {
    "iamcco/markdown-preview.nvim",
    lazy = false,
    build = function(plugin)
      local dir = plugin.dir
      if vim.fn.has("win32") == 1 then
        local version = vim.json.decode(table.concat(vim.fn.readfile(dir .. "/package.json"))).version
        local url = "https://github.com/iamcco/markdown-preview.nvim/releases/download/v" .. version .. "/markdown-preview-win.zip"
        local dest = dir .. "/app/bin"
        vim.fn.mkdir(dest, "p")
        local archive = vim.fn.tempname() .. ".zip"
        local download = vim.system({ "curl.exe", "-fsSL", "--retry", "3", url, "-o", archive }):wait()
        assert(download.code == 0, download.stderr)
        local unzip = vim.system({ "tar.exe", "-xf", archive, "-C", dest }):wait()
        vim.fn.delete(archive)
        assert(unzip.code == 0, unzip.stderr)
      else
        local version = vim.json.decode(table.concat(vim.fn.readfile(dir .. "/package.json"))).version
        local result = vim.system({ "bash", dir .. "/app/install.sh", "v" .. version }):wait()
        assert(result.code == 0, result.stderr)
      end
    end,
    init = function() vim.g.mkdp_open_to_the_world = 0 end,
  },
  {
    "dhruvasagar/vim-table-mode",
    lazy = false,
    init = function()
      vim.g.table_mode_corner = "|"
      vim.g.table_mode_disable_mappings = 1
    end,
  },
}
