vim.g.mapleader = ' '
vim.keymap.set('n', '<leader>cd', '<cmd>:lcd %:h<cr>')
vim.keymap.set('n', '<leader>tm', '<cmd>:lua Snacks.picker.marks()<cr>')

vim.keymap.set('n', '<A-down>', '<cmd>move +1<cr>=<Down>')
vim.keymap.set('v', '<A-down>', ":move '>+1<cr>gv=gv")
vim.keymap.set('i', '<A-down>', '<C-\\><C-o><cmd>move +1<cr><C-\\><C-o>=<Down>')

vim.keymap.set('n', '<A-up>', '<cmd>move -2<cr>=<Down>')
vim.keymap.set('v', '<A-up>', ":move '<-2<cr>gv=gv")
vim.keymap.set('i', '<A-up>', '<C-\\><C-o><cmd>move -2<cr><C-\\><C-o>=<Down>')

vim.keymap.set({'n', 'v'}, '<leader>y', '"+y')
vim.keymap.set('n', '<leader>Y', '"+Y')

vim.keymap.set({'n', 'v'}, '<leader>d', '"_d')

vim.keymap.set('n', '<leader>pu', vim.pack.update)
vim.keymap.set('n', '<leader>u', vim.cmd.Undotree)

vim.keymap.set('n', '=q', function() vim.cmd((vim.v.count == 0 and '.' or vim.v.count) .. 'cc') end)
