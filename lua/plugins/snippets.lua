return {
--  {
--		'mireq/luasnip-snippets',
--		dependencies = {'L3MON4D3/LuaSnip'},
--		init = function()
--			-- Mandatory setup function
--			require('luasnip_snippets.common.snip_utils').setup()
--		end
--
--	},
	{
		"L3MON4D3/LuaSnip",
    build = "make install_jsregexp",
		dependencies = {
			"saadparwaiz1/cmp_luasnip",
			"rafamadriz/friendly-snippets",
		},

    opts = {
      history = true,
      updateevents = "TextChanged,TextChangedI"
    },
    config = function()
      local types = require("luasnip.util.types")
      local luasnip = require("luasnip")
      luasnip.config.set_config({
        history=true;
        updateevents = "TextChanged,TextChangedI";
        enable_autosnippets = true;
--        load_ft_func = require('luasnip_snippets.common.snip_utils').load_ft_func,
--				ft_func = require('luasnip_snippets.common.snip_utils').ft_func,
--
        ext_opts = {
          [types.choiceNode] = {
            active = {
              virt_text = { { "<-", "Error" }}
            }
          }
        }
      })


      vim.keymap.set({"i", "s"}, "<c-k>",
        function()
          if luasnip.expand_or_jumpable() then
            luasnip.expand_or_jumpable()
          end
        end, {silent=true}
      )
      vim.keymap.set({"i", "s"}, "<c-j>",
        function()
          if luasnip.jumpable() then
            luasnip.jump(-1)
          end
        end, {silent=true}
      )
      vim.keymap.set("i", "<c-l>",
        function()
          if luasnip.choice_active() then
            luasnip.change_choice(1)
          end
        end
      )
    end
	},


  {
    "benfowler/telescope-luasnip.nvim",
    module = "telescope._extensions.luasnip",  -- if you wish to lazy-load
  },
}
