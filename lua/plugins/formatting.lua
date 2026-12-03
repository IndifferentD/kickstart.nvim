return {
  {
    'stevearc/conform.nvim',
    event = { 'BufWritePre' },
    cmd = { 'ConformInfo' },
    keys = {
      {
        '<leader>f',
        function()
          require('conform').format { async = true, lsp_format = 'fallback' }
        end,
        mode = '',
        desc = '[F]ormat buffer',
      },
    },
    opts = {
      notify_on_error = false,
      format_on_save = function(bufnr)
        local disable_filetypes = { c = true, cpp = true, sql = true }
        if disable_filetypes[vim.bo[bufnr].filetype] then
          return nil
        end
        return {
          timeout_ms = 500,
          lsp_format = 'fallback',
        }
      end,
      formatters_by_ft = {
        go = { 'goimports' },
        javascript = { 'prettierd', 'prettier' },
        json = { 'jq' },
        python = { 'ruff_fix', 'ruff_format' },
        lua = { 'stylua' },
        sql = { 'pg_format' },
        typescript = { 'prettierd', 'prettier' },
        vue = { 'prettierd', 'prettier' },
      },
    },
  },
}
