local TAG = require('overseer').TAG

return function(ctx)
    return {
        name = 'CMake: Build',
        builder = function()
            return {
                name = 'CMake: Build',
                cmd = { 'cmake' },
                cwd = ctx.root,
                args = { '--build', ctx.build_dir, '--target', 'all', '-j', tostring(vim.uv.available_parallelism()) },
                strategy = { "jobstart" },
                components = {
                    "default",
                },
            }
        end,
        tags = { TAG.BUILD },
    }
end
