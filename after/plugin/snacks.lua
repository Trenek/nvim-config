local snacks = require('snacks')

snacks.setup({
    input = { expand = true, },
    picker = { ui_select = true, },
})

vim.keymap.set('n', '<leader>tf', snacks.picker.files, { desc = 'Find files' })
vim.keymap.set('n', '<leader>tg', snacks.picker.grep, { desc = 'Grep' })
vim.keymap.set('n', '<leader>tc', snacks.picker.colorschemes, { desc = 'Choose Colorscheme' })
vim.keymap.set('n', '<leader>to', snacks.picker.recent, { desc = 'See recent Files' })
vim.keymap.set('n', '<leader>tb', snacks.picker.explorer, { desc = 'Open Explorer' })
vim.keymap.set('n', '<leader>gs', snacks.picker.git_status, { desc = 'Show Git Status' })
vim.keymap.set('n', '<leader>gf', snacks.picker.git_files, { desc = 'Show Git Files' })
