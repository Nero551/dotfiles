return {
	"folke/which-key.nvim",
	event = "VeryLazy",
	opts = {
		-- your configuration options here
	},
	keys = {
		{
			"<leader>?",
			function()
				require("which-key").show({ global = true })
			end,
			desc = "Buffer Local Keymaps (which-key)",
		},
	},
}
