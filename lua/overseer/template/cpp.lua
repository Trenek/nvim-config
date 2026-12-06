local TAG = require('overseer').TAG

---@type overseer.TemplateFileProvider
return {
    condition = { filetype = 'cpp' },
    generator = function(opts, cb)
        if require('overseer.cmake.root').find(opts) then
            return 'CMake project'
        end

        local file = vim.fn.expand('%:p')
        local name = vim.fs.basename(file)
        local cwd = vim.fs.dirname(file)
        local dir = vim.fs.joinpath(cwd, 'build')
        local output = vim.fs.joinpath(dir, vim.fn.fnamemodify(file, ':t:r') .. '.exe')

        cb {
            {
                name = 'C++: Compile File',
                builder = function()
                    vim.fn.mkdir(dir, 'p')
                    return {
                        name = 'C++: Compile ' .. name,
                        cmd = { 'g++', '-std=c++20', '-Wall', '-Wextra', '-g', file, '-o', output },
                        cwd = cwd,
                        strategy = { 'jobstart' },
                        components = {
                            'default',
                        },
                    }
                end,
                tags = { TAG.BUILD },
            },
            {
                name = 'C++: Run File',
                builder = function()
                    return {
                        name = 'C++: Run ' .. name,
                        cmd = { output },
                        cwd = cwd,
                    }
                end,
                tags = { TAG.RUN },
            },
            {
                name = 'C++: Purge File',
                builder = function()
                    return {
                        name = 'C++: Purge ' .. name,
                        cmd = { 'rm', '-f', output },
                        cwd = cwd,
                    }
                end,
                tags = { TAG.PURGE },
            }
        }
    end,
}
