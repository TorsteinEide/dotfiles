vim.pack.add({
    "https://github.com/mason-org/mason.nvim",
    "https://github.com/mason-org/mason-lspconfig.nvim",
    "https://github.com/neovim/nvim-lspconfig",
    "https://github.com/WhoIsSethDaniel/mason-tool-installer.nvim",
})

require("mason").setup()

require("mason-lspconfig").setup()

require("mason-tool-installer").setup({
    ensure_installed = {
        "luacheck",
        "golangci-lint",
        "ruff",
        "eslint_d",
        "oxlint",
        "oxfmt",
    },
    run_on_start = true,
})
