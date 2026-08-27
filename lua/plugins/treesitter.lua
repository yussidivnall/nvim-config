return {
	"nvim-treesitter/nvim-treesitter",
  branch = "main",
	build = ":TSUpdate",
  event = {"BufReadPre", "BufNewFile"},
  dependencies = {
    "nvim-treesitter/nvim-treesitter-textobjects",
  },

	config = function()
    require("nvim-treesitter.install").prefer_git = true 
		local ts_config = require("nvim-treesitter.config")

		ts_config.setup({
			auto_install = true,
			highlight = { enable = true },
			indent = { enable = true },
      incremental_selection = {
        enable=true,
        keymaps = {
          init_selection = "<C-a>",
          node_incremental = "<C-a>",
          scope_incremental = false,
          node_decremental = "<C-i>",
        }
      },
		})
	end,
}
