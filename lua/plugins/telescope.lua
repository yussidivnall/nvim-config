return {
	{
    "nvim-telescope/telescope.nvim",
    branch = "master",
    version = false,
		dependencies = {
			"nvim-lua/plenary.nvim",
			"benfowler/telescope-luasnip.nvim",
      "nvim-tree/nvim-web-devicons",
      { 'nvim-telescope/telescope-fzf-native.nvim', build = 'cmake -S. -Bbuild -DCMAKE_BUILD_TYPE=Release && cmake --build build --config Release' },
      "debugloop/telescope-undo.nvim",
		},
		config = function()
      local telescope = require("telescope")
      local actions = require("telescope.actions")
			telescope.load_extension("luasnip")
			telescope.load_extension("fzf")
			local builtin = require("telescope.builtin")
			vim.keymap.set("n", "<C-p>", builtin.find_files, {})
			vim.keymap.set("n", "<leader>ff", builtin.find_files, {})
			vim.keymap.set("n", "<leader>fg", builtin.live_grep, {})
			vim.keymap.set("n", "<leader>fh", builtin.help_tags, {})
			vim.keymap.set("n", "<leader>fb", builtin.buffers, {})
      vim.keymap.set("n", "<leader>fs", telescope.extensions.luasnip.luasnip, {})
      vim.keymap.set("n", "<leader>fr", "<cmd> Telescope oldfiles<cr>", {}) -- There is probably a better way
      vim.keymap.set("n", "<leader>fc", "<cmd> Telescope grep_string<cr>", {}) -- There is probably a better way
		end,
	},
	{
		"nvim-telescope/telescope-ui-select.nvim",
		config = function()
			require("telescope").setup({
				extensions = {
					["ui-select"] = {
						require("telescope.themes").get_dropdown({}),
					},
          ["undo"] = {},
				},
			})
			require("telescope").load_extension("ui-select")
      require("telescope").load_extension("undo")
		end,
	},
}
