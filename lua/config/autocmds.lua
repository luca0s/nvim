vim.api.nvim_create_user_command("Config", function()
	vim.cmd("cd " .. vim.fn.fnameescape(vim.fn.stdpath("config")))
	vim.notify("Working directory: " .. vim.fn.getcwd())
end, {
	desc = "Change directory to the Neovim config",
})
