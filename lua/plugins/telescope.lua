vim.pack.add({
	{ src = "https://github.com/nvim-lua/plenary.nvim.git", version = "master" },
	{ src = "https://github.com/nvim-telescope/telescope.nvim.git", version = "master" },
	{ src = "https://github.com/nvim-telescope/telescope-ui-select.nvim.git", version = "master" },
	{ src = "https://github.com/nvim-telescope/telescope-frecency.nvim.git", version = "master" },
})

require("telescope").setup({
	defaults = {
		borderchars = {
			prompt = { "─", "│", "─", "│", "┌", "┐", "┘", "└" },
			results = { "─", "│", "─", "│", "┌", "┐", "┘", "└" },
			preview = { "─", "│", "─", "│", "┌", "┐", "┘", "└" },
		},
	},
})

require("telescope").load_extension("ui-select")
require("telescope").load_extension("frecency")
