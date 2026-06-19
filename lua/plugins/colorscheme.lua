return {
    {
        "AlexvZyl/nordic.nvim",
        priority = 1000,
        config = function()
            require("nordic").load()

            local function make_transparent()
                local groups = {
                    "Normal",
                    "NormalNC",
                    "SignColumn",
                    "FoldColumn",
                    "LineNr",
                    "EndOfBuffer",
                    "StatusLine",
                    "StatusLineNC",
                    "WinSeparator",
                    "NormalFloat",
                    "FloatBorder",
                    "Pmenu",
                }

                for _, group in ipairs(groups) do
                    vim.api.nvim_set_hl(0, group, { bg = "NONE" })
                end

                vim.api.nvim_set_hl(0, "Comment", { fg = "#7f93ad", italic = true })
                vim.api.nvim_set_hl(0, "@comment", { link = "Comment" })
            end

            make_transparent()
            vim.api.nvim_create_autocmd("ColorScheme", {
                pattern = "*",
                callback = make_transparent,
            })
        end,
    },
}
