return {
  {
    {'akinsho/toggleterm.nvim', 
      version = "*", 
      config = function()
        local toggleterm = require("toggleterm")
        toggleterm.setup({
          size = 10,
          open_mapping = [[<c-\>]],
          direction = 'horizontal',

          shade_terminals = true,
          start_in_insert = true,
          insert_mappings = true,
          persist_size = true,
          persist_mode = true,
        })
      end
    }
  },
  {"ryanmsnyder/toggleterm-manager.nvim",
  dependencies = {
    "akinsho/nvim-toggleterm.lua",
    "nvim-telescope/telescope.nvim",
    "nvim-lua/plenary.nvim", -- only needed because it's a dependency of telescope
  },
  config = function ()
    local toggleterm_manager = require("toggleterm-manager")
    local actions = toggleterm_manager.actions

    toggleterm_manager.setup({})
  end
  }
}
