vim.pack.add({
	-- File nav
	{ src = "https://github.com/nvim-telescope/telescope.nvim.git", version = "master" },
	{ src = "https://github.com/nvim-telescope/telescope-ui-select.nvim.git", version = "master" },
	{ src = "https://github.com/akinsho/bufferline.nvim.git", version = "main" },

	-- Appearance
	{ src = "https://github.com/vague-theme/vague.nvim" },
	{ src = "https://github.com/kevinhwang91/nvim-hlslens" },
	{ src = "https://github.com/m4xshen/smartcolumn.nvim" },
	{ src = "https://github.com/nvim-lualine/lualine.nvim" },
	{ src = "https://github.com/rachartier/tiny-cmdline.nvim" },

	-- LSP, Competion, Formatting
	{ src = "https://github.com/mason-org/mason-lspconfig.nvim" },
	{ src = "https://github.com/mason-org/mason.nvim" },
	{ src = "https://github.com/neovim/nvim-lspconfig" },
	{ src = "https://github.com/WhoIsSethDaniel/mason-tool-installer.nvim" },
	{ src = "https://github.com/stevearc/conform.nvim.git", version = "master" },
	{ src = "https://github.com/saghen/blink.cmp.git", version = "v1" },
	{ src = "https://github.com/saghen/blink.lib" },
	{ src = "https://github.com/rafamadriz/friendly-snippets.git", version = "main" },
	{ src = "https://github.com/rachartier/tiny-code-action.nvim" },

	-- Databases
	{ src = "https://github.com/tpope/vim-dadbod" },
	{ src = "https://github.com/kristijanhusak/vim-dadbod-completion" },
	{ src = "https://github.com/kristijanhusak/vim-dadbod-ui" },

	-- Syntax, Diagnostic
	{ src = "https://github.com/nvim-treesitter/nvim-treesitter", version = "main" },
	{ src = "https://github.com/windwp/nvim-ts-autotag" },
	{ src = "https://github.com/nvim-mini/mini.nvim" },
	{ src = "https://github.com/abecodes/tabout.nvim" },
	{ src = "https://github.com/rachartier/tiny-inline-diagnostic.nvim" },
	{ src = "https://github.com/artemave/workspace-diagnostics.nvim" },

	-- Git
	{ src = "https://github.com/martindur/zdiff.nvim" },
	{ src = "https://github.com/lewis6991/gitsigns.nvim" },

	-- Undo history
	{ src = "https://github.com/jiaoshijie/undotree.git", version = "main" },
	{ src = "https://github.com/nvim-lua/plenary.nvim.git", version = "master" },

	-- Debugging
	{ src = "https://github.com/mfussenegger/nvim-dap.git", version = "master" },
	{ src = "https://github.com/igorlfs/nvim-dap-view", version = vim.version.range("1.*") },

	-- Stuff
	{ src = "https://github.com/chomosuke/typst-preview.nvim.git" },
})

require("plugins.blink")
require("plugins.colorscheme")
require("plugins.diagnostics")
require("plugins.formatting")
require("plugins.git")
require("plugins.lsp")
require("plugins.lualine")
require("plugins.mini")
require("plugins.telescope")
require("plugins.treesitter")
require("plugins.misc")
require("plugins.bufferline")
require("plugins.undotree")
require("plugins.dap")
