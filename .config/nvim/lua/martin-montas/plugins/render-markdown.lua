return {
    "MeanderingProgrammer/render-markdown.nvim",
    dependencies = {
        "nvim-treesitter/nvim-treesitter",
        "nvim-tree/nvim-web-devicons",
    },
    opts = {
        latex = {
            enabled = true,
            converter = { "utftex", "latex2text" },
            inline = true,
            block = true,
            position = "center",
            highlight = "RenderMarkdownMath",
        },
    },
}
