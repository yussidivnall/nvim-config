return {
		"neovim/nvim-lspconfig",
		config = function()

      -- For debugging messages
      vim.lsp.handlers["textDocument/completion"] = function(err, result, ctx, config)
        vim.notify(vim.inspect(result.items or result))
        return vim.lsp.handlers["textDocument/completion"](err, result, ctx, config)
      end

      vim.lsp.enable({"jedi_language_server", "lua_ls", "clangd"})
			vim.keymap.set("n", "K", vim.lsp.buf.hover, {})
			vim.keymap.set("n", "gd", vim.lsp.buf.definition, {})
			vim.keymap.set("n", "gr", vim.lsp.buf.references, {})
			vim.keymap.set("n", "gR", "<cmd> Telescope lsp_references<cr>", {})
			vim.keymap.set({ "n", "v" }, "<leader>ca", vim.lsp.buf.code_action, {})

      vim.keymap.set("n", "gl", vim.diagnostic.open_float, { desc = "Show line diagnostics" })
      vim.keymap.set("n", "[d", vim.diagnostic.goto_prev, { desc = "Go to previous diagnostic" })
      vim.keymap.set("n", "]d", vim.diagnostic.goto_next, { desc = "Go to next diagnostic" })
      vim.keymap.set("n", "<leader>q", vim.diagnostic.setloclist, { desc = "Open diagnostics in location list" })

    end
}
