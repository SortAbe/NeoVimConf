return {
	"stevearc/conform.nvim",
	event = { "BufReadPost", "BufNewFile" },
	opts = {
		formatters_by_ft = {
			python = { "isort", "blue" },
			lua = { "stylua" },
			javascript = { "prettierd", "prettier", stop_after_first = true },
			css = { "prettierd", "prettier", stop_after_first = true },
			html = { "djlint_file", "html_self_close_no_space" },
			sh = { "beautysh" },
			sql = { "sleek_opt" },
			php = { "pretty-php" },
			xml = { "xmlformat" },
			markdown = { "mdformat" },
		},
		formatters = {
			djlint_file = {
				inherit = "djlint",
				args = {
					"--reformat",
					"--indent",
					"2",
					"--max-line-length",
					"140",
					"--max-attribute-length",
					"140",
					"$FILENAME",
				},
				stdin = false,
				exit_codes = { 0, 1 },
			},
			html_self_close_no_space = {
				command = "perl",
				args = {
					"-0pe",
					[[s/\s+\/>/\/>/g]],
				},
				stdin = true,
			},
			sleek_opt = {
				inherit = "sleek",
				args = {
					"--indent-spaces",
					"2",
					"$FILENAME",
				},
				stdin = false,
				exit_codes = { 0, 1 },
			},
		},
	},
	config = function(_, opts)
		require("conform").setup(opts)
	end,
}
