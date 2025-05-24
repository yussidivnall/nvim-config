local ts_utils = require("nvim-treesitter.ts_utils")
local pytest = {}

function pytest.update_current_test()
	-- Check if inside a test file inside a test, set test_file and test_name if so
	if not vim.fn.expand("%:t"):match("^test_") then
		return nil -- Not in a test file
	end
	local node = ts_utils.get_node_at_cursor()
	while node do
		if node:type() == "function_definition" then
			local node_name = node:field("name")[1]
			local function_name = vim.treesitter.get_node_text(node_name, 0)
			if function_name:match("^test_") then
				-- in test function
				pytest.test_file = vim.fn.expand("%")
				pytest.test_name = function_name
				vim.notify("Updating current test to:" .. pytest.test_file .. " - " .. pytest.test_name)
				return {
					pytest.test_file,
					pytest.test_name,
				}
			end
		end
		node = node:parent()
	end
	return nil
end

function pytest.get_debug_test_config(test_file, test_name)
	-- Convenience function to return a dap python test config
	return {
		type = "python",
		name = "Pytest: Current Test",
		request = "launch",
		module = "pytest",
		args = {
			test_file,
			"-k "..test_name,
			"-sv",
			"--log-cli-level=INFO",
      "-vv",
			"--log-file=test_out.log",
		},
		console = "integratedTerminal",
	}
end

function pytest.update_dap_config()
	-- Update the "Current Test" dap python configuration to current test or add it
	local dap = require("dap")
	pytest.update_current_test()
	if not pytest.test_name or not pytest.test_file then
		return
	end

	local new_config = pytest.get_debug_test_config(pytest.test_file, pytest.test_name)

	for idx, conf in ipairs(dap.configurations.python) do
		if conf.name == "Pytest: Current Test" then
			dap.configurations.python[idx] = new_config
			return new_config
		end
	end
	table.insert(dap.configurations.python, 1, new_config)
	return new_config
end

function pytest.current_test()
	-- Set current test if inside and run test
	local ret = pytest.update_dap_config()
	if not ret then
		vim.notify("No test set, please run inside a test context first")
		return
	end
  -- ret = {
	-- 	type = "python",
	-- 	name = "Pytest: Current Test",
	-- 	request = "launch",
	-- 	module = "pytest",
	-- 	args = {
	-- 		"-sv",
	-- 		"--log-cli-level=INFO",
  --     "-vv",
	-- 		"--log-file=test_out.log",
	-- 	},
	-- 	console = "integratedTerminal",
	-- }

  -- vim.notify(vim.inspect(ret))
	require("dap").run(ret)
	return ret
end

function pytest.jump_to_error()
	-- Tries to find a location from debug console and jump to it
	-- lines starting with "<PATH>:<LINENUMBER>:"
	local buffer_name = vim.fn.expand("%")
	vim.notify("Buffer name: " .. buffer_name)
	if not string.find(buffer_name, "%[dap%-terminal%]") then
		vim.notify("Not a debug console")
		return nil
	end

	local line = vim.fn.getline(".")
	-- file_name:line_number:...
	local fn, ln = string.match(line, "^([%w%/_]+%.py):(%d+):")
	if fn and ln then
		vim.notify(fn .. " : " .. ln)
		vim.cmd("q") --Close debug console window
		vim.cmd("e " .. fn) -- Open the file
		vim.cmd("normal! " .. ln .. "G") -- Jump to the line number
	else
		vim.notify("Not jumping")
		return
	end
end

vim.api.nvim_create_autocmd({"FileType"}, {
	pattern = "dapui_console",
	callback = function(evt)
		vim.notify("callback")
		vim.notify(vim.inspect(evt))
    -- Not underlining for some reason, disabled, but to fix
    -- vim.cmd("syntax match DebugFileLink /^[a-z/_]*.py:\\d\\{1,\\}/");
		-- vim.cmd("highlight DebugFileLink ctermfg=Blue gui=underline")
		vim.api.nvim_buf_set_keymap(0, "n", "<CR>", ":lua require('helpers.pytest').jump_to_error()<CR>", { noremap = true, silent = true })
	end,
})

return pytest
