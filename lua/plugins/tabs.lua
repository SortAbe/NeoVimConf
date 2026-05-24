return {
	"akinsho/bufferline.nvim",
	dependencies = "nvim-tree/nvim-web-devicons",
	-- Bufferline defaults cover the basic behavior; keep only visual deltas.
	opts = {
		options = {
			themable = false,
			indicator = { style = "none" },
			buffer_close_icon = "x",
			close_icon = "X",
			left_trunc_marker = "",
			right_trunc_marker = "",
			max_name_length = 12,
			tab_size = 15,
			diagnostics_update_in_insert = false,
			show_buffer_close_icons = false,
			show_close_icon = false,
			separator_style = "slant",
			offsets = { { text_align = "left", separator = true } },
		},
	},
}
