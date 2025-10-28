local function camel_to_snake(str)
	local s = str
	s = s:gsub("([A-Z]+)([A-Z][a-z])", "%1_%2")
	s = s:gsub("([a-z%d])([A-Z])", "%1_%2")
	s = s:gsub("([A-Za-z])(%d)", "%1_%2")
	s = s:gsub("(%d)([A-Za-z])", "%1_%2")
	s = s:lower()
	return s
end

local function snake_to_camel(str)
	return str:gsub("_(%w)", function(c)
		if c:match("%d") then
			return c
		else
			return c:upper()
		end
	end)
end

local function toggle_case()
	local word = vim.fn.expand("<cword>")
	local as_snake = camel_to_snake(word)

	if word ~= as_snake then
		vim.cmd("normal! ciw" .. as_snake)
	else
		vim.cmd("normal! ciw" .. snake_to_camel(word))
	end
end

-- Keybinding: <leader>sc
vim.keymap.set("n", "<leader>sc", toggle_case, { noremap = true, silent = true })
