return {
  {
    "avante-corp/avante.nvim",
    event = "VeryLazy",
    lazy = false,
    version = false,
    tag = "v0.5.0",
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
    build = function()
      -- Используем vim.system для выполнения make, устанавливаем тайм-аут 10 минут
      local result = vim
        .system({ "make" }, { timeout = 600000, cwd = vim.fn.expand("~/.local/share/nvim/lazy/avante.nvim") })
        :wait()
      if result.code ~= 0 then
        vim.notify("avante.nvim build failed: " .. (result.stderr or ""), vim.log.levels.ERROR)
      end
    end,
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
