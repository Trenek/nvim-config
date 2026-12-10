local TAG = require('overseer').TAG

return function(ctx)
    return {
        name = 'Lisp: Run (args)',
        params = {
            args = { type = 'string', desc = 'Command-line arguments (shell syntax)' },
        },
        builder = function(params)
            return {
                name = 'Lisp: Run ' .. ctx.name .. ' ' .. params.args,
                cmd = 'sbcl --script ' .. vim.fn.shellescape(ctx.file) .. ' ' .. params.args,
            }
        end,
        tags = { TAG.RUN_ARGS },
    }
end
