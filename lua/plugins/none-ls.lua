return {
  "nvimtools/none-ls.nvim",
  dependencies = {
    "nvimtools/none-ls-extras.nvim",
  },
  config = function()
    local null_ls = require("null-ls")
    null_ls.setup({
      sources = {
        null_ls.builtins.formatting.stylua,
        null_ls.builtins.formatting.prettierd,
        null_ls.builtins.formatting.black,
        null_ls.builtins.formatting.isort,
        null_ls.builtins.diagnostics.mypy.with({
          extra_args = function()
            local virtual = os.getenv("VIRTUAL_ENV") or os.getenv("CONDA_PREFIX") or "/usr"
            return { "--python-executable", virtual .. "/bin/python3" }
          end,
        }),
        null_ls.builtins.diagnostics.pylint.with({
          diagnostic_config = { underline = false, virtual_text = false, signs = false },
          method = null_ls.methods.DIAGNOSTICS_ON_SAVE,
        }),
        null_ls.builtins.code_actions.refactoring,

        require("none-ls.diagnostics.cpplint"),
        require("none-ls.diagnostics.eslint_d"),
        require("none-ls.code_actions.eslint_d"),
        require("none-ls.formatting.jq"),
      },
    })
    vim.api.nvim_create_augroup("AutoFormat", {})
    vim.api.nvim_create_autocmd("BufWritePost",{
      pattern = "*.py",
      group="AutoFormat",
      callback = function()
        vim.cmd("silent !black --quiet %")
        vim.cmd("edit")
      end
    })

    vim.keymap.set("n", "<leader>gf", vim.lsp.buf.format, {})
  end,
}
