require("mason").setup({
    registries = {
        "github:mason-org/mason-registry",
        "github:Crashdummyy/mason-registry", -- Roslyn version required by roslyn.nvim
    },
})
require("roslyn").setup()

vim.lsp.enable({ "ts_ls", "pyright", "gopls", "rust_analyzer" })
vim.diagnostic.config({ virtual_text = true })
