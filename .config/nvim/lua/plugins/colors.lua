local function enable_transparency()
	vim.api.nvim_set_hl(0, "Normal", { bg = "none" })
end
return {

	{
		"catppuccin/nvim",
		name = "catppuccin",
		priority = 1000,
		config = function()
			require("catppuccin").setup({
				flavour = "mocha",
				integrations = {
					mini = { enabled = true },
					neotree = true,
					nvimtree = true,
					telescope = { enabled = true },
					which_key = true,
				},
				color_overrides = {
					mocha = {
						base = "#000000", -- Pitch-black editor background (or "#0b0b0f" for softer black)
						mantle = "#000000", -- Sidebars, floating windows, statuslines
						crust = "#000000", -- Borders and darkest background accents
					},
				},
			})
			vim.cmd.colorscheme("catppuccin")
			enable_transparency()
		end,
	},
	{
		"nvim-lualine/lualine.nvim",
		dependencies = { "nvim-tree/nvim-web-devicons" },
		opts = { theme = "catppuccin" },
	},
}
