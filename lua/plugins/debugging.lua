return {
	{
		"mfussenegger/nvim-dap",
		dependencies = {
			"rcarriga/nvim-dap-ui",
			"nvim-neotest/nvim-nio",
      "mfussenegger/nvim-dap-python",
      "pkulchenko/MobDebug"
		},
		config = function()
			local dap = require("dap")
			local dapui = require("dapui")
      local dappython = require("dap-python")
      local test_this = function ()
        dappython.test_method()
        dapui.open({layout=2})
      end
      dap.configurations.python = {
        {
          type= "python",
          name= "Pytest: Current File",
          request= "launch",
          module= "pytest",
          args= {
              "${file}",
              "-sv",
              "--log-cli-level=INFO",
              "--log-file=test_out.log"
          },
          console= "integratedTerminal",
        },
        {
          type= "python",
          name= "Pytest: All Tests",
          request= "launch",
          module= "pytest",
          args= {
              "-sv",
              "--log-cli-level=INFO",
              "--log-file=test_out.log"
          },
          console= "integratedTerminal",
        },
        {
          type= "python",
          name= "Flask: Application",
          request= "launch",
          module= "flask",
          args = { "run", "--no-debugger", "--no-reload", "--port", "5001" },
          console= "integratedTerminal",
          env = {
            FLASK_APP = vim.fn.getenv("FLASK_APP") ~= vim.NIL and vim.fn.getenv("FLASK_APP") or ".",
            FLASK_ENV = "development",
          },
          pythonPath = function()
            return vim.fn.exepath("python")
          end,
        },

        {
          type = 'python',
          request = 'attach',
          name = 'Flask: Attach port 5003',
          justMyCode = false,
          connect = {
            host = '127.0.0.1',
            port = 5003,
          } 
        },

      }
			dapui.setup()
      -- dappython.setup('~/PythonVirtualEnvs/debugpy/bin/python')
      dappython.test_runner = 'pytest'

      dappython.setup('./.venv/bin/python')
      -- When hit a breakpoint or exception
      dap.listeners.before.event_stopped.dapui_config = function(session, body)
        vim.notify(vim.inspect(body), vim.log.levels.INFO, { title="debug stopped event" })
        if body["reason"] == "breakpoint" then
          dapui.open()
          -- require("dapui").float_element("scopes", {enter=true})
          -- dapui.float_element("scopes")
          -- dapui.float_element("console")
        end
      end

      dap.listeners.before.event_exited.dapui_config = function(session, body)
        -- require("notify")(vim.inspect(session))
        if body["exitCode"] == 1 then
            dapui.float_element("console")  -- Open the DAP console
        end

        if body["exitCode"] == 2 then
            dapui.float_element("console")  -- Open the DAP console
        end

        if body["exitCode"] == 4 then
            dapui.float_element("console")  -- Open the DAP console
        end
        vim.notify(vim.inspect(body), vim.log.levels.INFO, { title="debug exited event" })
      end
      -- When debugging run ends close dapui
      dap.listeners.before.event_terminated.dapui_config = function(session,body)
        -- dapui.close()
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
