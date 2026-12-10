---@type overseer.TemplateFileProvider
return {
    condition = { filetype = 'lisp' },
    generator = function(_, cb)

        local file = vim.fn.expand('%:p')

        local ctx = {
            file = file,
            name = vim.fs.basename(file)
        }

        cb {
            require('overseer.lisp.tasks.run')(ctx),
            require('overseer.lisp.tasks.runArgs')(ctx),
        }
    end,
}
