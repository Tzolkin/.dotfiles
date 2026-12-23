return {
  "olimorris/codecompanion.nvim",
  version = "^19.1.0",
  event = "VeryLazy",
  dependencies = {
    "nvim-lua/plenary.nvim",
    "ravitemer/mcphub.nvim",
    "nvim-treesitter/nvim-treesitter",
    "stevearc/dressing.nvim",
  },
  opts = {
    adapters = {
      http = {
        llama_cpp = function()
          return require("codecompanion.adapters").extend("openai_compatible", {
            name = "llama_cpp",
            formatted_name = "llama.cpp",
            env = {
              url = "http://127.0.0.1:8080",
              api_key = "llama-cpp",
              chat_url = "/v1/chat/completions",
              models_endpoint = "/v1/models",
            },
            schema = {
              model = {
                default = "qwen3.8-27b",
                choices = { "qwen3.8-27b" },
              },
            },
            opts = {
              vision = false,
            },
          })
        end,
      },
    },
    interactions = {
      chat = { adapter = "llama_cpp" },
      inline = { adapter = "llama_cpp" },
      cmd = { adapter = "llama_cpp" },
    },
  },
}
