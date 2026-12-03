-- Basic autocommands
local augroup = vim.api.nvim_create_augroup("UserConfig", {})

-- Turn off paste mode when leaving insert
vim.api.nvim_create_autocmd("InsertLeave", {
	group = augroup,
	pattern = "*",
	command = "set nopaste",
})

-- Highlight the current line on only the active buffer
local cursorline_group = vim.api.nvim_create_augroup("CursorLine", { clear = true })
vim.api.nvim_create_autocmd({ "VimEnter", "WinEnter", "BufWinEnter" }, {
	group = cursorline_group,
	pattern = "*",
	command = "setlocal cursorline",
})
vim.api.nvim_create_autocmd("WinLeave", {
	group = cursorline_group,
	pattern = "*",
	command = "setlocal nocursorline",
})

-- Highlight yanked text
vim.api.nvim_create_autocmd("TextYankPost", {
	group = augroup,
	callback = function()
		vim.highlight.on_yank()
	end,
})

-- Soft-wrap prose documents (display only; does not change the file)
vim.api.nvim_create_autocmd("FileType", {
	group = augroup,
	pattern = { "markdown", "markdown.mdx", "text", "gitcommit", "plaintext" },
	callback = function()
		vim.opt_local.wrap = true
		vim.opt_local.linebreak = true -- wrap at word boundaries
		vim.opt_local.breakindent = true -- keep indent on wrapped lines

		-- Move by visible (wrapped) lines with j/k
		vim.keymap.set({ "n", "x" }, "j", "gj", { buffer = true, silent = true })
		vim.keymap.set({ "n", "x" }, "k", "gk", { buffer = true, silent = true })
	end,
})

-- Custom filetypes
vim.filetype.add({
	extension = {
		mjml = "html",
	},
})
