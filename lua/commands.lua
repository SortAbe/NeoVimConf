--Update all!
vim.api.nvim_create_user_command("Update", function(opts)
	vim.cmd("TSUpdate")
	vim.cmd("MasonUpdate")
	vim.cmd("Lazy sync")
end, { nargs = 0 })

--Copy entire buffer into system clipboard
vim.api.nvim_create_user_command("Copy", function(opts)
	vim.cmd('silent normal ggVG"*y')
	vim.notify("  File sent to clipboard!", "info")
end, { nargs = 0 })

--Toggle spelling
vim.api.nvim_create_user_command("Spell", function(opts)
	if vim.o.spell then
		vim.cmd("set nospell")
	else
		vim.cmd("set spell")
	end
end, { nargs = 0 })

--Wrap toggle
vim.api.nvim_create_user_command("Wrap", function(opts)
	if vim.o.wrap then
		vim.cmd("set nowrap")
	else
		vim.cmd("set wrap")
	end
end, { nargs = 0 })

--Clear system cache
vim.api.nvim_create_user_command("Clear", function(opts)
	vim.cmd("silent! !rm -rf ~/.local/state/nvim/view/*")
	vim.api.nvim_input("<A-l>")
end, { nargs = 0 })

--Toggle diagnostic type
local Toggled = true
vim.api.nvim_create_user_command("Diag", function(opts)
	if Toggled then
		vim.opt.eventignore = "CursorHoldI,CursorHold"
		vim.diagnostic.config({ virtual_text = true })
		vim.diagnostic.config({ virtual_line = false })
		Toggled = false
	else
		vim.opt.eventignore = ""
		vim.diagnostic.config({ virtual_text = false })
		vim.diagnostic.config({ virtual_line = true })
		Toggled = true
	end
end, { nargs = 0 })

--Formatter
local conform = require("conform")
vim.api.nvim_create_user_command("Format", function()
	local is_html = vim.bo.filetype == "html"
	conform.format({
		timeout_ms = is_html and 30000 or 1000,
		lsp_format = is_html and "never" or "fallback",
		async = false,
	}, function(err)
		if err then
			vim.notify("Format failed: " .. tostring(err), "warn")
			return
		end
		vim.notify("󰇈 Formatted!", "info")
	end)
end, { nargs = 0 })

--Background
local transparent = true
vim.api.nvim_create_user_command("Night", function(opts)
	if transparent then
		vim.api.nvim_set_hl(0, "Normal", { fg = "NONE", bg = "#090908" })
		transparent = false
	else
		vim.api.nvim_set_hl(0, "Normal", { fg = "NONE", bg = "NONE" })
		transparent = true
	end
end, { nargs = 0 })
