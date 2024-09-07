return {
	{
		"mfussenegger/nvim-dap",
		dependencies = {
			"rcarriga/nvim-dap-ui",
			"nvim-neotest/nvim-nio",
      "mfussenegger/nvim-dap-python"
		},
		config = function()
			local dap = require("dap")
			local dapui = require("dapui")
      local dappython = require("dap-python")




      local test_this = function ()
        dappython.test_method()
        dapui.open({layout=2})
      end
      -- dap.configurations.python = {
      --   name= "Pytest: Current File",
      --   type= "python",
      --   request= "launch",
      --   -- module= "pytest",
      --   args= {
      --       "${file}",
      --       "-sv",
      --       "--log-cli-level=INFO",
      --       "--log-file=test_out.log"
      --   },
      --   console= "integratedTerminal",
      -- }
			dapui.setup()
      dappython.setup('./.venv/bin/python')
      -- dappython.setup('~/PythonVirtualEnvs/debugpy/bin/python')
      dappython.test_runner = 'pytest'

      -- When hit a breakpoint or exception
      dap.listeners.before.event_stopped.dapui_config = function(session, body)
        print(vim.inspect(body))
        print(vim.inspect(session))

        -- for k,v in pairs(body) do
        --   print(k, "-", v)
        -- end
      end

      dap.listeners.before.event_exited.dapui_config = function(session, body)
        -- print(vim.inspect(body))
        -- print(vim.inspect(session))
      end
      -- When debugging run ends close dapui
      dap.listeners.before.event_terminated.dapui_config = function(session,body)
        dapui.close()
      end

			-- require("dapui").setup()
			-- dap.listeners.before.attach.dapui_config = function()
			-- 	dapui.open()
			-- end
			-- dap.listeners.before.launch.dapui_config = function()
			--  	dapui.open()
			-- end


			-- dap.listeners.before.event_terminated.dapui_config = function()
			-- 	dapui.close()
			-- end
			-- dap.listeners.before.event_exited.dapui_config = function()
			-- 	dapui.close()
			-- end
			vim.keymap.set("n", "<Leader>bb", function()
				dap.toggle_breakpoint()
			end)
			vim.keymap.set("n", "<Leader>dc", function()
				-- dap.debug_continue()
				dap.continue()
			end)
      vim.keymap.set("n", "<F12>", function()
        dapui.toggle()
      end)

      vim.keymap.set("n", "<leader>tt", function()
        test_this()
      end)
      vim.keymap.set("n", "<leader>cc", function()
        dap.continue()
      end)
      vim.keymap.set("n", "<leader>si", function()
        dap.step_into()
      end)
      vim.keymap.set("n", "<leader>so", function()
        dap.step_over()
      end)
		end,
	},
}
