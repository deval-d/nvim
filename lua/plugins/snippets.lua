return {
    {
        "L3MON4D3/LuaSnip",
        config = function()
            require("luasnip").add_snippets("tex", require("snippets.latex"))
        end,
    },
}
