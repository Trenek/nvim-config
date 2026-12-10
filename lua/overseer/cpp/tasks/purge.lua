local TAG = require('overseer').TAG

return function(ctx)
    return {
        name = 'C++: Purge File',
        builder = function()
            return {
                name = 'C++: Purge ' .. ctx.name,
                cmd = { 'rm', '-f', ctx.output },
                cwd = ctx.cwd,
            }
        end,
        tags = { TAG.PURGE },
    }
end
