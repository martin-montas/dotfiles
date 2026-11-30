return {
    "zenbones-theme/zenbones.nvim",
    dependencies = "rktjmp/lush.nvim",
    lazy = false,
    priority = 1000,
    -- you can set set configuration options here
    config = function()
<<<<<<< HEAD
        vim.cmd.colorscheme('zenwritten')
=======
        vim.cmd.colorscheme('pablo')
        -- vim.api.nvim_command("hi Comment guifg=#664433")
>>>>>>> d1d200b (commit almost 2027)
    end
}
