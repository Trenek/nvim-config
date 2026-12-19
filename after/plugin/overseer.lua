local overseer = require('overseer')

overseer.setup({
    dap = true
})

local constants = require('overseer.constants')
constants.TAG = require('overseer.enum').new({
    'BUILD',
    'RUN',
    'RUN_ARGS',
    'BUILD_RUN',
    'TEST',
    'CLEAN',
    'PURGE',
    'CONFIGURE',
    'INTERPRET',
    'SELECT',
    'UTILS',
})

rawset(overseer, 'TAG', constants.TAG)

local opts = { silent = true }

vim.keymap.set('n', '<leader>ol', ':OverseerRun<cr>', opts)
vim.keymap.set('n', '<leader>ot', function() overseer.toggle({ enter = false }) end, opts)

vim.api.nvim_create_autocmd({ 'BufEnter', 'FileType' }, {
    callback = function(args)
        local opts2 = { silent = true, buffer = args.buf }

        vim.keymap.set('n', '<leader>ob', ':OverseerRun BUILD<cr>', opts2)
        vim.keymap.set('n', '<leader>or', ':OverseerRun RUN<cr>', opts2)
        vim.keymap.set('n', '<leader>oR', ':OverseerRun RUN_ARGS<cr>', opts2)
        vim.keymap.set('n', '<leader>op', ':OverseerRun PURGE<cr>', opts2)
        vim.keymap.set('n', '<leader>oc', ':OverseerRun CONFIGURE<cr>', opts2)
        vim.keymap.set('n', '<leader>os', ':OverseerRun SELECT<cr>', opts2)
        vim.keymap.set('n', '<leader>oi', ':OverseerRun INTERPRET<cr>', opts2)
        vim.keymap.set('n', '<leader>ou', ':OverseerRun UTILS<cr>', opts2)
    end,
})

vim.api.nvim_create_autocmd('SessionWritePre', {
    callback = function(_)
        require('overseer').close()
    end,
    nested = true
})
