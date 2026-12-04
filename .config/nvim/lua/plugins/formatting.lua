return {
	"stevearc/conform.nvim",
	event = { "BufReadPre", "BufNewFile" },
	opts = {
		formatters_by_ft = {
			cpp = { "clang-format" },
			lua = { "stylua" },
			json = { "prettierd", "prettier" },
			markdown = { "prettierd", "prettier" },
		},
		format_on_save = {
			timeout_ms = 500,
			lsp_fallback = true,
		},
	},
}
