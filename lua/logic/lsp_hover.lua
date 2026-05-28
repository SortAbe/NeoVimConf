local M = {}

local man_filetypes = {
	awk = true,
	bash = true,
	sh = true,
	zsh = true,
}

local function restore_origin(origin)
	if not vim.api.nvim_win_is_valid(origin.win) then
		return
	end
	vim.api.nvim_set_current_win(origin.win)
	if vim.api.nvim_win_get_buf(origin.win) == origin.buf then
		pcall(vim.api.nvim_win_set_cursor, origin.win, origin.cursor)
		pcall(vim.fn.winrestview, origin.view)
	end
end

local function clean_man_line(line)
	-- Strip man overstrike formatting, for example "_\ba" and "a\ba".
	line = line:gsub(".\b", "")
	return line:gsub("\27%[[0-9;]*m", "")
end

local function open_floating_buffer(origin, title, lines, filetype)
	local width = math.min(110, math.max(40, vim.o.columns - 8))
	local height = math.min(24, math.max(8, vim.o.lines - 6))
	local row = math.max(0, math.floor((vim.o.lines - height) / 2) - 1)
	local col = math.max(0, math.floor((vim.o.columns - width) / 2))
	local bufnr = vim.api.nvim_create_buf(false, true)
	vim.bo[bufnr].bufhidden = "wipe"
	vim.bo[bufnr].buftype = "nofile"
	vim.bo[bufnr].filetype = filetype
	vim.api.nvim_buf_set_lines(bufnr, 0, -1, false, lines)
	vim.bo[bufnr].modifiable = false
	local win = vim.api.nvim_open_win(bufnr, true, {
		relative = "editor",
		row = row,
		col = col,
		width = width,
		height = height,
		style = "minimal",
		border = "rounded",
		title = title,
		title_pos = "center",
	})
	vim.wo[win].wrap = false
	vim.wo[win].cursorline = true
	local function close()
		if vim.api.nvim_win_is_valid(win) then
			vim.api.nvim_win_close(win, true)
		end
		vim.schedule(function()
			restore_origin(origin)
		end)
	end
	vim.keymap.set("n", "q", close, { buffer = bufnr, silent = true, nowait = true })
	vim.keymap.set("n", "<Esc>", close, { buffer = bufnr, silent = true, nowait = true })
end

local function open_man_page(origin)
	local word = vim.fn.expand("<cword>")
	if word == "" then
		vim.notify("No word under cursor for man lookup", "warn")
		return
	end
	local cmd = vim.v.count > 0 and { "man", tostring(vim.v.count), word } or { "man", word }
	local result = vim.system(cmd, {
		text = true,
		env = {
			MANPAGER = "cat",
			MANWIDTH = "100",
			PAGER = "cat",
		},
	}):wait()
	local output = result.code == 0 and result.stdout or result.stderr
	if output == "" then
		output = ("man exited with status %d"):format(result.code)
	end
	local lines = vim.split(output, "\n", { plain = true })
	lines = vim.tbl_map(clean_man_line, lines)
	open_floating_buffer(origin, (" man %s "):format(word), lines, "man")
end

local function patch_noice_hover_close(origin, attempts)
	attempts = attempts or 0
	local ok, docs = pcall(require, "noice.lsp.docs")
	if not ok then
		return
	end
	local message = docs.get("hover")
	local win = message:win()
	if not win or not vim.api.nvim_win_is_valid(win) then
		if attempts < 20 then
			vim.defer_fn(function()
				patch_noice_hover_close(origin, attempts + 1)
			end, 50)
		end
		return
	end
	local bufnr = vim.api.nvim_win_get_buf(win)
	local function close()
		docs.hide(message)
		vim.schedule(function()
			restore_origin(origin)
		end)
	end
	vim.keymap.set("n", "q", close, { buffer = bufnr, silent = true, nowait = true })
	vim.keymap.set("n", "<Esc>", close, { buffer = bufnr, silent = true, nowait = true })
end

function M.open()
	local origin = {
		win = vim.api.nvim_get_current_win(),
		buf = vim.api.nvim_get_current_buf(),
		cursor = vim.api.nvim_win_get_cursor(0),
		view = vim.fn.winsaveview(),
	}
	if man_filetypes[vim.bo.filetype] then
		open_man_page(origin)
		return
	end
	pcall(function()
		require("lazy").load({ plugins = { "noice.nvim" } })
	end)
	vim.wait(1000, function()
		local ok, config = pcall(require, "noice.config")
		return ok and config.options and config.options.lsp ~= nil
	end, 10)
	vim.lsp.buf.hover()
	patch_noice_hover_close(origin)
end

return M
