return {
	"lmantw/themify.nvim",
	lazy = false,
	priority = 999,
	config = function()
		require("themify").setup({
			"folke/tokyonight.nvim",
			"sho-87/kanagawa-paper.nvim",
			"catppuccin/nvim",
			"nyoom-engineering/oxocarbon.nvim",
			"scottmckendry/cyberdream.nvim",
			"EdenEast/nightfox.nvim",
			"comfysage/evergarden",
			"default",
		})
	end,
}
