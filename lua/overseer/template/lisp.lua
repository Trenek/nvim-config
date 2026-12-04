---@type overseer.TemplateFileProvider
return {
    condition = { filetype = 'lisp' },
    generator = function(_, cb)
        local file = vim.fn.expand('%:p')
        local name = vim.fs.basename(file)

        cb {
            {
                name = 'Lisp: Run',
                builder = function()
                    return {
                        name = 'Lisp: Run ' .. name,
                        cmd = { 'sbcl', '--script', file },
                    }
                end,
            },
        }
    end,
}
