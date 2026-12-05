return {
	{
		"nvim-treesitter/nvim-treesitter",
		branch = "main",
		lazy = false,
		build = ":TSUpdate",

		config = function()
			require("nvim-treesitter").install({
				"lua",
				"cpp",
				"c",
				"rust",
				"markdown",
				"python",
			})

			vim.api.nvim_create_autocmd("FileType", {
				pattern = {
					"lua",
					"cpp",
					"c",
					"rust",
					"markdown",
					"python",
				},
				callback = function()
					vim.treesitter.start()
				end,
			})
		end,
	},
}
