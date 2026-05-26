vim.api.nvim_create_autocmd("CmdlineEnter", {
	callback = function(ev)
		require("core/commands") --Commands
	end,
})

--Remember folds
local enter = vim.api.nvim_create_augroup("Enter", { clear = true })
vim.api.nvim_create_autocmd(
	{ "BufEnter", "BufWinEnter" },
	{ pattern = "*.*", command = "silent! loadview", group = "Enter" }
)

local leave = vim.api.nvim_create_augroup("Leave", { clear = true })
vim.api.nvim_create_autocmd({ "BufLeave", "BufWinLeave" }, { pattern = "*.*", command = "mkview", group = "Leave" })

--Return cursor shape upon exit
local group = vim.api.nvim_create_augroup("ReturnCursor", { clear = true })
vim.api.nvim_create_autocmd("VimLeave", { command = "set guicursor=a:ver20-blinkon700-blinkoff300", group = group })


local diag_show = true
local Hover = vim.api.nvim_create_augroup("Hover", { clear = true })
vim.api.nvim_create_autocmd({ "CursorHold", "CursorHoldI" }, {
	pattern = "*",
	callback = function()
		if diag_show then
			vim.diagnostic.show()
			vim.diagnostic.open_float(nil, { focus = false })
		else
			vim.diagnostic.hide()
		end
	end,
	group = "Hover",
})

local Hover = vim.api.nvim_create_augroup("Insert", { clear = true })
vim.api.nvim_create_autocmd({ "InsertEnter" }, {
	pattern = "*",
	callback = function()
		diag_show = false
		vim.diagnostic.hide()
	end,
	group = "Insert",
})
vim.api.nvim_create_autocmd({ "InsertLeave" }, {
	pattern = "*",
	callback = function()
		diag_show = true
		vim.diagnostic.show()
	end,
	group = "Insert",
})
