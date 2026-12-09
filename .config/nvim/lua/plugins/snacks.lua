return {
	{
		"folke/snacks.nvim",
		priority = 1000,
		lazy = false,

		keys = {
			{
				"<C-T>",
				function()
					Snacks.terminal()
				end,
				desc = "Toggle Terminal",
				mode = { "n", "t" },
			},
		},
		opts = {
			indent = { enabled = true },
			image = {
				enabled = true,
				-- Optional: render images in a floating window instead of inline
				doc = { inline = true, float = true },
			},
			terminal = {
				win = {
					height = 0.25,
				},
				enabled = true,
			},
			dashboard = {
				preset = {
					pick = nil,
					keys = {
						{
							icon = " ",
							key = "f",
							desc = "Find File",
							action = ":lua Snacks.dashboard.pick('files')",
						},
						{ icon = " ", key = "n", desc = "New File", action = ":ene | startinsert" },
						{
							icon = " ",
							key = "g",
							desc = "Find Text",
							action = ":lua Snacks.dashboard.pick('live_grep')",
						},
						{
							icon = " ",
							key = "r",
							desc = "Recent Files",
							action = ":lua Snacks.dashboard.pick('oldfiles')",
						},
						{
							icon = " ",
							key = "c",
							desc = "Config",
							action = ":lua Snacks.dashboard.pick('files', {cwd = vim.fn.stdpath('config')})",
						},
						{ icon = " ", key = "s", desc = "Restore Session", section = "session" },
						{ icon = " ", key = "q", desc = "Quit", action = ":qa" },
					},
				},
				sections = {
					{ section = "header" },
					{
						pane = 2,
						cmd = "colorscript -e square",
						height = 5,
						padding = 1,
					},
					{ section = "keys", gap = 1, padding = 1 },
					{
						pane = 2,
						icon = " ",
						title = "Recent Files",
						section = "recent_files",
						indent = 2,
						padding = 1,
					},
					{ pane = 2, icon = " ", title = "Projects", section = "projects", indent = 2, padding = 1 },
					{
						section = "terminal",
						cmd = { "fish", "--no-config", "-c", "pokeget random --hide-name" },
						height = 30,
						random = 10,
						padding = 1,
						ttl = 8,
						pane = 2,
					},
					{ section = "startup" },
				},
			},
		},
	},
}
