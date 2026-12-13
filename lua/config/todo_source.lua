local source = {}

local TYPES = {
	{ "TODO", "Something to do" },
	{ "FIXME", "Broken, needs a fix" },
	{ "BUG", "Known bug" },
	{ "NOTE", "Note for readers" },
	{ "HACK", "Temporary workaround" },
	{ "WARN", "Warning" },
	{ "PERF", "Performance issue" },
	{ "TEST", "Needs a test" },
}

function source.new()
	return setmetatable({}, { __index = source })
end

function source:enabled()
	return true
end

function source:get_trigger_characters()
	return { "_" }
end

function source:get_completions(ctx, callback)
	local empty = { items = {}, is_incomplete_forward = false, is_incomplete_backward = false }
	local col = ctx.cursor[2]
	local before = ctx.line:sub(1, col)

	-- an underscore that starts a word (so snake_case names do not trigger it)
	local start = before:match("()_%w*$")
	if not start then
		callback(empty)
		return function() end
	end
	local prev = before:sub(start - 1, start - 1)
	if prev ~= "" and not prev:match("%s") then
		callback(empty)
		return function() end
	end

	-- comment prefix for this filetype: "-- ", "// ", "# ", ...
	local prefix = (vim.bo.commentstring:gsub("%%s", ""):gsub("^%s*(.-)%s*$", "%1"))
	if prefix ~= "" then prefix = prefix .. " " end

	local row = ctx.cursor[1] - 1
	local items = {}
	for _, t in ipairs(TYPES) do
		table.insert(items, {
			label = t[1],
			filterText = "_" .. t[1]:lower(),
			kind = 15, -- Snippet icon
			documentation = t[2],
			textEdit = {
				newText = prefix .. t[1] .. ": ",
				range = {
					start = { line = row, character = start - 1 },
					["end"] = { line = row, character = col },
				},
			},
		})
	end

	callback({ items = items, is_incomplete_forward = false, is_incomplete_backward = false })
	return function() end
end

return source
