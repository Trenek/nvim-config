local TAG = require('overseer').TAG

return function(ctx)
    return {
        name = 'C++: Run File',
        builder = function()
            return {
                name = 'C++: Run ' .. ctx.name,
                cmd = { ctx.output },
                cwd = ctx.cwd,
            }
        end,
        tags = { TAG.RUN },
    }
end
