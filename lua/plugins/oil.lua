return {
	"stevearc/oil.nvim",
	dependencies = { "nvim-tree/nvim-web-devicons" },
	-- Keep this as deltas from Oil defaults so plugin upgrades inherit new sane defaults.
	opts = {
		columns = { "icon", "permissions", "size", "mtime" },
		skip_confirm_for_simple_edits = true,
		constrain_cursor = "name",
		keymaps = {
			q = "actions.close",
			["~"] = "actions.tcd",
		},
		float = {
			max_width = 70,
			max_height = 20,
			border = "rounded",
		},
		progress = {
			border = "rounded",
		},
	},
}
