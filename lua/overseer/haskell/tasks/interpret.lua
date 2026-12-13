local TAG = require('overseer').TAG

return function(ctx)
    return {
        name = 'Haskell: Interpret File',
        builder = function()
            return {
                name = 'Haskell: Interpret ' .. ctx.name,
                cmd = { 'ghci', ctx.file },
                cwd = ctx.cwd,
            }
        end,
        tags = { TAG.INTERPRET },
    }
end
