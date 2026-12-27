require("oil").setup({
	default_file_explorer = false,
	view_options = {
		show_hidden = true,
	},
})

require("flash").setup({})
require("mini.ai").setup({ n_lines = 500 })
require("mini.pairs").setup({})
require("nvim-ts-autotag").setup({})
require("ts-comments").setup({})
require("grug-far").setup({})
require("persistence").setup({})
require("render-markdown").setup({
	completions = {
		blink = { enabled = true },
	},
})
require("harpoon"):setup({
	settings = {
		save_on_toggle = true,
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
