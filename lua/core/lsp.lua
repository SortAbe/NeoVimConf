local lsp_capabilities = vim.lsp.protocol.make_client_capabilities()
local has_cmp_lsp, cmp_lsp = pcall(require, "cmp_nvim_lsp")
if has_cmp_lsp then
	lsp_capabilities = cmp_lsp.default_capabilities(lsp_capabilities)
end
vim.lsp.config("*", {
	capabilities = lsp_capabilities,
})

vim.lsp.enable({
	"arduino_language_server",
	"awkls",
	"bashls",
	"clangd",
	"cssls",
	"lean",
	"vtsls",
	"html",
	"phpactor",
	"powershell_es",
	"rust-analyzer",
	"sqls",
	"ty",
})
vim.diagnostic.config({
	virtual_text = false,
	virtual_line = false,
	underline = true,
	update_in_insert = false,
	severity_sort = true,
	float = {
		border = "rounded",
		source = true,
	},
	signs = {
		text = {
			[vim.diagnostic.severity.ERROR] = "",
			[vim.diagnostic.severity.WARN] = "󰔷",
			[vim.diagnostic.severity.INFO] = "",
			[vim.diagnostic.severity.HINT] = "󰌵",
		},
	},
	numhl = {
		[vim.diagnostic.severity.ERROR] = "ErrorMsg",
		[vim.diagnostic.severity.WARN] = "WarningMsg",
	},
})
if vim.lsp.inlay_hint then
	vim.lsp.inlay_hint.enable(true)
end
