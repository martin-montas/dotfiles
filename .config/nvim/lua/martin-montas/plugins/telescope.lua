return {
<<<<<<< HEAD
  "nvim-telescope/telescope.nvim",
  branch = "master",
  dependencies = {
    "nvim-lua/plenary.nvim",
    { "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
    "nvim-tree/nvim-web-devicons",
    "folke/todo-comments.nvim",
  },
  config = function()
    local telescope = require("telescope")
    local transform_mod = require("telescope.actions.mt").transform_mod

    telescope.setup({
      defaults = {
        path_display = { "smart" },
        mappings = {
          i = {
          },
        },
      },
    })

    telescope.load_extension("fzf")

    -- Set key-maps
    local keymap = vim.keymap -- For conciseness

    -- keymap.set("n", "<leader>m", "<cmd>Telescope diagnostics<CR>", { desc = "diagnostics" })
    keymap.set("n", "<leader>ff", "<cmd>Telescope find_files<cr>", { desc = "Fuzzy find files in cwd" })
    keymap.set("n", "<leader>fr", "<cmd>Telescope oldfiles<cr>", { desc = "Fuzzy find recent files" })
    keymap.set("n", "<leader>fg", "<cmd>Telescope live_grep<cr>", { desc = "Find string in cwd" })
    keymap.set("n", "<leader>fs", "<cmd>Telescope grep_string<cr>", { desc = "Find string under cursor in cwd" })
    keymap.set("n", "<leader>ft", "<cmd>TodoTelescope<cr>", { desc = "Find todos" })
    vim.keymap.set("n", "<leader>ff", "<cmd>Telescope find_files<cr>", { desc = "Fuzzy find files in cwd" })
    vim.keymap.set("n", "<leader>fr", "<cmd>Telescope oldfiles<cr>", { desc = "Fuzzy find recent files" })
    vim.keymap.set("n", "<leader>fg", "<cmd>Telescope live_grep<cr>", { desc = "Find string in cwd" })
    vim.keymap.set("n", "<leader>fs", "<cmd>Telescope grep_string<cr>", { desc = "Find string under cursor in cwd" })
    vim.keymap.set("n", "<leader>ft", "<cmd>TodoTelescope<cr>", { desc = "Find todos" })
  end,
=======
    "nvim-telescope/telescope.nvim",
    branch = "master",
    dependencies = {
        "nvim-lua/plenary.nvim",
        {
            "nvim-telescope/telescope-fzf-native.nvim",
            build = "make",
        },
        "nvim-tree/nvim-web-devicons",
        "folke/todo-comments.nvim",
    },

    config = function()
        local telescope = require("telescope")

        telescope.setup({
            defaults = {
                path_display = { "smart" },
                mappings = {
                    i = {},
                },
            },
        })

        telescope.load_extension("fzf")

        local keymap = vim.keymap.set

        keymap("n", "<leader>ff", "<cmd>Telescope find_files<CR>",
            { desc = "Find files" })

        keymap("n", "<leader>fr", "<cmd>Telescope oldfiles<CR>",
            { desc = "Find recent files" })

        keymap("n", "<leader>fg", "<cmd>Telescope live_grep<CR>",
            { desc = "Search project" })

        keymap("n", "<leader>fs", "<cmd>Telescope grep_string<CR>",
            { desc = "Search word under cursor" })

        keymap("n", "<leader>ft", "<cmd>TodoTelescope<CR>",
            { desc = "Find TODOs" })
    end,
>>>>>>> d1d200b (commit almost 2027)
}
