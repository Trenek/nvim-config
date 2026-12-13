---@type overseer.TemplateFileProvider
return {
    condition = { filetype = 'haskell' },
    generator = function(opts, cb)
        if require('overseer.cmake.root').find(opts) then
            return 'CMake project'
        end

        local file = vim.fn.expand('%:p')
        local name = vim.fs.basename(file)
        local cwd = vim.fs.dirname(file)

        local ctx = {
            file = file,
            name = name,
            cwd = cwd,
        }

        cb {
            require('overseer.haskell.tasks.interpret')(ctx),
        }
    end,
}
