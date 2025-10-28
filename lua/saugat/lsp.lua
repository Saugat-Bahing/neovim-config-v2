-- Lua {{{
vim.lsp.config.lua_ls = {
    cmd = { "lua-language-server" },
    filetypes = { "lua" },
    root_markers = { ".luarc.json", vim.uv.cwd() },
    settings = {
        Lua = {
            telemetry = {
                enable = false,
            },
            diagnostics = {
                globals = { "vim" }
            },
        },
    },
}
vim.lsp.enable("lua_ls")
--- }}}
