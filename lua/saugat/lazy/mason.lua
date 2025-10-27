return {
    "mason-org/mason-nvim",
    url = "https://github.com/mason-org/mason.nvim.git",
    opts = {},
    config = function()
        require("mason").setup()
    end,
}
