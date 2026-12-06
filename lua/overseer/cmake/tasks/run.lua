local TAG = require('overseer').TAG

local state = require('overseer.cmake.state')
local targets = require('overseer.cmake.targets')

return function(ctx)
    return {
        name = 'CMake: Run',
        builder = function()
            local target = state.load(ctx.build_dir)
            local program = targets.list(ctx.build_dir)[target or '']
            if not program then
                return {
                    name = "CMake: No target, use 'Select Target' first",
                    cmd = { 'cmake', '-E', 'false' },
                    cwd = ctx.root,
                }
            end

            return {
                name = 'CMake: Run ' .. target,
                cmd = { 'cmake', '-E', 'env', program },
                cwd = ctx.build_dir,
                components = {
                    'default',
                },
            }
        end,
        tags = { TAG.RUN },
    }
end
