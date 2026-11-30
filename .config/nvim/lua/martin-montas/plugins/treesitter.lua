return {
        "nvim-treesitter/nvim-treesitter",
<<<<<<< HEAD
=======
        disabled = true,
>>>>>>> d1d200b (commit almost 2027)
        version = false,
        build = ":TSUpdate",
        branch = "main", 
        lazy = false,
        config = function()
                require("nvim-treesitter").setup({
<<<<<<< HEAD

                        ensure_installed = { "go", "lua" ,"python", "bash", "cpp", "zig"},
                        highlight = { enable = true, 
                        additional_vim_regex_highlighting = false,
                },
                })
        end,
}
=======
                        ensure_installed = { "go", "lua" ,"python", "bash", "cpp", "zig", "c"},
                        highlight = { enable = true, 
                        additional_vim_regex_highlighting = true, },
                })


                vim.api.nvim_create_autocmd("FileType", {
                    pattern = { "go", "python", "bash", "cpp", "zig","c"},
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
            end,
        }
>>>>>>> d1d200b (commit almost 2027)
