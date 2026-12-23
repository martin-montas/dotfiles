-- return {
--     "zenbones-theme/zenbones.nvim",
--     dependencies = "rktjmp/lush.nvim",
--     lazy = false,
--     priority = 1000,
--     -- you can set set configuration options here
--     config = function()
--         vim.cmd.colorscheme('tokyobones')
--         --vim.api.nvim_command("hi Comment guifg=#664433")
--         --vim.api.nvim_command("hi Normal ctermbg=black ctermfg=gray")
--     end
-- }
return{ 
    "blazkowolf/gruber-darker.nvim" ,
     config = function()
         vim.cmd.colorscheme('gruber-darker')
         --vim.api.nvim_command("hi Comment guifg=#664433")
         --vim.api.nvim_command("hi Normal ctermbg=black ctermfg=gray")
     end

}
-- Using lazy.nvim
-- lazy.nvim

-- return {
--   "thesimonho/kanagawa-paper.nvim",
--   lazy = false,
--   priority = 1000,
--   opts = {},
-- 
--     config = function()
--         vim.cmd.colorscheme('bruh')
--         --vim.api.nvim_command("hi Comment guifg=#664433")
--         --vim.api.nvim_command("hi Normal ctermbg=black ctermfg=gray")
--     end
-- }


