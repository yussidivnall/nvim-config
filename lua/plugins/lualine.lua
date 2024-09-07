-- local function get_schema()
--   local schema = require("yaml-companion").get_buf_schema(0)
--   if schema.result[1].name == "none" then
--     return ""
--   end
--   return schema.result[1].name
-- end


return {
  "nvim-lualine/lualine.nvim",
  dependencies = { "nvim-tree/nvim-web-devicons" },
  config = function()
    require("lualine").setup({
      -- sections = {
      --   lualine_x = { "encoding", "fileformat", "filetype", get_schema },
      -- },
      options = {
        theme = "dracula",
      },
    })
  end,
}
