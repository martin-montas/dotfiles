return {
    "nvim-treesitter/nvim-treesitter",
    disabled = true,
    version = false,
    build = ":TSUpdate",
    branch = "main", 
    lazy = false,
    config = function()
        require("nvim-treesitter").setup({
            ensure_installed = { "go", "lua" ,"python", "bash", "cpp", "zig","c"},
            highlight = { enable = true, 
            additional_vim_regex_highlighting = false,
        },
        vim.api.nvim_create_autocmd("FileType", {
            pattern = { "go", "python", "bash", "cpp", "zig","c", "python"},
            callback = function(args)
                local ok, err = pcall(vim.treesitter.start, args.buf)
                if not ok then
                    vim.notify(
                        "Tree-sitter parser unavailable: " .. err,
                        vim.log.levels.WARN
                    )
                end
            end,
        })
        })
end,
}
