local settings = {
	sh = { expandtab = true, shiftwidth = 4, tabstop = 4, softtabstop = 4 },
	bash = { expandtab = true, shiftwidth = 4, tabstop = 4, softtabstop = 4 },
	python = { expandtab = true, shiftwidth = 4, tabstop = 4, softtabstop = 4 },
	cpp = { expandtab = true, shiftwidth = 3, tabstop = 3, softtabstop = 3 },
	php = { expandtab = true, shiftwidth = 4, tabstop = 4, softtabstop = 4 },
	html = { expandtab = true, shiftwidth = 2, tabstop = 2, softtabstop = 2 },
	css = { expandtab = true, shiftwidth = 2, tabstop = 2, softtabstop = 2 },
	java = { expandtab = true, shiftwidth = 2, tabstop = 2, softtabstop = 2 },
	javascript = { expandtab = true, shiftwidth = 2, tabstop = 2, softtabstop = 2 },
	javascriptreact = { expandtab = true, shiftwidth = 2, tabstop = 2, softtabstop = 2 },
	typescript = { expandtab = true, shiftwidth = 2, tabstop = 2, softtabstop = 2 },
	typescriptreact = { expandtab = true, shiftwidth = 2, tabstop = 2, softtabstop = 2 },
	sql = { expandtab = true, shiftwidth = 2, tabstop = 2, softtabstop = 2 },
	awk = { expandtab = true, shiftwidth = 2, tabstop = 2, softtabstop = 2 },
	lua = { expandtab = false, shiftwidth = 4, tabstop = 4, softtabstop = 4 },
}

vim.api.nvim_create_autocmd("FileType", {
	group = vim.api.nvim_create_augroup("FiletypeSettings", { clear = true }),
	callback = function(event)
		local config = settings[vim.bo[event.buf].filetype]
		if not config then
			return
		end
		for option, value in pairs(config) do
			vim.bo[event.buf][option] = value
		end
	end,
})

-- Python3 environment
local python3 = vim.fn.exepath("python3")
if python3 ~= "" then
	vim.g.python3_host_prog = python3
end
