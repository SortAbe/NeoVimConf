return {
	"romus204/tree-sitter-manager.nvim",
	dependencies = {}, -- tree-sitter CLI must be installed system-wide
	config = function()
		require("tree-sitter-manager").setup({
			languages = {
				lean = {
					install_info = {
						url = "https://github.com/Julian/tree-sitter-lean",
						branch = "main",
						use_repo_queries = true,
					},
				},
			},
			-- Default Options
			ensure_installed = {
				"bash",
				"c",
				"cpp",
				"css",
				"html",
				"java",
				"javascript",
				"json",
				"lua",
				"lean",
				"python",
				"markdown",
				"rust",
				"sql",
				"toml",
				"vim",
				"vimdoc",
				"yaml",
			}, -- list of parsers to install at the start of a neovim session
			-- border = nil, -- border style for the window (e.g. "rounded", "single"), if nil, use the default border style defined by 'vim.o.winborder'. See :h 'winborder' for more info.
			-- auto_install = false, -- if enabled, install missing parsers when editing a new file
			-- highlight = true, -- treesitter highlighting is enabled by default
		})
	end,
}
-- {
-- 	"nvim-treesitter/nvim-treesitter",
-- 	branch = "main",
-- 	build = ":TSUpdate",
-- 	lazy = false,
-- 	opts = {
-- 		install_dir = vim.fn.stdpath("data") .. "/site",
-- 	},
-- 	config = function(_, opts)
-- 		local nts = require("nvim-treesitter")
-- 		nts.setup(opts)
-- 		nts.install({
-- 			"bash",
-- 			"c",
-- 			"cpp",
-- 			"css",
-- 			"html",
-- 			"java",
-- 			"javascript",
-- 			"json",
-- 			"lua",
-- 			"python",
-- 			"rust",
-- 			"sql",
-- 			"toml",
-- 			"vim",
-- 			"vimdoc",
-- 			"yaml",
-- 		})
-- 		vim.api.nvim_create_autocmd("FileType", {
-- 			callback = function(args)
-- 				pcall(vim.treesitter.start, args.buf)
-- 			end,
-- 		})
-- 	end,
-- }
