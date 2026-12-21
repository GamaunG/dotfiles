local autocmd = vim.api.nvim_create_autocmd

autocmd("BufReadPost", {
	pattern = "*",
	callback = function()
		local line = vim.fn.line "'\""
		if
			line > 1
			and line <= vim.fn.line "$"
			and vim.bo.filetype ~= "commit"
			and vim.fn.index({ "xxd", "gitrebase" }, vim.bo.filetype) == -1
		then
			vim.cmd 'normal! g`"zz'
		end
	end,
})

local hl_events = { "TextYankPost" }
if vim.fn.has "nvim-0.13" == 1 then
	table.insert(hl_events, "TextPutPost")
end

autocmd(hl_events, {
	desc = "Highlight when yanking (and putting in 0.13+) text",
	group = vim.api.nvim_create_augroup("highlight-yank", { clear = true }),
	callback = function()
		local hl_op = vim.hl.hl_op or vim.hl.on_yank
		hl_op {
			higroup = "PmenuThumb",
			priority = 1025, -- ibl.config.scope.priority + 1
			-- timeout = 100,
		}
	end,
})

autocmd("FileType", {
	pattern = "man",
	callback = function()
		vim.wo.signcolumn = "no"
	end,
})

-- autocmd({ "BufEnter", "CursorHold", "CursorHoldI", "FocusGained", "FileChangedShellPost" }, {
-- 	command = "if mode() != 'c' | checktime | endif",
-- 	pattern = { "*" },
-- })
