return {
	"nvimtools/none-ls.nvim",
	dependencies = {
		"nvimtools/none-ls-extras.nvim",
    "ckolkey/ts-node-action",
	},
	config = function()
		local null_ls = require("null-ls")
    local ts_node_action = require("ts-node-action")
		null_ls.setup({
			sources = {
				-- Code Actions:w
				null_ls.builtins.code_actions.gitrebase,
				null_ls.builtins.code_actions.gitsigns,
				null_ls.builtins.code_actions.proselint,
				null_ls.builtins.code_actions.refactoring,
				null_ls.builtins.code_actions.ts_node_action,
				-- Completions
				null_ls.builtins.completion.luasnip,
				null_ls.builtins.completion.spell,
				null_ls.builtins.completion.tags,
				-- Diagnostics
				null_ls.builtins.diagnostics.actionlint, -- Github Actions
				null_ls.builtins.diagnostics.buf, -- Protocol Buffers
				null_ls.builtins.diagnostics.cfn_lint, -- AWS Cloud Formation
				null_ls.builtins.diagnostics.cmake_lint,
				null_ls.builtins.diagnostics.codespell,
				null_ls.builtins.diagnostics.commitlint,
				null_ls.builtins.diagnostics.cppcheck,
				null_ls.builtins.diagnostics.djlint,
        null_ls.builtins.diagnostics.dotenv_linter,
        null_ls.builtins.diagnostics.gccdiag,
        null_ls.builtins.diagnostics.proselint,
        null_ls.builtins.diagnostics.spectral,
        null_ls.builtins.diagnostics.terraform_validate, -- Terraform
        null_ls.builtins.diagnostics.tfsec, -- Terraform Security
        null_ls.builtins.diagnostics.trivy,
        null_ls.builtins.diagnostics.textlint,
        null_ls.builtins.diagnostics.tidy,
        null_ls.builtins.diagnostics.vacuum,
        -- Formatting
        null_ls.builtins.formatting.buf, -- Protocol Buffers
        null_ls.builtins.formatting.biome, -- JavaScript
        null_ls.builtins.formatting.clang_format,
        null_ls.builtins.formatting.cmake_format,
        null_ls.builtins.formatting.codespell,
        null_ls.builtins.formatting.djlint, -- HTML
        null_ls.builtins.formatting.isort, -- Sorts imports
        null_ls.builtins.formatting.nginx_beautifier,
        null_ls.builtins.formatting.pg_format, -- Postgress
				null_ls.builtins.formatting.stylua,
				null_ls.builtins.formatting.prettierd,
        null_ls.builtins.formatting.pyink,

        -- null_ls.builtins.formatting.shellharden,
        -- null_ls.builtins.formatting.shfmt,
				null_ls.builtins.formatting.black, -- python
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
        null_ls.builtins.hover.printenv,

				require("none-ls.diagnostics.cpplint"),
				require("none-ls.diagnostics.eslint_d"),
				require("none-ls.code_actions.eslint_d"),
				require("none-ls.formatting.jq"),
			},
		})
		vim.api.nvim_create_augroup("AutoFormat", {})
		vim.api.nvim_create_autocmd("BufWritePost", {
			pattern = "*.py",
			group = "AutoFormat",
			callback = function()
				vim.cmd("silent !black --quiet %")
				vim.cmd("edit")
			end,
		})

		vim.keymap.set("n", "<leader>gf", vim.lsp.buf.format, {})
	end,
}
