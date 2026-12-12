local term_buf = nil
local term_win = nil

local function toggle_terminal()
	-- If the terminal window is open, close it
	if term_win and vim.api.nvim_win_is_valid(term_win) then
		vim.api.nvim_win_hide(term_win)
		term_win = nil
		return
	end

	-- Open a split at the bottom, 12 lines tall
	vim.cmd("botright 12split")
	term_win = vim.api.nvim_get_current_win()

	-- Reuse the existing terminal buffer, or start a new one
	if term_buf and vim.api.nvim_buf_is_valid(term_buf) then
		vim.api.nvim_win_set_buf(term_win, term_buf)
	else
		vim.cmd("terminal")
		term_buf = vim.api.nvim_get_current_buf()
	end

	-- Cosmetic: no line numbers in the terminal
	vim.wo[term_win].number = false
	vim.wo[term_win].relativenumber = false

	vim.cmd("startinsert")
end

vim.keymap.set("n", "<leader>t", toggle_terminal, { silent = true, desc = "Toggle terminal" })
