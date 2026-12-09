return {
	"lmantw/themify.nvim",
	lazy = false,
	priority = 999,
	config = function()
		require("themify").setup({
			"folke/tokyonight.nvim",
			"sho-87/kanagawa-paper.nvim",
			"rebelot/kanagawa.nvim",
			"rose-pine/neovim",
			"catppuccin/nvim",
			"nyoom-engineering/oxocarbon.nvim",
			"scottmckendry/cyberdream.nvim",
			"EdenEast/nightfox.nvim",
			"ellisonleao/gruvbox.nvim",
			"comfysage/evergarden",
			"neanias/everforest-nvim",
			"savq/melange-nvim",
			"AlexvZyl/nordic.nvim",
			"bluz71/vim-moonfly-colors",
			"default",
		})
	end,
}
