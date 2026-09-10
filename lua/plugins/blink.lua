require("blink.cmp").setup({
	keymap = { preset = "super-tab" },
	fuzzy = { implementation = "prefer_rust_with_warning" },
	completion = {
		menu = {
			auto_show = true,
			draw = {
				treesitter = { "lsp" },
				columns = { { "kind_icon", "label", "label_description", gap = 1 }, { "kind" } },
			},
		},
		documentation = { auto_show = true },
	},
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
