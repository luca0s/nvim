-- enhanced, a and i keybinds
require("mini.ai").setup()

-- auto pairs
require("mini.pairs").setup()

-- access to surround keymaps sa,sd,sc etc
require("mini.surround").setup()

-- icons, replace nvim_web_devicons
require("mini.icons").setup()
MiniIcons.mock_nvim_web_devicons()

-- better jump capabilities
require("mini.jump").setup()

require("mini.files").setup()
local function set_minifiles_hl()
	local hl = vim.api.nvim_set_hl

	hl(0, "MiniFilesNormal", { link = "NormalFloat" })
	hl(0, "MiniFilesBorder", { link = "FloatBorder" })
	hl(0, "MiniFilesBorderModified", { link = "DiagnosticWarn" })

	hl(0, "MiniFilesCursorLine", { link = "CursorLine" })
	hl(0, "MiniFilesDirectory", { link = "Directory" })
	hl(0, "MiniFilesFile", { link = "NormalFloat" })

	hl(0, "MiniFilesTitle", { link = "FloatTitle" })
	hl(0, "MiniFilesTitleFocused", { link = "Title" })
end

set_minifiles_hl()
