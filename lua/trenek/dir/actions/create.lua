local util = require('trenek.dir.util')

local doesExists = function(path)
    local exists = util.doesExists(path)

    if exists then
        util.notify(vim.fn.fnamemodify(path, ':~') .. ' already exists', vim.log.levels.WARN)
    end

    return exists
end

return function()
    local buf = vim.api.nvim_get_current_buf()
    local dir = vim.api.nvim_buf_get_name(buf)

    vim.ui.input({ prompt = 'Create (end with / for a directory): ', completion = 'file' }, function(value)
        value = vim.trim(value or '')
        local is_dir = value:sub(-1) == '/'
        local path = util.resolve(dir, value)

        if value ~= '' and not doesExists(path) then
            local ok, err = pcall(function()
                vim.fn.mkdir(is_dir and path or vim.fs.dirname(path), 'p')
                if not is_dir then
                    vim.fn.writefile({}, path)
                end
            end)

            if not ok then
                util.notify(tostring(err), vim.log.levels.ERROR)
            end

            util.refresh(path)
        end
    end)
end
