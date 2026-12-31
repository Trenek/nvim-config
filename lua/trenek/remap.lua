vim.g.mapleader = ' '
vim.keymap.set('n', '<leader>cd', '<cmd>:cd %:h<cr>')
vim.keymap.set('n', '<leader>tcd', '<cmd>:tcd %:h<cr>')
vim.keymap.set('n', '<leader>lcd', '<cmd>:lcd %:h<cr>')

vim.keymap.set('n', {'<A-down>', '<A-j>'}, '<cmd>move +1<cr>==')
vim.keymap.set('v', {'<A-down>', '<A-j>'}, ":move '>+1<cr>gv=gv")
vim.keymap.set('i', {'<A-down>', '<A-j>'}, '<C-\\><C-o><cmd>move +1<cr><C-\\><C-o>==')

vim.keymap.set('n', {'<A-up>', '<A-k>'}, '<cmd>move -2<cr>==')
vim.keymap.set('v', {'<A-up>', '<A-k>'}, ":move '<-2<cr>gv=gv")
vim.keymap.set('i', {'<A-up>', '<A-k>'}, '<C-\\><C-o><cmd>move -2<cr><C-\\><C-o>==')

vim.keymap.set({'n', 'v'}, '<leader>y', '"+y')
vim.keymap.set('n', '<leader>Y', '"+Y')

vim.keymap.set({'n', 'v'}, '<leader>d', '"_d')

vim.keymap.set('n', '<leader>pu', vim.pack.update)
vim.keymap.set('n', '<leader>u', vim.cmd.Undotree)

vim.keymap.set('n', '<leader>fd', function()
    os.remove(vim.api.nvim_buf_get_name(0))
    vim.cmd('bdelete!')
end)

vim.keymap.set('n', '=q', function() vim.cmd((vim.v.count == 0 and '.' or vim.v.count) .. 'cc') end)

vim.keymap.set('n', '<C-w>Q', function()
    for _ = 1, vim.v.count1 do
        vim.cmd('wincmd q')
    end
end, { desc = "Quit n windows" })

vim.fn.setpos([['S]], { vim.fn.bufadd(vim.fn.stdpath('config') .. '/init.lua'), 1, 1, 0 })
vim.fn.setpos([['P]], { vim.fn.bufadd(vim.fn.stdpath('config') .. '/lua/trenek/plugins.lua'), 1, 1, 0 })
vim.fn.setpos([['T]], { vim.fn.bufadd(vim.fn.stdpath('config') .. '/lua/trenek/startup/init.lua'), 1, 1, 0 })
