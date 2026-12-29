local util = require('trenek.dir.util')

local function copy(from, to)
    if vim.fn.isdirectory(from) == 0 then
        assert(vim.uv.fs_copyfile(from, to, { excl = true, ficlone = false, ficlone_force = false }))
    else
        local files = vim.fs.dir(from)

        vim.fn.mkdir(to)

        for file in files do
            copy(vim.fs.joinpath(from, file), vim.fs.joinpath(to, file))
        end
    end
end

local function getName(dir, originalName)
    local to = vim.fs.joinpath(dir, originalName)

    return util.doesExists(to) and vim.async.await(function(done)
        vim.ui.input({ prompt = 'Select New Name: ', default = originalName, completion = 'file' }, done)
    end) or originalName
end

local paste = function()
    local dir = vim.api.nvim_buf_get_name(0)

    for _, entry in ipairs(util.yanked) do
        local fileName = getName(dir, entry.name)

        if fileName then
            local newFilePath = vim.fs.joinpath(dir, fileName)

            copy(entry.path, newFilePath)

            util.refresh(fileName)
        end
    end
end

return function()
    vim.async.run(paste):raise_on_error()
end
