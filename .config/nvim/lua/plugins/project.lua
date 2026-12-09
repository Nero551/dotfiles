return {

	{
		"DrKJeff16/project.nvim",
		opts = {
			-- Optional: customize detection methods ("lsp" or "pattern")
			detection_methods = { "lsp", "pattern" },
			patterns = { ".git", "_darcs", ".hg", ".bzr", ".svn", "Makefile", "package.json" },
		},
	},
}
