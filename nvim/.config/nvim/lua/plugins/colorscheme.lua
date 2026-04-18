return {
    {
        "uZer/pywal16.nvim",
        lazy     = false,
        priority = 1000,
        config   = function()
            require("pywal16").setup()
            vim.cmd("colorscheme pywal16")
        end,
    },
}
