-- This should be broken down into multiple configurations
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
				ensure_installed = { "lua_ls", "ts_ls", "pyright", "html" },
			})
		end,
	},
	{
		"antosha417/nvim-lsp-file-operations",
	},
	{
		-- https://github.com/b0o/SchemaStore.nvim
		"b0o/schemastore.nvim",
	},
	{
		"someone-stole-my-name/yaml-companion.nvim",
	},
	{
		"redhat-developer/yaml-language-server",
	},
	{
		"williamboman/nvim-lsp-installer",
	},
	{
		"hrsh7th/vscode-langservers-extracted",
	},
	{
		"nvim-lsp-file-operations",
	},
	{
		"neovim/nvim-lspconfig",
		config = function()
			require("nvim-lsp-installer").setup({})
			local capabilities = require("cmp_nvim_lsp").default_capabilities()
			local lspconfig = require("lspconfig")

			lspconfig.lua_ls.setup({
				settings = {
					Lua = {
						runtime = {
							version = "LuaJIT",
							path = vim.split(package.path, ";"),
						},
						diagnostics = {
							globals = { "vim" },
						},
						workspace = {
							library = {
								vim.env.VIMRUNTIME,
								vim.api.nvim_get_runtime_file("", true),
								--"/home/uri/.local/share/nvim/lazy/LuaSnip",
								--"/home/uri/.local/share/nvim/lazy/telescope.nvim/lua/",
							},
							maxPreload = 1000, -- Increase preload limit
							preloadFileSize = 1000, -- Increase file size limit:
							-- checkThirdParty = true, -- Optional, to prevent some popups
							checkThirdParty = false, -- Optional, to prevent some popups
						},
						completion = {
							callSnippet = "Both", -- Suggest snippets and parameters
						},
						telemetry = {
							enable = false, -- Do not send telemetry data
						},
					},
					-- root_dir = vim.fs.dirname(vim.fs.find({ ".git", ".vim", "nvim" }, { upward = true })[1]),
					cmd = { "lua-language-server" },
					-- root_dir = require("lspconfig").util.find_git_ancestor or vim.loop.cwd, -- Set this to find the root directory properly
					-- root_dir = lspconfig.util.find_git_ancestor()
				},
				-- root_dir = vim.fs.dirname(vim.fs.find({ ".git", ".vim", "nvim" }, { upward = true })[1]),
			})
			lspconfig.ts_ls.setup({
				capabilities = capabilities,
			})
			lspconfig.pyright.setup({
        capabilities = require('cmp_nvim_lsp').default_capabilities(),
        settings = {
          python = {
            analysis = {
              autoSearchPaths = true,
              useLibraryCodeForTypes = true,
            }
          }
        }
				-- filetypes = { "python" },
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
