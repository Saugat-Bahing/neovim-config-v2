return {
	"NeogitOrg/neogit",
	dependencies = {
		"nvim-lua/plenary.nvim", -- required
		"sindrets/diffview.nvim", -- optional - Diff integration
	},
	config = function()
		require("neogit").setup({
			integrations = {
				diffview = true,
			},
		})
		local diffview = require("diffview")
		vim.keymap.set("n", "<leader>ng", ":Neogit<CR>", { noremap = true, silent = true })
		vim.keymap.set("n", "<leader>dv", function()
			local lib = require("diffview.lib")
			if lib.get_current_view() then
				diffview.close()
			else
				diffview.open()
			end
		end, { noremap = true, silent = true })
	end,
}
