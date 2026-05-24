return {
	cmd = { "bash-language-server", "start" },
	detached = true,
	filetypes = { "bash", "sh" },
	workspace_required = false,
	root_dir = function(bufnr, on_dir)
		on_dir(vim.fs.dirname(vim.api.nvim_buf_get_name(bufnr)))
	end,
	settings = {
		bashIde = {
			globPattern = "*@(.sh|.inc|.bash|.command)",
		},
	},
}
