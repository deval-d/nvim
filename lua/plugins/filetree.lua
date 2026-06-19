return {
    {
        "nvim-tree/nvim-tree.lua",
        dependencies = {
            "nvim-tree/nvim-web-devicons",
        },
        keys = {
            { "<leader>e", "<cmd>NvimTreeToggle<cr>", desc = "Toggle file tree" },
        },
        config = function()
            require("nvim-tree").setup({
                view = {
                    width = 32,
                    side = "left",
                },
                renderer = {
                    group_empty = true,
                    highlight_git = true,
                    indent_markers = {
                        enable = true,
                    },
                },
                filters = {
                    dotfiles = false,
                },
                git = {
                    enable = true,
                },
                actions = {
                    open_file = {
                        quit_on_open = false,
                        resize_window = true,
                    },
                },
            })

            vim.api.nvim_set_hl(0, "NvimTreeNormal", { bg = "NONE" })
            vim.api.nvim_set_hl(0, "NvimTreeNormalNC", { bg = "NONE" })
            vim.api.nvim_set_hl(0, "NvimTreeEndOfBuffer", { bg = "NONE" })
        end,
    },
}
