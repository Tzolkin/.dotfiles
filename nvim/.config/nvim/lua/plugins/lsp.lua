return {
  "neovim/nvim-lspconfig",
  opts = {
    servers = {
      ruby_lsp = {
        mason = false,
        cmd = { vim.fn.expand("~/.local/share/mise/shims/ruby-lsp") },
        cmd_env = { PATH = vim.fn.expand("~/.local/share/mise/shims") .. ":" .. vim.env.PATH },
      },
      rubocop = {
        mason = false,
        cmd = { vim.fn.expand("~/.local/share/mise/shims/rubocop"), "--lsp" },
      },
      --ts_ls = {
      --  mason = false,
      --  cmd = { "typescript-language-server", "--stdio" },
      --},
    },
  },
}
