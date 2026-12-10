local TAG = require('overseer').TAG

return function(ctx)
    return {
        name = 'C++: Compile File',
        builder = function()
            vim.fn.mkdir(ctx.dir, 'p')
            return {
                name = 'C++: Compile ' .. ctx.name,
                cmd = { 'g++', '-std=c++20', '-Wall', '-Wextra', '-g', ctx.file, '-o', ctx.output },
                cwd = ctx.cwd,
                strategy = { 'jobstart' },
                components = {
                    'default',
                },
            }
        end,
        tags = { TAG.BUILD },
    }
end
