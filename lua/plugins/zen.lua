return {
    {
        "folke/zen-mode.nvim",
        opts = {
            window = {
                width = 0.8,
                height = 0.9,
                options = {
                    number = false,
                    relativenumber = false,
                },
            },
            plugins = {
                options = {
                    laststatus = 0, -- nasconde la statusline
                },
                gitsigns = { enabled = true },
                tmux = { enabled = false },
            },
        },
        keys = {
            { "<leader>z", function() require("zen-mode").toggle() end, desc = "Toggle Zen Mode" },
        },
    },
}
