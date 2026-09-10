vim.pack.add({
	{ src = "https://github.com/rafamadriz/friendly-snippets.git", version = "main" },
	{ src = "https://github.com/saghen/blink.cmp.git", version = "v1" },
	"https://github.com/saghen/blink.lib",
	{ src = "https://github.com/altermo/ultimate-autopair.nvim.git", version = "v0.6" },
})

require("blink.cmp").setup({
	keymap = { preset = "super-tab" },
	fuzzy = { implementation = "prefer_rust_with_warning" },
	completion = { documentation = { auto_show = true } },
	signature = { enabled = true },
	sources = {
		per_filetype = {
			sql = { "dadbod", "buffer" },
		},

		providers = {
			dadbod = {
				name = "Dadbod",
				module = "vim_dadbod_completion.blink",
			},
		},
	},
})

require("ultimate-autopair").setup()
