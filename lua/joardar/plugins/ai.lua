local M = {}

function M.winbar()
	if vim.api.nvim_get_current_win() ~= vim.g.statusline_winid then
		return "%#Comment# Antigravity %*"
	end
	if vim.fn.mode() == "t" then
		return "%#DiagnosticWarn# Antigravity [INSERT] (jk / Ctrl-x: Normal | Ctrl-\\: Hide) %*"
	end
	return "%#DiagnosticInfo# Antigravity [NORMAL] (i: Insert | q: Hide) %*"
end

function M.toggle_agy()
	Snacks.terminal.toggle("agy", {
		auto_insert = false,
		win = {
			position = "right",
			width = 0.4,
			wo = {
				winbar = "%{%v:lua.require('joardar.plugins.ai').winbar()%}",
			},
			keys = {
				term_normal_jk = {
					"jk",
					"<C-\\><C-n>",
					mode = "t",
					desc = "Switch to Normal mode",
				},
				term_normal_cx = {
					"<C-x>",
					"<C-\\><C-n>",
					mode = "t",
					desc = "Switch to Normal mode",
				},
				term_hide = {
					"<C-\\>",
					function(self)
						self:hide()
					end,
					mode = "t",
					desc = "Hide Antigravity",
				},
				term_left = {
					"<C-h>",
					"<C-\\><C-n><C-w>h",
					mode = "t",
					desc = "Go to left window",
				},
			},
		},
	})
end

return M
