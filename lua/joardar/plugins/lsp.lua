require("lazydev").setup({
	library = {
		{ path = "${3rd}/luv/library", words = { "vim%.uv" } },
		{ path = "snacks.nvim", words = { "Snacks" } },
	},
})

require("mason").setup({})
require("mason-lspconfig").setup({
	ensure_installed = {
		"lua_ls",
		"ts_ls",
		"tailwindcss",
		"jsonls",
		"yamlls",
	},
	automatic_enable = false,
})

vim.lsp.config("lua_ls", {
	settings = {
		Lua = {
			diagnostics = {
				globals = { "vim", "Joardar", "Snacks" },
			},
			workspace = {
				checkThirdParty = false,
			},
		},
	},
})

vim.lsp.enable({
	"lua_ls",
	"ts_ls",
	"tailwindcss",
	"jsonls",
	"yamlls",
	"marksman",
})

vim.diagnostic.config({
	virtual_text = true,
	severity_sort = true,
})

require("blink.cmp").setup({
	keymap = { preset = "default" },
	appearance = {
		nerd_font_variant = "mono",
	},
	completion = {
		documentation = { auto_show = true },
	},
	sources = {
		default = { "lsp", "path", "snippets", "buffer" },
	},
})

require("conform").setup({
	formatters_by_ft = {
		lua = { "stylua" },
		javascript = { "prettier" },
		typescript = { "prettier" },
		javascriptreact = { "prettier" },
		typescriptreact = { "prettier" },
		json = { "prettier" },
		markdown = { "prettier" },
	},
	format_on_save = {
		timeout_ms = 500,
		lsp_format = "fallback",
	},
})

local lint = require("lint")
lint.linters_by_ft = {}

vim.api.nvim_create_autocmd({ "BufEnter", "BufWritePost", "InsertLeave" }, {
	group = vim.api.nvim_create_augroup("joardar_lint", { clear = true }),
	callback = function()
		if vim.bo.modifiable then
			lint.try_lint()
		end
	end,
	desc = "Run nvim-lint",
})
