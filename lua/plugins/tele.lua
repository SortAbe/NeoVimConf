return {
	"nvim-telescope/telescope.nvim",
	dependencies = { "nvim-lua/plenary.nvim" },
	-- Use opts so Lazy owns setup; the function is only needed for action refs.
	opts = function()
		local actions = require("telescope.actions")
		return {
			defaults = {
				mappings = {
					i = {
						["<C-k>"] = "which_key",
						["<C-h>"] = actions.select_vertical,
					},
				},
			},
		}
	end,
}
