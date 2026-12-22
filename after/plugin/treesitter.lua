vim.schedule(function()
    local treesitter = require('nvim-treesitter')

    treesitter.install({
        'c',
        'cpp',
        'lua',
        'vim',
        'vimdoc',
        'markdown',
        'gitcommit'
    })
end)

vim.api.nvim_create_autocmd('PackChanged', {
    callback = function(ev)
        if ev.data.spec.name == 'nvim-treesitter' and ev.data.kind == 'update' then
            require('nvim-treesitter').update()
        end
    end
})

vim.api.nvim_create_autocmd('FileType', {
    callback = function()
        local treesitter = require('nvim-treesitter')
        local ft = vim.bo.filetype
        local lang = vim.treesitter.language.get_lang(ft)

        if vim.tbl_contains(treesitter.get_available(), lang) then
            treesitter.install({ lang }):wait(10000)

            vim.treesitter.start()
        end
    end
})
