return {
    {
        "ibhagwan/fzf-lua",
        dependencies = { "nvim-tree/nvim-web-devicons" },
        config = function()
        local fzf = require("fzf-lua")

        fzf.setup({
            winopts = {
                height = 0.90,
                width = 0.90,
                preview = {
                    layout = "vertical",
                },
            },
        })

        -- MAPPATURE
        vim.keymap.set("n", "<leader>ff", fzf.files, { desc = "FZF: Cerca file" })
        vim.keymap.set("n", "<leader>fg", fzf.live_grep, { desc = "FZF: Cerca nel progetto" })
        vim.keymap.set("n", "<leader>fb", fzf.buffers, { desc = "FZF: Buffer aperti" })
        vim.keymap.set("n", "<leader>fr", fzf.oldfiles, { desc = "FZF: File recenti" })
        vim.keymap.set("n", "<leader>f/", fzf.grep_cword, { desc = "FZF: Cerca parola sotto cursore" })
        end,
    },
}
