return {
    {
        "lervag/vimtex",
        lazy = false,
        init = function()
            vim.g.tex_flavor = "latex"

            vim.g.vimtex_view_method = "skim"

            vim.g.vimtex_compiler_method = "latexmk"

            vim.g.vimtex_compiler_latexmk = {
                aux_dir = "",
                out_dir = "",
                callback = 1,
                continuous = 1,
                executable = "latexmk",
                options = {
                    "-pdf",
                    "-interaction=nonstopmode",
                    "-synctex=1",
                },
            }

            vim.g.vimtex_quickfix_mode = 0
        end,
        config = function()
            vim.api.nvim_create_autocmd("FileType", {
                pattern = "tex",
                callback = function()
                    vim.keymap.set("n", "<leader>ll", "<cmd>VimtexCompile<cr>", {
                        buffer = true,
                        desc = "Start LaTeX compiler",
                    })

                    vim.keymap.set("n", "<leader>lv", "<cmd>VimtexView<cr>", {
                        buffer = true,
                        desc = "View LaTeX PDF",
                    })

                    vim.keymap.set("n", "<leader>ls", "<cmd>VimtexStop<cr>", {
                        buffer = true,
                        desc = "Stop LaTeX compiler",
                    })

                    vim.cmd("silent! VimtexCompile")
                end,
            })
        end,
    },
}
