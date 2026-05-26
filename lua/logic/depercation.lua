local deprecated_notices = {}
local deprecated_messages = {}
vim.deprecate = function(name, alternative, version, plugin)
	local message = ("Deprecated: %s"):format(name or "unknown")
	if alternative then
		message = ("%s; use %s instead"):format(message, alternative)
	end
	if version then
		message = ("%s; removal version: %s"):format(message, version)
	end
	if plugin then
		message = ("%s; source: %s"):format(message, plugin)
	end
	if deprecated_notices[message] then
		return
	end
	deprecated_notices[message] = true
	table.insert(deprecated_messages, message)
end
vim.api.nvim_create_autocmd("VimLeave", {
	callback = function()
		if #deprecated_messages == 0 then
			return
		end
		io.stderr:write(("\nNeovim deprecated notices (%d):\n"):format(#deprecated_messages))
		for _, message in ipairs(deprecated_messages) do
			io.stderr:write(("  - %s\n"):format(message))
		end
	end
})
