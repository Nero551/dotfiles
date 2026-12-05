vim.g.mapleader = " "

vim.keymap.set({ "i", "v", "c" }, "<C-k>", "<Esc>", { desc = "Map Ctrl+l to Esc" })
vim.keymap.set("n", "<leader>t", function()
	for _, win in ipairs(vim.api.nvim_list_wins()) do
		local buf = vim.api.nvim_win_get_buf(win)

		if vim.bo[buf].buftype == "terminal" then
			vim.api.nvim_win_close(win, true)
			return
		end
	end

	vim.cmd("botright 9split")
	vim.cmd("terminal")
	vim.cmd("startinsert")
end, { desc = "Toggle terminal" })
vim.keymap.set("t", "<Esc>", "<C-\\><C-n>", { desc = "Exit terminal mode" })

vim.keymap.set("n", "<leader>md", function()
	for _, win in ipairs(vim.api.nvim_list_wins()) do
		local buf = vim.api.nvim_win_get_buf(win)

		if vim.bo[buf].buftype == "terminal" and vim.api.nvim_buf_get_name(buf):match("leaf") then
			vim.api.nvim_win_close(win, true)
			return
		end
	end

	local file = vim.fn.expand("%:p")

	if file == "" then
		vim.notify("No file is currently open", vim.log.levels.WARN)
		return
	end

	vim.cmd("botright vsplit | terminal leaf -w " .. vim.fn.shellescape(file))
end, { desc = "Toggle Markdown Viewer" })
