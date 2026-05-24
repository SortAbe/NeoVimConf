return {
	cmd = { "ty", "server" },
	filetypes = { "python" },
	root_markers = {
		"ty.toml",
		"pyproject.toml",
		"setup.py",
		"setup.cfg",
		"requirements.txt",
		".git",
	},
	on_init = function(client)
		client.server_capabilities.semanticTokensProvider = nil
	end,
	settings = {
		ty = {
			diagnosticMode = "openFilesOnly",
			configuration = {
				rules = {
					["unresolved-attribute"] = "ignore",
					-- ["invalid-attribute-access"] = "ignore",
					-- ["not-iterable"] = "ignore",
				},
			},
		},
	},
}
