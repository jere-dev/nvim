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

            vim.lsp.config('lua_ls', { capabilities = capabilities })
            vim.lsp.config('clangd', { capabilities = capabilities })
            vim.lsp.config('cssls', { capabilities = capabilities })
            vim.lsp.config('html', { capabilities = capabilities })
            vim.lsp.config('jdtls', { capabilities = capabilities })
            vim.lsp.config('glsl_analyzer', { capabilities = capabilities })
            vim.lsp.config('ruff', { capabilities = capabilities })
            vim.lsp.config('rust_analyzer', { capabilities = capabilities })
            vim.lsp.config('ts_ls', { capabilities = capabilities })
            vim.lsp.config('cmake', { capabilities = capabilities, filetypes = { "cmake", "CmakeLists.txt" } })

            vim.keymap.set("n", "K", vim.lsp.buf.hover, {})
            vim.keymap.set("n", "gd", vim.lsp.buf.definition, {})
            vim.keymap.set({ "n", "v" }, "<leader>ca", vim.lsp.buf.code_action, { desc = "code actions" })
        end,
    },
}
