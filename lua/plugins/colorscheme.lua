vim.cmd.colorscheme("vague")

-- Transparent editor background
for _, group in ipairs({
	"Normal",
	"NormalNC",
	"SignColumn",
	"FoldColumn",
	"LineNr",
	"EndOfBuffer",
}) do
	local hl = vim.api.nvim_get_hl(0, {
		name = group,
		link = false,
	})

	hl.bg = nil
	hl.ctermbg = nil

	vim.api.nvim_set_hl(0, group, hl)
end
