---@type vim.lsp.Config
return {
	cmd = { vim.fn.expand("~/.elan/bin/lake"), "serve" },
	filetypes = { "lean" },
	root_markers = {
		"lean-toolchain",
		"lakefile.lean",
		"lakefile.toml",
		".git",
	},
}
