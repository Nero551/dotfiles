return {
	{ "nvim-mini/mini.pairs" },
	{ "folke/which-key.nvim" },
	{ "lewis6991/gitsigns.nvim" },
	{ "folke/todo-comments.nvim" },
	{ "folke/trouble.nvim" },
	{ "p00f/clangd_extensions.nvim" },
	{ "j-hui/fidget.nvim" },
	{
		"rmagatti/auto-session",
		lazy = false,
		config = function()
			require("auto-session").setup()
		end,
	},
}
