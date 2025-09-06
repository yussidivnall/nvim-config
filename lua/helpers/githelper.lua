local pickers = require("telescope.pickers")
local finders = require("telescope.finders")
local actions = require("telescope.actions")

local conf = require("telescope.config").values


local githelpers = {}
function githelpers.telescope_diff_main(opts)
  opts = opts or {}
  local picker = pickers.new(opts, {
    finder = finders.new_table({
      results = {"the", "options"}
    }),
    sorter = conf:generic_sorter(opts),
    attach_mapping = function (bufnr, map)
      actions.select_default:replace(
        function ()
        end
      )
      return true
    end,
  })
  picker:find()
end

githelpers.telescope_diff_main()
return githelpers
