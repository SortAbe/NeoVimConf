return {
	"lewis6991/gitsigns.nvim",
	event = "UIEnter",
	-- Only list behavior that differs from Gitsigns defaults.
	opts = {
		signs = {
			add = { text = "+" },
			delete = { text = "_" },
			topdelete = { text = "‾" },
		},
		signs_staged = {
			add = { text = "+" },
			delete = { text = "_" },
			topdelete = { text = "‾" },
			untracked = { text = "┆" },
		},
		signcolumn = false,
		preview_config = {
			border = "single",
		},
	},
}
