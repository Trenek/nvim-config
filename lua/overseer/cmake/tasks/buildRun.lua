local TAG = require('overseer').TAG

local build = require('overseer.cmake.tasks.build')
local run = require('overseer.cmake.tasks.run')

return function(ctx)
    return {
        name = 'CMake: Build & Run',
        builder = function()
            return {
                name = 'CMake: Build & Run',
                cwd = ctx.root,
                strategy = {
                    'orchestrator',
                    tasks = {
                        build(ctx).builder(),
                        run(ctx).builder(),
                    },
                },
                components = {
                    { 'on_complete_dispose', require_view = { 'SUCCESS', 'FAILURE' } },
                },
            }
        end,
        tags = { TAG.BUILD_RUN },
    }
end
