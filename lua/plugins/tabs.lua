local background = "#0a0a0a";
local active_bg = "#151515";
local inactive_bg = "#0c0c0c";

local active_fg = "#cccccc";
local inactive_fg = "#aaaaaa";

return {
	"akinsho/bufferline.nvim",
	dependencies = "nvim-tree/nvim-web-devicons",
	-- Bufferline defaults cover the basic behavior; keep only visual deltas.
	opts = {
		highlights = {
			fill = {
				bg = background,
			},
			background = {
				fg = inactive_fg,
				bg = inactive_bg,
			},
			buffer = {
				fg = inactive_fg,
				bg = inactive_bg,
			},
			buffer_visible = {
				fg = inactive_fg,
				bg = inactive_bg,
			},
			buffer_selected = {
				fg = active_fg,
				bg = active_bg,
				bold = true,
				italic = false,
			},
			separator = {
				fg = background,
				bg = inactive_bg,
			},
			separator_visible = {
				fg = background,
				bg = inactive_bg,
			},
			separator_selected = {
				fg = background,
				bg = active_bg,
			},
			tab = {
				fg = inactive_fg,
				bg = inactive_bg,
			},
			tab_selected = {
				fg = active_fg,
				bg = active_bg,
				bold = true,
			},
			tab_separator = {
				fg = background,
				bg = inactive_bg,
			},
			tab_separator_selected = {
				fg = background,
				bg = active_bg,
			},
		},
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
