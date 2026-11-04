local dap = require("dap")
local codelldb = vim.fn.stdpath("data") .. "/mason/packages/codelldb/extension/adapter/codelldb.exe"
dap.adapters.codelldb = {
	type = "executable",
	command = codelldb, -- or if not in $PATH: "/absolute/path/to/codelldb"

	-- On windows you may have to uncomment this:
	detached = false,
}
dap.configurations.cpp = {
	{
		name = "Launch C++ executable",
		type = "codelldb",
		request = "launch",

		program = function()
			return vim.fn.input("Path to executable: ", vim.fn.getcwd() .. "/", "file")
		end,

		cwd = "${workspaceFolder}",
		stopOnEntry = false,
		args = function()
			local input = vim.fn.input("Arguments (JSON array): ", "[]")
			return vim.json.decode(input)
		end,
	},
}

local dv = require("dap-view")

dv.setup({
	auto_toggle = true,

	winbar = {
		default_section = "scopes",
	},

	windows = {
		position = "right",
		size = 0.3,
		terminal = {
			position = "below",
			size = 0.4,
		},
	},
})
