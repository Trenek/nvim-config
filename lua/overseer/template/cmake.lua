---@type overseer.TemplateFileProvider
return {
    generator = function(opts, cb)
        local root = require("overseer.cmake.root").find(opts)
        if not root then
            return "No CMakeLists.txt found"
        end

        local ctx = {
            root = root,
            build_dir = vim.fs.joinpath(root, 'build'),
        }

        cb({
            require("overseer.cmake.tasks.configure")(ctx),
            require("overseer.cmake.tasks.build")(ctx),
            require("overseer.cmake.tasks.buildRun")(ctx),
            require("overseer.cmake.tasks.run")(ctx),
            require("overseer.cmake.tasks.runArgs")(ctx),
            require("overseer.cmake.tasks.selectTarget")(ctx),
            require("overseer.cmake.tasks.utils")(ctx),
            require("overseer.cmake.tasks.purge")(ctx),
        })
    end,
}
