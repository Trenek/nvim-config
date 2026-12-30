vim.wo[0][0].cursorline = true
vim.wo[0][0].spell = false

local create = require('trenek.dir.actions.create')
local delete = require('trenek.dir.actions.delete')
local yank = require('trenek.dir.actions.yank')
local paste = require('trenek.dir.actions.paste')
local rename = require('trenek.dir.actions.rename')
local sysOpen = require('trenek.dir.actions.sysOpen')
local sysOpenWith = require('trenek.dir.actions.sysOpenWith')
local opts = {
    buffer = true,
    nowait = true,
    silent = true
}

vim.keymap.set('n', 'o', create, opts)
vim.keymap.set('n', 'dd', delete, opts)
vim.keymap.set('v', 'd', delete, opts)
vim.keymap.set('n', 'yy', yank, opts)
vim.keymap.set('v', 'y', yank, opts)
vim.keymap.set('n', 'p', paste, opts)
vim.keymap.set('n', 'cc', rename(false), opts)
vim.keymap.set('n', 'grn', rename(true), opts)
vim.keymap.set('n', '<C-CR>', sysOpen, opts)
vim.keymap.set('n', '<C-A-CR>', sysOpenWith, opts)
