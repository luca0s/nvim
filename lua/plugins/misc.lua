-- command line centered
local cmdline = require("tiny-cmdline")
cmdline.setup({
	on_reposition = cmdline.adapters.blink,
	width = {
		value = "70%",
	},
})

require("hlslens").setup()
require("tabout").setup({})
