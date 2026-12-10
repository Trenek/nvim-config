local TAG = require('overseer').TAG

return function(ctx)
    return {
        name = 'C++: Run File (args)',
        params = {
            args = { type = 'string', desc = 'Command-line arguments (shell syntax)' },
        },
        builder = function(params)
            return {
                name = 'C++: Run ' .. ctx.name .. ' ' .. params.args,
                cmd = vim.fn.shellescape(ctx.output) .. ' ' .. params.args,
                cwd = ctx.cwd,
            }
        end,
        tags = { TAG.RUN_ARGS },
    }
end
