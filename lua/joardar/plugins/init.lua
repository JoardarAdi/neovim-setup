vim.g.tmux_navigator_no_mappings = 1

vim.pack.add({
	-- UI
	"https://github.com/craftzdog/solarized-osaka.nvim",
	"https://github.com/nvim-tree/nvim-web-devicons",
	"https://github.com/nvim-lualine/lualine.nvim",
	"https://github.com/akinsho/bufferline.nvim",
	"https://github.com/b0o/incline.nvim",
	"https://github.com/folke/snacks.nvim",
	"https://github.com/folke/which-key.nvim",
	"https://github.com/folke/trouble.nvim",
	"https://github.com/folke/todo-comments.nvim",

	-- Navigation, Editing & Parsing
	"https://github.com/christoomey/vim-tmux-navigator",
	"https://github.com/stevearc/oil.nvim",
	"https://github.com/folke/flash.nvim",
	"https://github.com/echasnovski/mini.ai",
	"https://github.com/echasnovski/mini.pairs",
	"https://github.com/windwp/nvim-ts-autotag",
	"https://github.com/folke/ts-comments.nvim",
	"https://github.com/MagicDuck/grug-far.nvim",
	"https://github.com/folke/persistence.nvim",
	"https://github.com/MeanderingProgrammer/render-markdown.nvim",
	{ src = "https://github.com/ThePrimeagen/harpoon", version = "harpoon2" },
	{ src = "https://github.com/nvim-treesitter/nvim-treesitter", version = "main" },

	-- LSP, Completion, Linting & Formatting
	"https://github.com/folke/lazydev.nvim",
	"https://github.com/mason-org/mason.nvim",
	"https://github.com/mason-org/mason-lspconfig.nvim",
	"https://github.com/neovim/nvim-lspconfig",
	{ src = "https://github.com/saghen/blink.cmp", version = vim.version.range("1.*") },
	"https://github.com/rafamadriz/friendly-snippets",
	"https://github.com/stevearc/conform.nvim",
	"https://github.com/mfussenegger/nvim-lint",

	-- Git
	"https://github.com/lewis6991/gitsigns.nvim",

	-- Dependencies
	"https://github.com/nvim-lua/plenary.nvim",
}, { confirm = false })

require("joardar.plugins.ui")
require("joardar.plugins.editor")
require("joardar.plugins.lsp")
require("joardar.plugins.git")
require("joardar.plugins.ai")
require("joardar.plugins.keymaps")

pcall(require, "joardar.plugins.local")
