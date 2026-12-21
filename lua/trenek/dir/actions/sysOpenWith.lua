local util = require('trenek.dir.util')

return function()
    local lnum = vim.fn.line('.')
    local entry = util.entries(0, lnum, lnum)[1]

    if entry then
        vim.ui.input({ prompt = 'Open with: ', completion = 'shellcmd' }, function(value)
            local exec = vim.trim(value or '')
            local file = vim.fn.shellescape(entry.path)

            local command = exec .. ' ' .. file

            pcall(vim.fn.jobstart, command, { detach = true })
        end)
    end
end
