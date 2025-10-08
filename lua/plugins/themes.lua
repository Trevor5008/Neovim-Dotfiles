return {
    "craftzdog/solarized-osaka.nvim",
    lazy = false,
    priority = 1000,
    config = function()
        require("solarized-osaka").setup({
            transparent = true,
            terminal_colors = true
        })
        -- load the colorscheme here
        vim.cmd([[colorscheme solarized-osaka]])
    end
}
