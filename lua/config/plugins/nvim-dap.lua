return {
    "mfussenegger/nvim-dap",
    dependencies = {
        "nvim-neotest/nvim-nio",
        "rcarriga/nvim-dap-ui",
        "williamboman/mason.nvim",
        "jay-babu/mason-nvim-dap.nvim",
    },
    config = function()
        local dap, dapui = require("dap"), require("dapui")
        dapui.setup()

        require("mason-nvim-dap").setup({
            ensure_installed = { "cpptools" },
        })

        dap.adapters.cppdbg = {
            id = "cppdbg",
            type = "executable",
            command = vim.fn.stdpath("data") .. "/mason/packages/cpptools/extension/debugAdapters/bin/OpenDebugAD7",
            options = {
                detached = false,
            },
        }

        dap.configurations.cpp = {
            {
                name = "Launch file",
                type = "cppdbg",
                request = "launch",
                program = function()
                    return vim.fn.input("Path to executable: ", vim.fn.getcwd() .. "/", "file")
                end,
                cwd = "${workspaceFolder}",
                stopAtEntry = false,
            },
        }

        dap.configurations.c = dap.configurations.cpp

        -- ------------------------------------------------------------------------------------------------
        -- Add this to your init.lua or config
        -- vim.env.MSYS2_DIR = "C:/msys64"
        -- vim.env.MSYSTEM_PREFIX = "C:/msys64/ucrt64"

        -- dap.adapters.gdb = {
        --     type = "executable",
        --     command = "gdb",
        --     args = {
        --         "--interpreter=dap",
        --         "-ex",
        --         "directory " .. vim.fn.getcwd():gsub("\\", "/"), -- Force Unix-style
        --         "-ex",
        --         "set substitute-path /c/projects/game-engine " .. vim.fn.getcwd():gsub("\\", "/"),
        --         "-ex",
        --         "set substitute-path C://projects//game-engine " .. vim.fn.getcwd():gsub("\\", "/"),
        --     },
        -- }
        --
        -- dap.configurations.cpp = {
        --     {
        --         name = "Debug with GDB",
        --         type = "gdb",
        --         request = "launch",
        --         program = "${workspaceFolder}\\main.exe",
        --         cwd = "${workspaceFolder}",
        --         stopAtEntry = false,
        --         args = {},
        --         sourceMap = {
        --             -- Handle Windows path ambiguity
        --             ["C:\\\\projects\\\\game-engine"] = "${workspaceFolder}",
        --             ["C:/projects/game-engine"] = "${workspaceFolder}",
        --             ["C:projectsgame-engine"] = "${workspaceFolder}",
        --         },
        --         env = {
        --             ["_NT_SYMBOL_PATH"] = "${workspaceFolder}", -- Windows debug symbol search
        --         },
        --         setupCommands = {
        --             {
        --                 text = "set case-sensitive on", -- Force case sensitivity
        --                 ignoreFailures = true,
        --             },
        --         },
        --     },
        -- }
        --
        -- require("dap").set_log_level("DEBUG")
        -- --------------------------------------------------------------------------
        -- dap.adapters.gdb = {
        --     type = "executable",
        --     command = "gdb", -- your system gdb in PATH
        --     args = {
        --         "-ex",
        --         "directory ${workspaceFolder}", -- GDB accepts forward slashes in Windows
        --         "--interpreter=dap",
        --     },
        -- }
        --
        -- dap.configurations.cpp = {
        --     {
        --         name = "Debug with GDB",
        --         type = "gdb", -- matches the adapter name
        --         request = "launch",
        --         program = function()
        --             return vim.fn.input("Path to exe: ", vim.fn.getcwd():gsub("\\\\", "/") .. "/main.exe", "file")
        --         end,
        --         cwd = "${workspaceFolder}",
        --         stopAtEntry = false,
        --         args = {},
        --         sourceMap = {
        --             -- Match EXACT build system paths
        --             ["C:\\projects\\game-engine"] = "${workspaceFolder}",
        --
        --             -- Alternative if built with different path format
        --             ["C:/projects/game-engine"] = "${workspaceFolder}",
        --         },
        --         env = {
        --             ["PATH"] = "${env:PATH};${workspaceFolder}", -- Help find DLLs if needed
        --         },
        --     },
        -- }

        -- dap.configurations.c = dap.configurations.cpp
        -- dap.configurations.rust = dap.configurations.cpp
        -- ----------------------------------------------------------------------------
        -- -- Configure mason-nvim-dap (key fix: let it handle adapters)
        -- require("mason-nvim-dap").setup({
        --     ensure_installed = { "codelldb" }, -- Ensure codelldb is installed
        --     handlers = {
        --         -- Don't override existing configs
        --         function(config)
        --             require("mason-nvim-dap").default_setup(config)
        --         end,
        --     },
        -- })
        --
        -- local mason_registry = require("mason-registry")
        -- -- adjust this if you installed codelldb somewhere else
        -- local codelldb_root = mason_registry.get_package("codelldb"):get_install_path() .. "\\extension\\"
        -- local codelldb_exe = codelldb_root .. "adapter\\codelldb"
        -- local liblldb = codelldb_root .. "lldb\\bin\\liblldb.dll" -- on Windows this might be .dll
        --
        -- dap.adapters.codelldb = {
        --     type = "server",
        --     host = "127.0.0.1",
        --     port = "${port}",
        --     executable = {
        --         command = codelldb_exe,
        --         args = { "--liblldb", liblldb, "--port", "${port}" },
        --     },
        -- }
        --
        -- dap.configurations.cpp = {
        --     {
        --         name = "Debug C++ (codelldb)",
        --         type = "codelldb", -- must match the adapter name
        --         request = "launch",
        --         program = function()
        --             return vim.fn.input("Path to exe: ", vim.fn.getcwd() .. "\\", "file")
        --         end,
        --         cwd = "${workspaceFolder}",
        --         stopOnEntry = false, -- we’ll break at main() instead
        --         showDisassembly = "never",
        --
        --         -- 1) bind a breakpoint at main so you land in your source, not CRT startup
        --         initCommands = { "breakpoint set --name main" },
        --
        --         -- 2) map the DWARF‑embedded paths onto your workspace
        --         --    if CodeLLDB still can’t find your file, LLDB will drop to assembly
        --         --    here we translate the path you see in `image lookup -vn main`
        --         --    into your ${workspaceFolder}
        --         -- sourceMap = {
        --         -- key: the prefix LLDB prints in debug info
        --         -- value: your local workspaceFolder
        --         -- ["C:\\msys64\\home\\you\\project"] = "${workspaceFolder}",
        --         -- },
        --
        --         -- 3) resolve by file‑name if all else fails
        --         breakpointMode = "file",
        --     },
        -- }
        --
        -- -- use the same for C and Rust
        -- dap.configurations.c = dap.configurations.cpp
        -- dap.configurations.rust = dap.configurations.cpp
        -- -----------------------------------------------------
        -- dap.adapters.codelldb = {
        --     type = "server",
        --     port = "${port}",
        --     executable = {
        --         command = vim.fn.stdpath("data") .. "/mason/packages/codelldb/extension/adapter/codelldb",
        --         args = { "--port", "${port}" },
        --
        --         -- On windows you may have to uncomment this:
        --         detached = false,
        --     },
        -- }
        -- dap.configurations.cpp = {
        --     {
        --         name = "Debug C++",
        --         type = "codelldb",
        --         request = "launch",
        --         program = function()
        --             return vim.fn.input("Path to executable: ", vim.fn.getcwd() .. "\\", "file")
        --         end,
        --         cwd = "${workspaceFolder}",
        --         stopOnEntry = false,
        --         terminal = "integrated",
        --         showDisassembly = "never",
        --         initCommands = { "breakpoint set --name main" },
        --     },
        -- }
        --
        -- dap.configurations.c = dap.configurations.cpp
        -- dap.configurations.rust = dap.configurations.cpp
        -- -------------------------------------------------------------
        --
        -- -- Explicitly configure codelldb adapter (important!)
        -- dap.adapters.codelldb = {
        --     type = "server",
        --     port = "${port}",
        --     executable = {
        --         command = vim.fn.stdpath("data") .. "/mason/packages/codelldb/extension/adapter/codelldb",
        --         args = { "--port", "${port}" },
        --     },
        -- }
        --
        -- dap.configurations.cpp = {
        --     {
        --         name = "Debug C++",
        --         type = "codelldb",
        --         request = "launch",
        --         program = "${workspaceFolder}/build/my_program.exe",
        --         cwd = "${workspaceFolder}",
        --         stopOnEntry = false,
        --         args = {},
        --         env = {
        --             PATH = "C:\\msys64\\mingw64\\bin;" .. os.getenv("PATH"),
        --         },
        --         initCommands = {
        --             [[settings set target.source-map "C:/projects/game engine" "C:/projects/game engine"]],
        --             "settings set target.debug-file-search-paths ${workspaceFolder}",
        --         },
        --         sourceMap = {
        --             ["C:/projects/game engine"] = "${workspaceFolder}",
        --         },
        --         terminal = "integrated",
        --         showDisassembly = "never",
        --     },
        -- }

        dap.listeners.after.event_initialized["dapui_config"] = function()
            dapui.open()
        end
        dap.listeners.before.event_terminated["dapui_config"] = function()
            dapui.close()
        end
        dap.listeners.before.event_exited["dapui_config"] = function()
            dapui.close()
        end

        vim.keymap.set("n", "<Leader>dt", ":DapToggleBreakpoint<CR>")
        vim.keymap.set("n", "<Leader>dc", ":DapContinue<CR>")
        vim.keymap.set("n", "<Leader>dx", ":DapTerminate<CR>")
        vim.keymap.set("n", "<Leader>do", ":DapStepOver<CR>")
    end,
}
