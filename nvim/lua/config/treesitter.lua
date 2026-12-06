vim.treesitter.language.register("javascript", "javascriptreact")
vim.treesitter.language.register("tsx", "typescriptreact")
vim.treesitter.language.register("c_sharp", "cs")

vim.api.nvim_create_autocmd("FileType", {
    pattern = { "javascript", "javascriptreact", "typescript", "typescriptreact", "python", "cs", "go", "rust" },
    callback = function(event)
        local lang = vim.treesitter.language.get_lang(event.match)
        if lang and vim.treesitter.language.add(lang) then
            vim.treesitter.start(event.buf, lang)
        end
    end,
})
