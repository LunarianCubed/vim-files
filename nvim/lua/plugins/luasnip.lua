return {
  "L3MON4D3/LuaSnip",
  dependencies = {
    "rafamadriz/friendly-snippets", -- ✅ 社区代码片段集
  },
  config = function()
    local luasnip = require("luasnip")

    -- VSCode 格式代码片段加载器（来自 friendly-snippets）
    require("luasnip.loaders.from_vscode").lazy_load()

    -- 可选：设置历史记录/事件等
    luasnip.config.set_config({
      history = true,
      updateevents = "TextChanged,TextChangedI",
      enable_autosnippets = true,
    })
  end,
}

