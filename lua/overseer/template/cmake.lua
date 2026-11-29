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
            require("overseer.cmake.tasks.build_run")(ctx),
            require("overseer.cmake.tasks.run")(ctx),
            require("overseer.cmake.tasks.select_target")(ctx),
            require("overseer.cmake.tasks.purge")(ctx),
        })
    end,
}
