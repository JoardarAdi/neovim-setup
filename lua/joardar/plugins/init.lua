vim.pack.add({
	-- UI
	"https://github.com/craftzdog/solarized-osaka.nvim",
	"https://github.com/nvim-tree/nvim-web-devicons",
	"https://github.com/nvim-lualine/lualine.nvim",
	"https://github.com/akinsho/bufferline.nvim",
	"https://github.com/b0o/incline.nvim",
	"https://github.com/folke/snacks.nvim",

	-- Navigation & Parsing
	"https://github.com/christoomey/vim-tmux-navigator",
	"https://github.com/stevearc/oil.nvim",
	{ src = "https://github.com/nvim-treesitter/nvim-treesitter", version = "main" },

	-- LSP, Completion & Formatting
	"https://github.com/mason-org/mason.nvim",
	"https://github.com/neovim/nvim-lspconfig",
	{ src = "https://github.com/saghen/blink.cmp", version = vim.version.range("1.*") },
	"https://github.com/stevearc/conform.nvim",

	-- Git
	"https://github.com/lewis6991/gitsigns.nvim",
}, { confirm = false })

require("joardar.plugins.ui")
require("joardar.plugins.editor")
require("joardar.plugins.lsp")
require("joardar.plugins.git")
require("joardar.plugins.keymaps")

pcall(require, "joardar.plugins.local")
