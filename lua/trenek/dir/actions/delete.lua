local util = require('trenek.dir.util')

local getEntries = function()
    local a = vim.fn.line('v')
    local b = vim.fn.line('.')

    return util.entries(0, math.min(a, b), math.max(a, b))
end

local isConfirmed = function(list)
    local msg = ('Delete %d %s?'):format(#list, #list == 1 and 'entry' or 'entries')

    return vim.fn.confirm(msg, '&Yes\n&No', 2) == 1
end

local remove = function(entry)
    for _, buf in ipairs(util.getCorrespondingBuffers(entry.path)) do
        pcall(vim.api.nvim_buf_delete, buf, { force = true })
    end

    local ok, err = pcall(vim.fs.rm, entry.path, { recursive = true, force = true })

    if not ok then
        util.notify(tostring(err), vim.log.levels.ERROR)
    end
end

return function()
    local list = getEntries()

    vim.cmd.normal({ vim.keycode('<Esc>'), bang = true })

    if #list > 0 and isConfirmed(list) then
        for _, entry in ipairs(list) do
            remove(entry)
        end

        util.refresh()
    end
end
