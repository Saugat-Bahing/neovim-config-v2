-- Lua {{{
vim.lsp.config.lua_ls = {
	cmd = { "lua-language-server" },
	filetypes = { "lua" },
	root_markers = { ".luarc.json" },
	settings = {
		Lua = {
			telemetry = {
				enable = false,
			},
			diagnostics = {
				globals = { "vim" },
			},
		},
	},
}
vim.lsp.enable("lua_ls")
--- }}}

-- Ruby LSP (Shopify) {{{
vim.lsp.config.ruby_ls = {
	cmd = { "ruby-lsp" },
	filetypes = { "ruby" },
	root_markers = { "Gemfile", ".ruby-lsp" },
	init_options = {
		enabledFeatures = {
			documentHighlights = true,
			documentSymbols = true,
			foldingRanges = true,
			formatting = true,
			hover = true,
			inlayHint = true,
			diagnostics = true,
			codeActions = true,
			completion = true,
			definition = true,
			semanticHighlighting = true,
		},
	},
}
vim.lsp.enable({ "ruby_ls" })
-- }}}

-- TSServer {{{
vim.lsp.config.ts_ls = {
	cmd = { "typescript-language-server", "--stdio" },
	filetypes = { "javascript", "javascriptreact", "javascript.jsx", "typescript", "typescriptreact", "typescript.tsx" },
	root_markers = { "tsconfig.json", "jsconfig.json", "package.json" },

	init_options = {
		hostInfo = "neovim",
	},
}
vim.lsp.enable("ts_ls")
-- }}}
