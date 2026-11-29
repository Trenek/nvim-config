return function(ctx)
    return {
        name = 'CMake: Build',
        builder = function()
            return {
                name = 'CMake: Build',
                cmd = { 'cmake' },
                cwd = ctx.root,
                args = { '--build', ctx.build_dir, '--target', 'all', '-j', },
                strategy = { "jobstart" },
                components = {
                    { "on_output_quickfix", open_on_exit = "failure" },
                    "default",
                },
            }
        end,
    }
end
