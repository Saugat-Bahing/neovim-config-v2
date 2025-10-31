local omarchyTheme = "/home/saugat/.config/omarchy/current/theme/neovim.lua"
local omarchyThemeSymLink = "/home/saugat/.config/omarchy/current"
local omarchyThemeDir = "/home/saugat/.config/omarchy/themes"

local function get_current_theme()
	local ok, theme_spec = pcall(dofile, omarchyTheme)
	if ok and theme_spec then
		local opts = theme_spec[2].opts
		return { package = theme_spec[1][1], name = opts.colorscheme }
	end
end

local function get_all_themes()
	local themes = {}
	local current_theme = get_current_theme()

	for name, entity_type in vim.fs.dir(omarchyThemeDir) do
		if entity_type == "directory" or entity_type == "link" then
			local real_path = omarchyThemeDir .. "/" .. name .. "/neovim.lua"

			if entity_type == "link" then
				local resolved = vim.fn.resolve(omarchyThemeDir .. "/" .. name)
				if resolved and resolved ~= "" then
					real_path = resolved .. "/neovim.lua"
				end
			end

			if vim.uv.fs_stat(real_path) then
				local ok, theme_spec = pcall(dofile, real_path)
				if ok and theme_spec and type(theme_spec) == "table" then
					local opts = theme_spec[2] and theme_spec[2].opts
					if opts and opts.colorscheme then
						if current_theme and current_theme.name == opts.colorscheme then
							table.insert(themes, 1, {
								theme_spec[1] and theme_spec[1][1],
								name = opts.colorscheme,
								config = function()
									SetTheme(opts.colorscheme)
								end,
							})
						else
							table.insert(themes, {
								theme_spec[1] and theme_spec[1][1],
								name = opts.colorscheme,
							})
						end
					end
				else
					vim.notify("Failed to load theme file: " .. real_path, vim.log.levels.WARN)
				end
			end
		end
	end

	return themes
end

function SetTheme(theme)
	theme = theme or "tokyonight"
	vim.cmd.colorscheme(theme)

	vim.api.nvim_set_hl(0, "Normal", { bg = "none" })
	vim.api.nvim_set_hl(0, "NormalFloat", { bg = "none" })
end

vim.api.nvim_create_user_command("SetTheme", function(opts)
	SetTheme(opts.args)
end, {
	desc = "Set the colorscheme",
	nargs = "?",
	complete = function(_, _, _)
		return { "tokyonight", "rose-pine", "catppuccin" }
	end,
})

local theme_watcher = vim.uv.new_fs_event()

theme_watcher:start(
	omarchyThemeSymLink,
	{},
	vim.schedule_wrap(function(err, filename)
		if err then
			vim.notify("Theme watch error: " .. err, vim.log.levels.ERROR)
			return
		end

		if filename then
			local current_theme = get_current_theme()
			if not current_theme then
				return
			end
			SetTheme(current_theme.name)
		end
	end)
)

local all_themes = get_all_themes()
if all_themes then
	return all_themes
end

return {
	{
		"folke/tokyonight.nvim",
		lazy = false,
		name = "tokyonight",
		opts = {},
		config = function()
			SetTheme()
		end,
	},
	{
		"rose-pine/neovim",
		name = "rose-pine",
		opts = {},
	},
	{
		"catppuccin/nvim",
		name = "catppuccin",
		opts = {},
	},
}
