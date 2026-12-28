return {
    {
        "mfussenegger/nvim-dap",
        dependencies = {
            "rcarriga/nvim-dap-ui",
            "nvim-neotest/nvim-nio",
            "julianolf/nvim-dap-lldb",
        },

        config = function()
            local dap = require("dap")
            local dapui = require("dapui")

            -- UI setup
            dapui.setup(
                {
                    layouts = {
                        {
                            elements = {
                                "scopes",
                                "breakpoints",
                                "stacks",
                                "watches",
                            },
                            size = 50, -- Width of left panel
                            position = "left",
                        },
                        {
                            elements = {
                                "repl",
                                "console",
                            },
                            size = 15, -- Height of bottom panel
                            position = "bottom",
                        },
                    },
                }
            )

            -- LLDB setup
            require("dap-lldb").setup()

            -- Automatically open UI
            dap.listeners.after.event_initialized["dapui_config"] = function()
                dapui.open()
            end

            -- Automatically close UI
            dap.listeners.before.event_terminated["dapui_config"] = function()
                dapui.close()
            end

            dap.listeners.before.event_exited["dapui_config"] = function()
                dapui.close()
            end

            -- Keybindings
            vim.keymap.set("n", "<F5>", dap.continue)
            vim.keymap.set("n", "<F10>", dap.step_over)
            vim.keymap.set("n", "<F11>", dap.step_into)
            vim.keymap.set("n", "<F12>", dap.step_out)
            vim.keymap.set("n", "<leader>b", dap.toggle_breakpoint)
            vim.keymap.set("n", "<leader>du", dapui.toggle)
            vim.keymap.set("n", "<leader>dr", dap.repl.open)
        end,
    },
}
