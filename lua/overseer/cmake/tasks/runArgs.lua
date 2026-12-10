local TAG = require('overseer').TAG

local state = require('overseer.cmake.state')
local targets = require('overseer.cmake.targets')

return function(ctx)
    return {
        name = 'CMake: Run (args)',
        params = {
            args = { type = 'string', desc = 'Command-line arguments' },
        },
        builder = function(params)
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
                name = 'CMake: Run ' .. target .. ' ' .. params.args,
                cmd = 'cmake -E env ' .. vim.fn.shellescape(program) .. ' ' .. params.args,
                cwd = ctx.build_dir,
                components = {
                    'default',
                },
            }
        end,
        tags = { TAG.RUN_ARGS },
    }
end
