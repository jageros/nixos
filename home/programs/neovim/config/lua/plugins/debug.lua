return {
	{
		"mfussenegger/nvim-dap",
		ft = "go",
		cmd = {
			"DapContinue", "DapToggleBreakpoint", "DapClearBreakpoints", "DapToggleRepl",
			"DapStepOver", "DapStepInto", "DapStepOut", "DapPause", "DapTerminate",
			"DapDisconnect", "DapRestartFrame", "DapNew", "DapEval", "DapSetLogLevel", "DapShowLog",
		},
		dependencies = {
			"nvim-neotest/nvim-nio",
			"rcarriga/nvim-dap-ui",
			"theHamsta/nvim-dap-virtual-text",
		},
		config = function()
			local dap = require("dap")
			local dapui = require("dapui")
			dap.adapters.go = {
				type = "server",
				host = "127.0.0.1",
				port = 38697,
			}
			-- 先dlv debug -l 127.0.0.1:38697 --headless ./xxx.go
			-- 再 :lua require('dap').continue() 启动远程调试 再执行程序
			dap.configurations.go = {
				{
					type = "go",
					name = "Attach remote",
					mode = "remote",
					request = "attach",
				},
			}

			dapui.setup({
				floating = { border = vim.o.winborder },
				layouts = {
					{
						elements = {
							{
								id = "scopes",
								size = 0.75,
							},
							{
								id = "breakpoints",
								size = 0.10,
							},
							{
								id = "stacks",
								size = 0.10,
							},
							{
								id = "watches",
								size = 0.10,
							},
						},
						position = "left",
						size = 60,
					},
					{
						elements = { {
							id = "repl",
							size = 0.5,
						}, {
							id = "console",
							size = 0.5,
						} },
						position = "bottom",
						size = 10,
					},
				},
			})
			require("nvim-dap-virtual-text").setup({ all_frames = true })

			-- GoDebug saves and restores these temporary mappings. Supply its UI keys
			-- after its own keybindings, without letting it run dapui.setup() again.
			dap.listeners.after.event_initialized.go_ui = vim.schedule_wrap(function(session)
				if session.config.type ~= "go" or not dap.listeners.after.event_initialized.go or dap.session() ~= session then
					return
				end
				vim.keymap.set({ "n", "v" }, "p", dapui.eval)
				vim.keymap.set("n", "K", dapui.float_element)
				for key, element in pairs({ B = "breakpoints", R = "repl", O = "scopes", a = "stacks", w = "watches" }) do
					vim.keymap.set("n", key, function()
						dapui.float_element(element)
					end)
				end
			end)

			dap.listeners.before.attach.dapui_config = function()
				dapui.open()
			end
			dap.listeners.before.launch.dapui_config = function()
				dapui.open()
			end
			dap.listeners.before.event_terminated.dapui_config = function()
				dapui.close()
			end
			dap.listeners.before.event_exited.dapui_config = function()
				dapui.close()
			end
		end,
	},
}
