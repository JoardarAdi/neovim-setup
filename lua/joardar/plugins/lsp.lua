require("mason").setup({})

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
