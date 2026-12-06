local TAG = require('overseer').TAG

return function(ctx)
    return {
        name = 'CMake: Purge',
        builder = function()
            local cmd = { 'cmake', '-E', 'rm', '-rf', vim.fs.joinpath(ctx.build_dir, 'CMakeFiles') }
            for file in vim.fs.dir(ctx.build_dir) do
                if file ~= 'CMakeCache.txt' then
                    table.insert(cmd, vim.fs.joinpath(ctx.build_dir, file))
                end
            end

            return {
                name = 'CMake: Purge',
                cmd = cmd,
                cwd = ctx.root,
            }
        end,
        tags = { TAG.PURGE },
    }
end
