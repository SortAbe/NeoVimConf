local M = {}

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
