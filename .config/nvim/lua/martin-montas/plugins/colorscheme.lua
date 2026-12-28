return{ 
 "craftzdog/solarized-osaka.nvim",
    lazy = false,
    priority = 1000,
     config = function()
         -- vim.cmd.colorscheme('sunset_cloud')
         vim.cmd.colorscheme('solarized-osaka')
         --vim.api.nvim_command("hi Comment guifg=#664433")
         --vim.api.nvim_command("hi Normal ctermbg=black ctermfg=gray")
     end

}


