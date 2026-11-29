require("overseer").setup({
    dap = true
})

local opts = { silent = true }

vim.keymap.set('n', '<leader>or', ':OverseerRun<cr>', opts)
vim.keymap.set('n', '<leader>ot', ':OverseerToggle<cr>', opts)

vim.api.nvim_create_autocmd({ 'BufEnter', 'FileType' }, {
    callback = function(args)
        local opts2 = { silent = true, buffer = args.buf }
        local dir = { dir = vim.fn.expand('%:p:h') }

        if require('overseer.cmake.root').find(dir) then
            vim.keymap.set('n', '<leader>occ', ':OverseerRun CMake:\\ Configure<cr>', opts2)
            vim.keymap.set('n', '<leader>ocb', ':OverseerRun CMake:\\ Build<cr>', opts2)
            vim.keymap.set('n', '<leader>ocr', ':OverseerRun CMake:\\ Run<cr>', opts2)
            vim.keymap.set('n', '<leader>ocs', ':OverseerRun CMake:\\ Select Target<cr>', opts2)
            vim.keymap.set('n', '<leader>ocp', ':OverseerRun CMake:\\ Purge<cr>', opts2)
        end
    end,
})
