vim.api.nvim_create_user_command("ReloadConfig", function()
	vim.cmd("source $MYVIMRC")
	vim.notify("Reloaded init.lua", vim.log.levels.INFO)
end, {})
