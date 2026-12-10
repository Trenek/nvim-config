local TAG = require('overseer').TAG

return function(ctx)
    return {
        name = 'Lisp: Run',
        builder = function()
            return {
                name = 'Lisp: Run ' .. ctx.name,
                cmd = { 'sbcl', '--script', ctx.file },
            }
        end,
        tags = { TAG.RUN },
    }
end
