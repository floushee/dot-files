vim.opt.expandtab = true
vim.opt.tabstop = 4
vim.opt.softtabstop = 4
vim.opt.shiftwidth = 4

-- Keep four-space indentation when a filetype sets its own defaults (e.g. Go).
vim.api.nvim_create_autocmd("FileType", {
    callback = function(event)
        local options = vim.bo[event.buf]
        options.expandtab = true
        options.tabstop = 4
        options.softtabstop = 4
        options.shiftwidth = 4
    end,
})
