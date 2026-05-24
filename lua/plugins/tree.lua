return {
	"nvim-treesitter/nvim-treesitter",
	branch = "main",
	build = ":TSUpdate",
	lazy = false,
	opts = {
		install_dir = vim.fn.stdpath("data") .. "/site",
	},
	config = function(_, opts)
		local nts = require("nvim-treesitter")

		nts.setup(opts)

		nts.install({
			"bash",
			"c",
			"cpp",
			"css",
			"html",
			"java",
			"javascript",
			"json",
			"lua",
			"python",
			"rust",
			"sql",
			"toml",
			"vim",
			"vimdoc",
			"yaml",
		})
		vim.api.nvim_create_autocmd("FileType", {
			callback = function(args)
				pcall(vim.treesitter.start, args.buf)
			end,
		})
	end,
}
