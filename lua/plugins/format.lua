vim.pack.add({ { src = "https://github.com/stevearc/conform.nvim.git", version = "master" } })

require("conform").setup({
	format_on_save = {
		lsp_format = "fallback",
	},
	formatters_by_ft = {
		lua = { "stylua", lsp_format = "fallback" },
		cpp = { "clangd", lsp_format = "prefer" },
		cmake = { "cmakelang" },
		go = { "gopls", lsp_format = "prefer" },
		typescript = { "ts_ls", lsp_format = "prefer" },
		javascript = { "ts_ls", lsp_format = "prefer" },
		css = { "css_ls", lsp_format = "prefer" },
	},
})
