---@type overseer.TemplateFileProvider
return {
    condition = { filetype = 'c' },
    generator = function(opts, cb)
        if require('overseer.cmake.root').find(opts) then
            return 'CMake project'
        end

        local file = vim.fn.expand('%:p')
        local cwd = vim.fs.dirname(file)
        local dir = vim.fs.joinpath(cwd, 'build')

        local ctx = {
            file = file,
            cwd = cwd,
            dir = dir,
            name = vim.fs.basename(file),
            output = vim.fs.joinpath(dir, vim.fn.fnamemodify(file, ':t:r') .. '.exe')
        }

        cb {
            require('overseer.c.tasks.compile')(ctx),
            require('overseer.c.tasks.run')(ctx),
            require('overseer.c.tasks.runArgs')(ctx),
            require('overseer.c.tasks.purge')(ctx),
        }
    end,
}
