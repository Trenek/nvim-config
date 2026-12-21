local util = require('trenek.dir.util')

return function()
    local lnum = vim.fn.line('.')
    local entry = util.entries(0, lnum, lnum)[1]

    if entry then
        vim.ui.open(entry.path)
    end
end
