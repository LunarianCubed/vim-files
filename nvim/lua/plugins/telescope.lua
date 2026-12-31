local function project_picker(name)
  return function()
    local cwd = vim.fn.getcwd()
    local file = vim.api.nvim_buf_get_name(0)
    local source = vim.bo.buftype == "" and file ~= "" and file or cwd
    local root = vim.fs.root(source, ".git") or cwd
    require("telescope.builtin")[name]({ cwd = root })
  end
end

return {
  "nvim-telescope/telescope.nvim",
  dependencies = { "nvim-lua/plenary.nvim", "nvim-tree/nvim-web-devicons" },
  cmd = "Telescope",
  keys = {
    { "<leader>ff", project_picker("find_files"), desc = "Find files" },
    { "<leader>fg", project_picker("live_grep"), desc = "Search text" },
    { "<leader>fb", "<cmd>Telescope buffers<cr>", desc = "Buffers" },
    { "<leader>fh", "<cmd>Telescope help_tags<cr>", desc = "Help" },
    { "<leader>fr", "<cmd>Telescope oldfiles<cr>", desc = "Recent files" },
  },
  opts = {},
}
