local ls = require("luasnip")

local s = ls.snippet
local t = ls.text_node
local i = ls.insert_node

return {
    s("fig", {
        t({ "\\begin{figure}[htbp]", "    \\centering", "    \\includegraphics[width=0.8\\textwidth]{" }),
        i(1, "path/to/image.png"),
        t({ "}", "    \\caption{" }),
        i(2, "caption"),
        t({ "}", "    \\label{fig:" }),
        i(3, "label"),
        t({ "}", "\\end{figure}" }),
    }),

    s("eq", {
        t({ "\\begin{equation}", "    " }),
        i(1),
        t({ "", "\\end{equation}" }),
    }),

    s("mk", { 
        t({"$"}), 
        i(1), 
        t({"$"}), 
    }), 

    s("align", {
        t({ "\\begin{align}", "    " }),
        i(1),
        t({ "", "\\end{align}" }),
    }),

    s("item", {
        t({ "\\begin{itemize}", "    \\item " }),
        i(1),
        t({ "", "\\end{itemize}" }),
    }),

    s("enum", {
        t({ "\\begin{enumerate}", "    \\item " }),
        i(1),
        t({ "", "\\end{enumerate}" }),
    }),

    s("beg", { 
        t({"\\begin{"}), 
        i(1),
        t({"}", "", "\\end{"}),
        i(2),
        t({"}"}), 
    }),

    s("init", {
        t({
            "\\documentclass[11pt]{article}",
            "\\usepackage[left=0.8in, right=0.8in, top=0.8in, bottom=1.5in]{geometry}",
            "\\usepackage{amsmath, amssymb}",
            "\\usepackage{graphicx}",
            "",
            "\\title{",
        }),
        i(1),
        t({
            "}",
            "",
            "\\begin{document}",
            "\\maketitle",
            "",
        }),
        i(2),
        t({
            "",
            "\\end{document}",
        }),
    }),
}
