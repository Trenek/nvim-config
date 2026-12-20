vim.schedule(function()
    local snacks = require('snacks')

    snacks.setup({
        input = { expand = true, },
        picker = { ui_select = true, },
    })

    local buffer = function()
        snacks.picker.buffers({
            focus = "list",
            unlisted = false,
            filter = {
                filter = function(item)
                    return vim.bo[item.buf].filetype ~= "directory" and
                           vim.fn.isdirectory(item.file or "") == 0
                end,
            },

            layout = {
                preset = "select",
                preview = false,

                hidden = { "input" },
                layout = {
                    row = 1,
                    width = 0.98,
                    height = 0.3,
                },
            },
        })
    end

    vim.keymap.set('n', '<leader>pf', snacks.picker.files, { desc = 'Picker: Find files' })
    vim.keymap.set('n', '<leader>pg', snacks.picker.grep, { desc = 'Picker: Grep' })
    vim.keymap.set('n', '<leader>pc', snacks.picker.colorschemes, { desc = 'Picker: Colorscheme' })
    vim.keymap.set('n', '<leader>pr', snacks.picker.recent, { desc = 'Picker: Recent Files' })
    vim.keymap.set('n', '<leader>pm', snacks.picker.marks, { desc = 'Picker: Marks' })
    vim.keymap.set('n', '<leader>pb', buffer, { desc = 'Picker: Buffers' })
end)
