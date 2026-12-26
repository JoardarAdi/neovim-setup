require("oil").setup({
	default_file_explorer = false,
	view_options = {
		show_hidden = true,
	},
})

require("nvim-treesitter").setup({})

vim.api.nvim_create_autocmd("FileType", {
	group = vim.api.nvim_create_augroup("joardar_treesitter", { clear = true }),
	callback = function(ev)
		pcall(vim.treesitter.start, ev.buf)
	end,
	desc = "Start Treesitter highlighting",
})
