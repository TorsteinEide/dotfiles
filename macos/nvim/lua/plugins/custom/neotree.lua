vim.pack.add({
	"https://github.com/nvim-neo-tree/neo-tree.nvim",
	"https://github.com/nvim-lua/plenary.nvim",
	"https://github.com/nvim-tree/nvim-web-devicons",
	"https://github.com/MunifTanjim/nui.nvim",
})

require("neo-tree").setup({
	close_if_last_window = true,

	open_files_in_last_window = true,

	open_files_do_not_replace_types = {
		"terminal",
		"Trouble",
		"qf",
		"edgy",
	},

	filesystem = {
		follow_current_file = {
			enabled = true,
			leave_dirs_open = false,
		},

		filtered_items = {
			visible = true,
			hide_dotfiles = false,
			hide_gitignored = false,
		},

		hijack_netrw_behavior = "open_default",

		window = {
			mappings = {
				["<cr>"] = "open",
				["l"] = "open",
				["h"] = "close_node",

				["S"] = "open_split",
				["s"] = "open_vsplit",

				["<bs>"] = "navigate_up",
				["."] = "set_root",
				["H"] = "toggle_hidden",
				["/"] = "fuzzy_finder",
			},
		},
	},

	window = {
		position = "left",
		width = 35,
	},

	event_handlers = {
		{
			event = "neo_tree_window_after_open",
			handler = function(args)
				vim.api.nvim_set_option_value("number", true, { win = args.winid })
				vim.api.nvim_set_option_value("relativenumber", true, { win = args.winid })
			end,
		},
	},
})
