local util = require('trenek.dir.util')

return function()
    local a = vim.fn.line('v')
    local b = vim.fn.line('.')

    local first = math.min(a, b)
    local last = math.max(a, b)

    vim.cmd.normal({ vim.keycode('<Esc>'), bang = true })

    util.yanked = util.entries(0, first, last)
end
