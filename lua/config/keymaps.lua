local function map(lhs, rhs, cmd, opts)
	local def_opts = { silent = true, noremap = true }
	local final_opts = vim.tbl_extend("force", def_opts, opts or {})
	vim.keymap.set(lhs, rhs, cmd, final_opts)
end

map("n", "<C-u>", "<C-u>zz")
map("n", "<C-d>", "<C-d>zz")

map("n", "<left>", ":vertical resize -1<CR>")
map("n", "<right>", ":vertical resize +1<CR>")
map("n", "<up>", ":horizontal resize +1<CR>")
map("n", "<down>", ":horizontal resize -1<CR>")

map("x", "J", ":m '>+1<CR>gv=gv", { desc = "Move selected lines down" })
map("x", "K", ":m '<-2<CR>gv=gv", { desc = "Move selected lines up" })

map("n", "n", "nzzzv", { desc = "Keeps cursor centered when serching" })
map("n", "N", "Nzzzv", { desc = "Keeps cursor centered when serching" })

-- Copies to system clipboard
map({ "n", "v" }, "y", [["+y]], { desc = "Copy to system clipboard" })
map("n", "Y", [["+Y]], { desc = "Copy to system clipboard" })

-- Pastes from system clipboard
map({ "n", "v" }, "p", [["+p]], { desc = "Paste from system clipboard" })
map("n", "P", [["+P]], { desc = "Paste from system clipboard" })

-- Cuts to system clipboard in visual modes and discards in normal mode
map("n", "x", [["_x]], { desc = "Discard cuts in normal mode" })
map("n", "X", [["_X]], { desc = "Discard cuts in normal mode" })
map("v", "x", [["+x]], { desc = "Copy cuts to system clipboard in visual mode" })
map("v", "X", [["+X]], { desc = "Copy cuts to system clipboard in visual mode" })

-- Undotree
map("n", "<leader>u", function()
	require("undotree").toggle()
end)

-- Oil
map("n", "<leader>e", function()
	MiniFiles.open()
end)

-- Telescope
local builtin = require("telescope.builtin")
map("n", "<leader>ff", builtin.find_files)
map("n", "<leader>fg", builtin.live_grep)
map("n", "<leader>fs", builtin.lsp_document_symbols)
map("n", "<leader>fd", builtin.diagnostics)
map("n", "<leader>fp", builtin.git_files)
map("n", "<leader>fb", builtin.buffers)
map("n", "<leader>fh", builtin.help_tags)

-- Lsp
map("n", "gd", vim.lsp.buf.definition)
map("n", "gD", vim.lsp.buf.declaration)
map("n", "<leader>ca", require("tiny-code-action").code_action, { desc = "Code actions" })

-- Buffers and Tabs
map("n", "<C-h>", ":bprevious<CR>")
map("n", "<C-l>", ":bnext<CR>")
map("n", "<leader>bd", ":bdelete<CR>")

-- DBUI
map("n", "<leader>db", ":DBUIToggle<CR>")

-- Git
map("n", "<leader>zd", function()
	require("zdiff").open()
end, { desc = "Zdiff (uncommitted)" })

-- DAP

local dap = require("dap")
local dv = require("dap-view")

map("n", "<leader>db", dap.toggle_breakpoint)
map("n", "<leader>dB", function()
	dap.set_breakpoint(vim.fn.input("Breakpoint condition: "))
end)

-- Watch the expression under the cursor or the visual selection.
map({ "n", "x" }, "<leader>dw", function()
	dv.add_expr()
end)

-- Enter a watch expression manually.
map("n", "<leader>dW", function()
	vim.ui.input({ prompt = "Watch expression: " }, function(expr)
		if expr and expr ~= "" then
			dv.add_expr(expr)
		end
	end)
end)

-- Execution.
map("n", "<leader>dc", dap.continue)
map("n", "<leader>di", dap.step_into)
map("n", "<leader>do", dap.step_over)
map("n", "<leader>dO", dap.step_out)
map("n", "<leader>dq", dv.close)
