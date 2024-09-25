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
    toggleterm_manager.setup({})
  end
  }
}
