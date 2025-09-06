return {
    "rebelot/kanagawa.nvim",
    config = function()
        require("kanagawa").setup({
            compile = true,
        })
    end,
    build = function()
        vim.cmd("KanagawaCompile")
    end,
}
