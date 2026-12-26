local M = {}

---@param kind "relative"|"absolute"|"line"
function M.copy_path(kind)
	local path = vim.api.nvim_buf_get_name(0)
	if path == "" then
		vim.notify("No file associated with buffer", vim.log.levels.WARN)
		return
	end

	local result
	if kind == "absolute" then
		result = path
	elseif kind == "relative" then
		result = vim.fn.fnamemodify(path, ":.")
	elseif kind == "line" then
		local rel = vim.fn.fnamemodify(path, ":.")
		local mode = vim.fn.mode()
		if mode == "v" or mode == "V" or mode == "\22" then
			local start_line = vim.fn.line("v")
			local end_line = vim.fn.line(".")
			if start_line > end_line then
				start_line, end_line = end_line, start_line
			end
			result = ("%s:%d-%d"):format(rel, start_line, end_line)
		else
			result = ("%s:%d"):format(rel, vim.fn.line("."))
		end
	end

	if result then
		vim.fn.setreg("+", result)
		vim.notify("Copied: " .. result, vim.log.levels.INFO)
	end
end

return M
