-- This should be broken down into multiple cinfigurations
return {
  {
    "williamboman/mason.nvim",
    config = function()
      require("mason").setup({
        ensure_installed = { "pyright", "mypy", "ruff", "black" },
      })
    end,
  },
  {
    "williamboman/mason-lspconfig.nvim",
    config = function()
      require("mason-lspconfig").setup({
        ensure_installed = { "lua_ls", "tsserver", "pyright", "html" },
      })
    end,
  },
  {
    "antosha417/nvim-lsp-file-operations"
  },
  {
    -- https://github.com/b0o/SchemaStore.nvim
    "b0o/schemastore.nvim",
  },
  {
    "someone-stole-my-name/yaml-companion.nvim",
  },
  {
    "redhat-developer/yaml-language-server"
  },
  {
    "williamboman/nvim-lsp-installer"
  },
  {
    "hrsh7th/vscode-langservers-extracted"
  },
  {
    "nvim-lsp-file-operations"
  },
  {
    "neovim/nvim-lspconfig",
    config = function()
      require("nvim-lsp-installer").setup({})
      local capabilities = require("cmp_nvim_lsp").default_capabilities()
      local lspconfig = require("lspconfig")

      lspconfig.lua_ls.setup({})
      lspconfig.tsserver.setup({
        capabilities = capabilities,
      })
      lspconfig.pyright.setup({
        filetypes = { "python" },
      })

      -- https://www.arthurkoziel.com/json-schemas-in-neovim/
      --
      --

      local yamlls_config = require("yaml-companion").setup({
        builtin_matchers = {
          kubernetes = { enabled = true },
        },
        schemas = {
          {
            name = "GitHub Workflow",
            uri = "https://json.schemastore.org/github-workflow.json",
          },
        },
        lspconfig = {
          settings = {
            yaml = {
              validate = true,
              -- Disable auto download schemas
              schemaStore = {
                enable = false,
                url = "",
              },
              schemas = require("schemastore").yaml.schemas({
                select = {
                  "GitHub Workflow",
                },
              }),
            },
          },
        },
      })

      lspconfig.yamlls.setup(yamlls_config)

      lspconfig.jsonls.setup({
        settings = {
          json = {
            schemas = require("schemastore").json.schemas({
              select = {
                "Renovate",
                "GitHub Workflow Template Properties",
                ".eslintrc",
                "package.json",
              },
            }),
            validate = { enable = true },
          },
        },
      })
      require("telescope").load_extension("yaml_schema")

      vim.keymap.set("n", "K", vim.lsp.buf.hover, {})
      vim.keymap.set("n", "gd", vim.lsp.buf.definition, {})
      vim.keymap.set("n", "gr", vim.lsp.buf.references, {})
      vim.keymap.set("n", "gR", "<cmd> Telescope lsp_references<cr>", {})
      vim.keymap.set({ "n", "v" }, "<leader>ca", vim.lsp.buf.code_action, {})

      vim.keymap.set("n", "e", vim.diagnostic.open_float, {})
    end,
  },
}
