require("mason").setup()
require("mason-tool-installer").setup({
	ensure_installed = {
		"lua_ls",
		"stylua",
		"clangd",
		"glsl_analyzer",
		"gopls",
		"ts_ls",
		"cssls",
		"eslint_d",
		"jsonls",
		"elixirls",
		"mesonlsp",
		"tinymist",
		"zls",
		"neocmakelsp",
	},
})

vim.lsp.config("lua_ls", {
	settings = {
		Lua = {
			runtime = {
				version = "LuaJIT",
			},
			diagnostics = {
				globals = {
					"vim",
					"require",
				},
			},
			workspace = {
				library = vim.api.nvim_get_runtime_file("", true),
			},
			telemetry = {
				enable = false,
			},
		},
	},
})

vim.lsp.config("glsl_analyzer", {
	filetypes = { "glsl", "vert", "tesc", "tese", "frag", "geom", "comp", "vsh", "fsh" },
})

-- make ts_ls work on webppl files
vim.filetype.add({
	extension = {
		wppl = "javascript",
	},
})

require("mason-lspconfig").setup()
vim.lsp.enable("mojo")
