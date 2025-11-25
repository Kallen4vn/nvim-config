return {
    {
        "folke/snacks.nvim",
        opts = function(_, opts)
        -- ASCII art personalizzata
        local logo = [[


/\___/\
( o   o )
(  =^=  )
(        )
 (         )
            (          )))))))))))


Hi Kall, let's do something.
        ]]

        opts.dashboard = opts.dashboard or {}
        opts.dashboard.preset = opts.dashboard.preset or {}

        -- Qui agganci il logo alla dashboard
        opts.dashboard.preset.header = logo

        return opts
        end,
    },
}
