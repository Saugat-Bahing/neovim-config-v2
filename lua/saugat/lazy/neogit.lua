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
		vim.keymap.set("n", "<leader>ng", ":Neogit<CR>", { noremap = true, silent = true })
		vim.keymap.set("n", "<leader>odf", ":DiffviewOpen<CR>", { noremap = true, silent = true })
		vim.keymap.set("n", "<leader>cdf", ":DiffviewClose<CR>", { noremap = true, silent = true })
	end,
}
