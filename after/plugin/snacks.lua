vim.schedule(function()
    local snacks = require('snacks')

    snacks.setup({
        input = { expand = true, },
        picker = { ui_select = true, },
    })

    vim.keymap.set('n', '<leader>pf', snacks.picker.files, { desc = 'Picker: Find files' })
    vim.keymap.set('n', '<leader>pg', snacks.picker.grep, { desc = 'Picker: Grep' })
    vim.keymap.set('n', '<leader>pc', snacks.picker.colorschemes, { desc = 'Picker: Colorscheme' })
    vim.keymap.set('n', '<leader>pr', snacks.picker.recent, { desc = 'Picker: Recent Files' })
    vim.keymap.set('n', '<leader>pm', snacks.picker.marks, { desc = 'Picker: Marks' })

    vim.keymap.set('n', '<leader>gf', snacks.picker.git_files, { desc = 'Show Git Files' })
end)
