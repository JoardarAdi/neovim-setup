require("solarized-osaka").setup({
	transparent = true,
	styles = {
		sidebars = "transparent",
		floats = "transparent",
	},
})
vim.cmd.colorscheme("solarized-osaka")

require("nvim-web-devicons").setup({})

require("lualine").setup({
	options = {
		theme = "solarized-osaka",
		globalstatus = true,
		section_separators = "",
		component_separators = "",
	},
})

require("bufferline").setup({
	options = {
		mode = "tabs",
		show_buffer_close_icons = false,
		show_close_icon = false,
		always_show_bufferline = false,
	},
})

require("incline").setup({
	window = {
		margin = { vertical = 0, horizontal = 1 },
	},
	hide = {
		cursorline = true,
	},
	render = function(props)
		local filename = vim.fn.fnamemodify(vim.api.nvim_buf_get_name(props.buf), ":t")
		if filename == "" then
			filename = "[No Name]"
		end
		local icon, color = require("nvim-web-devicons").get_icon_color(filename)
		local modified = vim.bo[props.buf].modified and " [+]" or ""
		return {
			icon and { icon, " ", guifg = color } or "",
			{ filename .. modified },
		}
	end,
})

require("snacks").setup({
	picker = {
		enabled = true,
		sources = {
			explorer = {
				hidden = true,
				ignored = true,
			},
		},
	},
	explorer = { enabled = true },
	indent = { enabled = true },
	lazygit = { enabled = true },
	words = { enabled = true },
})

require("which-key").setup({
	preset = "helix",
	spec = {
		{ "<leader>a", group = "AI (Antigravity)" },
		{ "<leader>b", group = "Buffer" },
		{ "<leader>c", group = "Code" },
		{ "<leader>f", group = "Find" },
		{ "<leader>g", group = "Git" },
		{ "<leader>gh", group = "Git Hunk" },
		{ "<leader>h", group = "Harpoon" },
		{ "<leader>q", group = "Session" },
		{ "<leader>s", group = "Search / Symbols" },
		{ "<leader>w", group = "Window" },
		{ "<leader>x", group = "Diagnostics (Trouble)" },
		{ "<leader>y", group = "Yank Path" },
		{ "<leader><tab>", group = "Tabs" },
	},
})

require("trouble").setup({})
require("todo-comments").setup({})
