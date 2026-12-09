return {
	"mistricky/codesnap.nvim",
	tag = "v2.0.5",
	keys = {
		{ "<leader>cs", "<cmd>CodeSnap<cr>", mode = "v", desc = "Copy code snapshot to clipboard" },
		{ "<leader>cS", "<cmd>CodeSnapSave<cr>", mode = "v", desc = "Save code snapshot to file" },
	},
	opts = {
		save_path = "~/Main/Misc/Screenshots",
		show_line_number = true,
		show_workspace = true,
		snapshot_config = {
			background = "#00000000",
			watermark = {
				content = "",
			},
		},
	},
}
