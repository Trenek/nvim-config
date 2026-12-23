-- see help highlight-groups for colors to choose
vim.o.laststatus = 2

vim.api.nvim_create_autocmd('ModeChanged', {
    pattern = { '*:[vV\22]*', '[vV\22]*:*' },
    command = 'redrawstatus',
})

return function()
    return table.concat({
        " ",
        require('trenek.statuslines.left')(),
        "%<", "%=",
        require('trenek.statuslines.lsp')(), " ",
        require('trenek.statuslines.right')(),
    })
end
