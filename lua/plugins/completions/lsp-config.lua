return {
		"neovim/nvim-lspconfig",
    
		config = function()
			local lspconfig = require("lspconfig")
      lspconfig.pylsp.setup({
        capabilities = cmp_capabilities,
        settings = {
          pylsp = {
            plugins = {
              pyls_mypy = { enabled = true },    -- optional type checking plugin
              pyls_isort = { enabled = true },
              pyls_black = { enabled = true },
              pyls_flake8 = { enabled = true },
              pyls_rope_completion = { enabled = true },
              pyls_mccabe = { enabled = true },
            },
          },
        },
      })
    end
}



