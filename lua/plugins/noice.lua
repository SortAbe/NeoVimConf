return {
	"folke/noice.nvim",
	event = "VeryLazy",
	dependencies = {
		"MunifTanjim/nui.nvim",
		{
			"rcarriga/nvim-notify",
			opts = {
				background_colour = "#151515",
				render = "minimal",
				fps = 30,
				icons = {
					DEBUG = "",
					ERROR = "",
					INFO = "󰌵",
					TRACE = "",
					WARN = "󰔷",
				},
				level = 2,
				minimum_width = 12,
				stages = "fade",
				timeout = 1300,
			},
		},
	},
	-- Noice has large defaults; keep only changed routing, disabled LSP pieces,
	-- and visual tweaks so future default improvements still apply.
	opts = {
		routes = {
			{
				-- Deprecated notices are produced by init.lua with WARN level.
				filter = { event = "notify", warning = true, find = "Deprecated:" },
				view = "notify",
			},
			{
				filter = { event = "msg_show", kind = "shell_out" },
				view = "messages",
			},
			{
				filter = { event = "msg_show", kind = "shell_err" },
				view = "messages",
			},
		},
		cmdline = {
			format = {
				search_down = { icon = " 󰜮" },
				search_up = { icon = " 󰜷" },
				help = { icon = "" },
			},
		},
		messages = {
			view_search = false,
		},
		lsp = {
			progress = {
				enabled = false,
			},
			signature = {
				enabled = false,
			},
			documentation = {
				opts = {
					lang = "markdown",
				},
			},
		},
		health = {
			checker = false,
		},
		presets = {
			lsp_doc_border = true,
		},
		throttle = 1000 / 15,
		views = {
			cmdline_popup = {
				position = {
					row = 2,
					col = "50%",
				},
				size = {
					width = 60,
					height = "auto",
				},
			},
		},
	},
}
