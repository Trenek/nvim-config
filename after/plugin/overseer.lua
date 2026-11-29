require("overseer").setup({
    dap = true
})

local opts = { silent = true }

vim.keymap.set('n', '<leader>ol', ':OverseerRun<cr>', opts)
vim.keymap.set('n', '<leader>ot', ':OverseerToggle<cr>', opts)

vim.api.nvim_create_autocmd({ 'BufEnter', 'FileType' }, {
    callback = function(args)
        local opts2 = { silent = true, buffer = args.buf }
        local dir = { dir = vim.fn.expand('%:p:h') }

        if require('overseer.cmake.root').find(dir) then
            vim.keymap.set('n', '<leader>oc', ':OverseerRun CMake:\\ Configure<cr>', opts2)
            vim.keymap.set('n', '<leader>ob', ':OverseerRun CMake:\\ Build<cr>', opts2)
            vim.keymap.set('n', '<leader>or', ':OverseerRun CMake:\\ Run<cr>', opts2)
            vim.keymap.set('n', '<leader>os', ':OverseerRun CMake:\\ Select\\ Target<cr>', opts2)
            vim.keymap.set('n', '<leader>op', ':OverseerRun CMake:\\ Purge<cr>', opts2)
        elseif vim.bo[args.buf].filetype == 'cpp' then
            vim.keymap.set('n', '<leader>oc', ':OverseerRun C++:\\ Compile\\ File<cr>', opts2)
            vim.keymap.set('n', '<leader>or', ':OverseerRun C++:\\ Run\\ File<cr>', opts2)
            vim.keymap.set('n', '<leader>op', ':OverseerRun C++:\\ Purge\\ File<cr>', opts2)
        elseif vim.bo[args.buf].filetype == 'c' then
            vim.keymap.set('n', '<leader>oc', ':OverseerRun C:\\ Compile\\ File<cr>', opts2)
            vim.keymap.set('n', '<leader>or', ':OverseerRun C:\\ Run\\ File<cr>', opts2)
            vim.keymap.set('n', '<leader>op', ':OverseerRun C:\\ Purge\\ File<cr>', opts2)
        end
    end,
})
