return {
    "zenbones-theme/zenbones.nvim",
    dependencies = "rktjmp/lush.nvim",
    lazy = false,
    priority = 1000,
    -- you can set set configuration options here
    config = function()
        vim.cmd.colorscheme('zenwritten')
        --vim.api.nvim_command("hi Comment guifg=#664433")
        --vim.api.nvim_command("hi Normal ctermbg=black ctermfg=gray")
    end
}
