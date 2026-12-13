local explore = require('trenek.dir.dirConfig.explore')
local goUp = require('trenek.dir.dirConfig.goUp')

local opts = {
    nargs = '?',
    complete = 'dir',
    bar = true,
    desc = 'Directory listing'
}

vim.api.nvim_create_user_command('Explore', explore(nil), opts)
vim.api.nvim_create_user_command('Vexplore', explore('vsplit'), opts)
vim.api.nvim_create_user_command('Hexplore', explore('split'), opts)

vim.keymap.set('n', '-', goUp)
