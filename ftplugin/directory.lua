vim.wo[0][0].cursorline = true
vim.wo[0][0].spell = false

local create = require('trenek.dir.actions.create')
local rename = require('trenek.dir.actions.rename')
local delete = require('trenek.dir.actions.delete')
local opts = {
    buffer = true,
    nowait = true,
    silent = true
}

vim.keymap.set('n', 'o', create, opts)
vim.keymap.set('n', 'dd', delete, opts)
vim.keymap.set('x', 'd', delete, opts)
vim.keymap.set('n', 'grn', rename, opts)
