require("conform").setup({
	formatters_by_ft = {
		lua = { "stylua", lsp_format = "fallback" },
		c = { lsp_format = "prefer" },
		cpp = { lsp_format = "prefer" },
		cmake = { lsp_format = "prefer" },
		go = { lsp_format = "prefer" },
		typescript = { lsp_format = "prefer" },
		javascript = { lsp_format = "prefer" },
		css = { lsp_format = "prefer" },
		json = { lsp_format = "prefer" },
		elixir = { lsp_format = "prefer" },
		zig = { lsp_format = "prefer" },
	},
	default_format_opts = {
		lsp_format = "fallback",
	},
	format_on_save = {
		lsp_format = "fallback",
	},
})
