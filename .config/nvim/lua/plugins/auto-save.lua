return {
	"okuuva/auto-save.nvim",
	cmd = "ASToggle", -- optional: lazy-load on command
	event = { "InsertLeave", "TextChanged" }, -- optional: lazy-load on trigger events
	opts = {
		enabled = true, -- start auto-save when the plugin is loaded
		debounce_delay = 1000, -- delay in ms before saving after a change
		execution_message = {
			enabled = false, -- disables the "AutoSave: saved at..." message
		},
		-- Optional: exclude specific filetypes
		condition = function(buf)
			local filetype = vim.fn.getbufvar(buf, "&filetype")
			if vim.list_contains({ "markdown", "sql" }, filetype) then
				return false
			end
			return true
		end,
	},
}
