return {
    {
        "williamboman/mason.nvim",
        config = function()
            require("mason").setup()
        end,
    },
    {
        "williamboman/mason-lspconfig.nvim",
        dependencies = { "WhoIsSethDaniel/mason-tool-installer.nvim" },
        config = function()
            require("mason-lspconfig").setup({
                ensure_installed = {
                    "lua_ls",
                    "clangd",
                    "cssls",
                    "cmake",
                    "html",
                    "jdtls",
                    "glsl_analyzer",
                    "ruff",
                    "rust_analyzer",
                    "ts_ls",
                },
            })

            require("mason-tool-installer").setup({
                -- Install these linters, formatters, debuggers automatically
                ensure_installed = {
                    "black",
                    "debugpy",
                    "clang-format",
                    "cpptools",
                    "flake8",
                    "isort",
                    "mypy",
                    "pylint",
                },
            })
        end,
    },
    {
        "neovim/nvim-lspconfig",
        dependencies = {
            "saghen/blink.cmp",
            {
                "folke/lazydev.nvim",
                opts = {
                    library = {
                        { path = "${3rd}/luv/library", words = { "vim%.uv" } },
                    },
                },
            },
        },
        config = function()
            local capabilities = require("blink.cmp").get_lsp_capabilities()
            local lspconfig = require("lspconfig")

            lspconfig.lua_ls.setup({ capabilites = capabilities })
            lspconfig.clangd.setup({ capabilites = capabilities })
            lspconfig.cssls.setup({ capabilites = capabilities })
            lspconfig.html.setup({ capabilites = capabilities })
            lspconfig.jdtls.setup({ capabilites = capabilities })
            lspconfig.glsl_analyzer.setup({ capabilites = capabilities })
            lspconfig.ruff.setup({ capabilites = capabilities })
            lspconfig.rust_analyzer.setup({ capabilites = capabilities })
            lspconfig.ts_ls.setup({ capabilites = capabilities })
            lspconfig.cmake.setup({ capabilities = capabilities, filetypes = { "cmake", "CmakeLists.txt" } })

            vim.keymap.set("n", "K", vim.lsp.buf.hover, {})
            vim.keymap.set("n", "gd", vim.lsp.buf.definition, {})
            vim.keymap.set({ "n", "v" }, "<leader>ca", vim.lsp.buf.code_action, {})
        end,
    },
}
