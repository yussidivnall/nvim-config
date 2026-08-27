return {
  "nvim-treesitter/nvim-treesitter-textobjects",
  branch="main",
  dependencies = { "nvim-treesitter/nvim-treesitter" },
  config = function()
      -- The new main branch uses an isolated config block
      require("nvim-treesitter-textobjects").setup({
        -- Put any of your custom textobject keymaps here
      })
    end,
}
