return {
    "nvimtools/none-ls.nvim",
    event = "VeryLazy",
    dependencies = {
        "nvimtools/none-ls-extras.nvim",
    },
    config = function()
        local null_ls = require("null-ls")

        null_ls.setup({
            sources = {
                null_ls.builtins.formatting.stylua,
                null_ls.builtins.formatting.clang_format,
                null_ls.builtins.completion.spell,
                null_ls.builtins.completion.luasnip,
                null_ls.builtins.formatting.black,
                null_ls.builtins.formatting.isort,
                null_ls.builtins.diagnostics.mypy,
                null_ls.builtins.diagnostics.pylint,
                require("none-ls.diagnostics.flake8").with({
                    extra_args = { "--max-line-length", "88" },
                }),

                --"debugpy",
            },
        })

        vim.api.nvim_create_autocmd("BufWritePre", {
            buffer = vim.api.nvim_get_current_buf(),
            callback = function()
                vim.lsp.buf.format({})
            end,
        })

        -- vim.keymap.set("n", "<leader>gf", vim.lsp.buf.format, {})
    end,
}
