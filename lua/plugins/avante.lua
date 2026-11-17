return {
  {
    "yetone/avante.nvim",
    event = "VeryLazy",
    lazy = false,
    version = false,
    commit = "release-v0.4",
    opts = {
      -- Указываем DeepSeek как основного провайдера
      provider = "deepseek",
      -- Можно также указать его для авто-подсказок
      auto_suggestions_provider = "deepseek",
      vendors = {
        deepseek = {
          __inherited_from = "openai",
          api_key_name = "DEEPSEEK_API_KEY", -- Имя переменной окружения с ключом
          endpoint = "https://api.deepseek.com",
          model = "deepseek-coder", -- Или "deepseek-chat" в зависимости от задачи
        },
      },
    },
    build = "make",
    dependencies = {
      "nvim-treesitter/nvim-treesitter",
      "stevearc/dressing.nvim",
      "nvim-lua/plenary.nvim",
      "MunifTanjim/nui.nvim",
      "nvim-tree/nvim-web-devicons",
      "zbirenbaum/copilot.lua",
      "HakonHarnes/img-clip.nvim",
      "MeanderingProgrammer/render-markdown.nvim",
    },
  },
}
