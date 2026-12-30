local util = require('trenek.dir.util')

local getTo = function(value, entry, buf)
    value = vim.trim(value or '')
    if value == '' then
        return nil
    end

    local to = util.resolve(vim.api.nvim_buf_get_name(buf), value)

    if value:sub(-1) == '/' then
        to = vim.fs.joinpath(to, vim.fs.basename(entry.name))
    end

    if to ~= entry.path then
        return to
    end
end

local isGood = function(from, to, entry_name)
    local unsaved = util.getModifiedBufferName(from)
    local problem = (util.doesExists(to) and 'already exists')
        or (vim.startswith(to, from .. '/') and 'cannot move into itself')
        or (unsaved and 'unsaved changes in ' .. unsaved)

    if problem then
        util.notify(entry_name .. ': ' .. problem, vim.log.levels.ERROR)
    end

    return not problem
end

return function(includesDefault)
    return function()
        local lnum = vim.fn.line('.')
        local entry = util.entries(0, lnum, lnum)[1]
        local buf = vim.api.nvim_get_current_buf()

        if entry then
            local default = includesDefault and entry.name or ''

            vim.ui.input({ prompt = 'Move to: ', default = default, completion = 'file' }, function(value)
                local to = getTo(value, entry, buf)

                if to ~= nil and isGood(entry.path, to, entry.name) then
                    vim.lsp.util.rename(entry.name, to)

                    util.refresh(to)
                end
            end)
        end
    end
end
