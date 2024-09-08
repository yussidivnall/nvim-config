local ts_utils = require("nvim-treesitter.ts_utils")
local telescope = require("telescope")
local actions = telescope.actions
local last_test = nil
local tests_output_file = "/tmp/pytest.out"

telescope.setup({
  pickers = {
  }
})

local get_test_name = function()
  if not vim.fn.expand('%:t'):match("^test_") then
    -- If not a pytest test file (test_*.py) return nil
    return nil
  end

  local test_filename = vim.fn.expand("%")
  local node = ts_utils.get_node_at_cursor()
  while node do
    if node:type() == "function_definition" then
      local node_name = node:field("name")[1]
      local function_name = vim.treesitter.get_node_text(node_name, 0)
      if function_name:match("^test_") then
        return test_filename.."::"..function_name
      end
    end
    node = node:parent()
  end
  -- Outside test function scope
  return nil
end


local run_test = function ()
  local test = get_test_name()
  if test then
    last_test = test
  end

  if not test and not last_test then
    vim.notify("Not in a test scope and no last test set, not doing anything", vim.log.levels.WARN)
    return nil
  end

  local cmd = "python -m pytest "..last_test
  vim.cmd("vsplit | terminal unbuffer "..cmd.."|tee -a "..tests_output_file)
  -- vim.cmd("vsplit | terminal"..cmd)
  vim.cmd("startinsert")
end


-- vim.api.nvim_create_user_command("PyTest", function() get_test_name() end, {})
-- vim.api.nvim_create_user_command("PyTest", function() get_test_name() end, {})
vim.api.nvim_create_user_command("PyTest", function() run_test() end, {})
