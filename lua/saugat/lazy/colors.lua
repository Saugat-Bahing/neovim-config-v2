local omarchyTheme = "/home/saugat/.config/omarchy/current/theme/neovim.lua"

local function get_current_theme()
	local ok, theme_spec = pcall(dofile, omarchyTheme)
	if ok and theme_spec then
		local opts = theme_spec[2].opts
		return { package = theme_spec[1][1], name = opts.colorscheme }
	end
end

function SetTheme(theme)
	theme = theme or "tokyonight"
	vim.cmd.colorscheme(theme)
	vim.notify("Colorscheme set to " .. theme)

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

local current_theme = get_current_theme()
if current_theme then
	return {
		current_theme.package,
		name = current_theme.name,
		opts = {},
		config = function()
			SetTheme(current_theme.name)
		end,
	}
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
